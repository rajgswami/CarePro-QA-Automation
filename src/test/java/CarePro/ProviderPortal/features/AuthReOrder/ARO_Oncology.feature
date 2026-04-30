@ProviderPortal @PPOncology @parallel=false
Feature: Oncology: ReOrder auth requests

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPOncologyReOrder
Scenario: Oncology: ReOrder Approved Expiring Auth Treatment via Home Page Expiring auths tab

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_approved_auth_creation_data)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1) 
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click().delay(5000)
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * delay(5000)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * delay(5000)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)
    * delay(3000)
   
    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getauthcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click().delay(10000)
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(10000)
    
    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Clinical Information
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA5).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * delay(3000)
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(5000)
 
    # Supportive Medication
    * Ele(input.partName,'DirectionsForUse').click()
    * Ele(li.txt,'+ More DFUs').waitFor().click()
    * Ele(li.txt,'3 TIMES A WEEK').waitFor().click()
    * Ele(input.partName,'ServiceItem.Dosage.Value').input('100')
    * selectOption(select.partName,'NumberOfCycles',"{}1")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(10000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click().delay(10000)
    * Ele(a.partTxt,'Validate Request').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(20000)

    # Save reference number into variable
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Oncology Approved Auth Generated: "+ refNumber
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click().delay(10000)
 
    # Go to Expiring Auths Tab and Perform ReOrder on our auth
    * Ele(span.txt,'Expiring Auths').scroll().waitFor().click().delay(10000)
    * Ele(button.txt,'Reorder').waitFor().click().delay(10000)

    # Reorder Auth request
    * Ele(input.id,'ServiceRequest_ClinicalInfo_Weight').input('300' + Key.ENTER)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(5000)
    * Ele(a.id,'validateRequest').scroll().click().delay(3000)
    * Ele(button.txt,'Continue').scroll().click().delay(3000)
    * Ele(label.txt,'More than 60 days ago').scroll().click().delay(3000)
    * Ele(a.txt,'Next').scroll().click().delay(3000)
    * Ele(input.id,'reviewSubmit').scroll().click().delay(10000)
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Oncology Approved Auth Reordered And New Auth Generated: "+ newauthgenerated
    * match text("span b:nth-of-type(1)").trim() == "Auto Approved"

    # Clean the Reordered Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus') {authReqName : #(newauthgenerated)}
    * print "PP Oncology New Reordered Approved Auth Voided via API "+ newauthgenerated


@PPOncologyReOrder 
Scenario: Oncology: ReOrder Manually Approved Expiring Auth Treatment via Home Page Expiring auths tab
  
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_pendingreview_auth_creation_AA)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(5000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Clinical Information
    * Ele(label.txt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA5).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA6).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA7).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.AnotherMedication)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.AnotherMedication).waitFor().click().delay(9000)

    # Supportive Medication
    * selectOption(select.id,'ServiceItemViewModels_0__ServiceItem_TypeOfMedication',"{}"+getauthcreationdata.PurchaseType)
    * Ele(input.partName,'DirectionsForUse').click()
    * Ele(li.txt,getauthcreationdata.DirectionForUse).waitFor().click().delay(3000)
    * Ele(input.partName,'ServiceItem.Dosage.Value').input('121.09')
    * selectOption(select.partName,'NumberOfCycles',"{}2")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(180)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(9000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.txt,'Validate Request').click().delay(15000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Validate Expedited Attestation message and add Peer Contact Details
    * Ele(input.id,'expeditedPriority').click()
    * def attestation = Ele(div.partTxt,'seriously jeopardize the life or health','getText')
    * match Ele(div.partTxt,'subject the member to severe pain that can be managed adequately only with the requested treatment','getText') == attestation
    * delay(3000)
    * Ele(input.id,'peerContactName').input("Hello You")
    * Ele(input.id,'peerPhoneNumber').input("3217896541")
    * Ele(input.id,'peerPhoneExtension').input("879")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(30000)
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * def refNumber = Ele(td.class,'displayAuthClick','getText')
    * print "PP Oncology Pending Clinical Review Auth Generated: "+ refNumber 

    # LogOff Provider Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal with IC
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Click on authlink and proceed to modify
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'modify').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Request/Modify')
 
    # Enter to be modified data in auth request
    * Ele(input.id,'red').waitFor().clear()
    * Ele(input.id,'red').input(dateTime.addDaysCurrentDate(4) + Key.ENTER)

    # Submit Changes 
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(5000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * Ele(button.txt,'Ok').waitFor().click().delay(9000)
    * driver.close()

    # LogOff IC User from UM Portal
    * switchPage(appUrl + 'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Proceed to action and approve auth 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'approve').waitFor().click().delay(9000)
    * Ele(button.txt,'Yes').waitFor().click().delay(9000)
     
    # Select approval Reason
    * switchPage(appUrl +'Determination/Action/Approve')
    * Ele(label.txt,'Alternative Pathways available and not selected').waitFor().click()
     
    # Add Additional Com
    * def additionalComment = randomAlphanumeric(60)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)
 
    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click().delay(3000)
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(3000)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Medication Request Finalized"
    * driver.close()
    * print "UM Pend Review Auth Sucessfully Approved"+ refNumber
    * delay(90000)
   
    # LogOff CR User from UM Portal
    * switchPage(appUrl + 'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)} 
    
    # Go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click().delay(8000)
 
    # Go to Expiring Auths Tab and Perform ReOrder on our auth
    * Ele(span.txt,'Expiring Auths').scroll().waitFor().click().delay(8000)
    * Ele(button.txt,'Reorder').waitFor().click().delay(8000)

    # Reorder Auth request
    * Ele(input.id,'ServiceRequest_ClinicalInfo_Weight').input('215' + Key.ENTER)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(3000)
    * Ele(input.partId,'CustomDosageValues').click().input("121.09")
    * Ele(a.id,'validateRequest').scroll().click().delay(2000)
    * Ele(label.txt,'In the past 60 days').scroll().click().delay(2000)
    * Ele(label.txt,'Patient scans showed no signs of disease progression').scroll().click().delay(2000)
    * Ele(label.txt,'No').scroll().click().delay(2000)
    * Ele(a.txt,'Next').scroll().click().delay(3000)
    * Ele(input.id,'reviewSubmit').scroll().click().delay(8000)
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Oncology Approved Auth Reordered And New Auth Generated: "+ newauthgenerated
    * match text("span b:nth-of-type(1)").trim() == "Auto Approved"

    # LogOff Provider Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Clean the Reordered Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus') {authReqName : #(newauthgenerated)}
    * print "PP Oncology New Reordered Approved Auth Voided via API "+ newauthgenerated