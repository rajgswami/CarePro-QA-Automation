@ProviderPortal @PPRadiationOncology @parallel=false
Feature: RadiationOncology: Validate Duplicate request submission
     
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
@RadiationOncologyApprovedDupCheck
Scenario: RadiationOncology: Submit duplicate Request with approved status and validate duplicate request message

    # create auto approve fresh and first auth
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}

    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New RadiationOncology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)

    # Same Servicing Provider
    * Ele(label.partTxt,'requesting provider is performing').click().delay(3000)
    

    # Add Patient Information
    * def PatientMemberID = getauthcreationdata.PatientMemberID
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})
  
    # Add clinical Information like Diagnosis code ECOG
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.RadOncStaticDiseaseCategoryName)
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.RadOncStaticDiagnosisCode).delay(3000)
    * Ele(div.partTxt,getauthcreationdata.RadOncStaticDiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticStage).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click()

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RadOncStaticRegimen).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality2).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(180)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(8000)

    # Administrative Information & Verify Request Priority option not available for Auto Approved auth & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * if(Ele(div.txt,'Standard',"isExists")) karate.fail("Request priority is not moved to step 6")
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
    * print "PP RadiationOncology AutoApprove Duplicate Auth Validated: "+ refNumber


@RadiationOncologyPendReviewDupCheck
Scenario: RadiationOncology: Submit duplicate Request with pending review status and validate duplicate request message

    # create pending review first auth
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyPendingReview')  {isVoid: 0}


    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New RadiationOncology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})
   
    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)
    * delay(5000)

    # call Servicing provider common feature to fill servcing provider manually 
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPServicingAsSameRequestingProviderPhoneFaxDetails',{ ProviderFullName: getauthcreationdata.ProviderFullName,ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName})

    # Add Patient Information
    * def PatientMemberID = getauthcreationdata.PatientMemberID
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add clinical Information like Diagnosis code ECOG
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.RadOncStaticDiseaseCategoryName)
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.RadOncStaticDiagnosisCode).delay(3000)
    * Ele(div.partTxt,getauthcreationdata.RadOncStaticDiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticStage).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)

    # Tell system  No Thanks - I will select my own treatment
    * Ele(input.value,' No Thanks - I will select my own treatment').waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.RadOncAdditionalModality)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.RadOncAdditionalModality).waitFor().click().delay(3000)
    * Ele(input.partId,'ServiceItem_Quantity').waitFor().input(getauthcreationdata.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(180)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information
    * Ele(div.txt,'No').waitFor().click()
        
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
    * Ele(a.txt,'Submit Treatment Request').scroll().waitFor().click().delay(20000)
    * retry(100,3000).waitFor(tag.strong)

    # Validate Duplicate Pop Up 
    * match Ele(div.id,'finalValidationErrorModalWindow','getText') contains refNumber
    * print "PP RadiationOncology PendingReview Duplicate Auth Validated: "+ refNumber