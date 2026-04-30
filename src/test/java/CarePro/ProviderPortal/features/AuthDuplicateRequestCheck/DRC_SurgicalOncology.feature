@ProviderPortal @PPSurgicalOncology @parallel=false
Feature: SurgicalOncology: Validate Duplicate request submission
     
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@SurgicalOncologyApprovedDupCheck
Scenario: SurgicalOncology: Submit duplicate Request with approved status and validate duplicate request message
    # create Approved auth
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyApproved')  {isVoid: 0}
   
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Duplicate Surgical Oncology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)
    * delay(5000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenter').waitFor().input("Test1$Facility")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterTin').waitFor().input("987654321")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterNpi').waitFor().input("0987654321")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterAddress1').waitFor().input("Test4 Address$1")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterAddress2').waitFor().input("Test5 Address$2")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterCity').waitFor().input("TestCity$")
    * selectOption(select.partName,'OutpatientCenterState',"{}WY")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterZipcode').waitFor().input("12345")
    
    # Same Servicing Provider
    * Ele(label.partTxt,'requesting provider is performing').click().delay(3000)
    
    # Add Patient Information
    * def PatientMemberID = getauthcreationdata.PatientMemberID
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})
    
    # Add clinical Information like Diagnosis code ECOG
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.SurgOncDiseaseCategory)
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.SurgOncDiagnosisCode).delay(3000)
    * Ele(div.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').waitFor().click()

    # Q&A via labels
    * Ele(label.txt,getauthcreationdata.SurgOncIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.SurgOncTumourType).waitFor().click()
    * Ele(label.txt,getauthcreationdata.Stagingwithimagingperformed).waitFor().click()
    * Ele(label.txt,getauthcreationdata.Ispatienteligibleforsurgery).waitFor().click()
    * Ele(label.txt,getauthcreationdata.Indicationforprocedure).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.SurgOncApprovedRegimen).waitFor().click().delay(7000)

    # Add Treatment StartDate
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(8000)

    # Click on Validate Request button
    * Ele(a.partTxt,'Validate Request').click().delay(8000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Verify Request Priority option not available for Auto Approved auth & Click on Submit button
    * if(Ele(div.txt,'Standard',"isExists")) karate.fail("Auth Request not going to auto approved")
    * if(Ele(div.txt,'Expedited',"isExists")) karate.fail("Auth Request not going to auto approved")
    * Ele(a.partTxt,'Submit Treatment Request').scroll().waitFor().click().delay(9000)

    # Validate Duplicate Pop Up 
    * match Ele(div.id,'finalValidationErrorModalWindow','getText') contains refNumber
    * print "PP SurgOnc Approved Duplicate Auth Validated: "+ refNumber



   
@SurgicalOncologyPendReviewDupCheck
Scenario: SurgicalOncology: Submit duplicate Request with pending review status and validate duplicate request message

    # create pending review auth
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyPendingReview')  {isVoid: 0}
      
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Surgical Oncology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)

    # Same Servicing Provider
    * Ele(label.partTxt,'requesting provider is performing').click().delay(3000)
    
    # Add Patient Information
    * def PatientMemberID = getauthcreationdata.PatientMemberID
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    
    # Add clinical Information like Diagnosis code ECOG
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.SurgOncDiseaseCategory)
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.SurgOncDiagnosisCode).delay(3000)
    * Ele(div.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').waitFor().click()
    * Ele(label.txt,getauthcreationdata.SurgOncIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.SurgOncTumourType).waitFor().click()
    * Ele(label.txt,getauthcreationdata.Stagingwithimagingperformed).waitFor().click()
    * Ele(label.txt,getauthcreationdata.Ispatienteligibleforsurgery).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)

    # Dont Select Treatment Modality Regimen
    * Ele(input.value,' No Thanks - I will select my own treatment').waitFor().click().delay(5000)
    
    # Add Treatment StartDate
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.SurgOncServiceItem)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.SurgOncServiceItem).waitFor().click().delay(3000)
    
    # Add additional comment
    * def additionalComment = randomAlphanumeric(4000)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(9000)
    
    # Click on validate request button
    * Ele(a.partTxt,'Validate Request').click().delay(5000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Request Priority & Validate Expedited Attestation message and add Peer Contact Details
    * Ele(input.id,'expeditedPriority').waitFor().click()
    * delay(3000)
    * def attestation = Ele(div.partTxt,'seriously jeopardize the life or health','getText')
    * match Ele(div.partTxt,'subject the member to severe pain that can be managed adequately only with the requested treatment','getText') == attestation
    * Ele(input.id,'peerContactName').input("Test Name")
    * Ele(input.id,'peerPhoneNumber').input("1231231234")
    * Ele(input.id,'peerPhoneExtension').input("123")

    # Click on Submit button
    * Ele(a.txt,'Submit Treatment Request').scroll().waitFor().click().delay(15000)
    * retry(100,3000).waitFor(tag.strong)

    # Validate Duplicate Pop Up 
    * match Ele(div.id,'finalValidationErrorModalWindow','getText') contains refNumber
    * print "PP SurgOnc Pending Review Duplicate Auth Validated: "+ refNumber