 @Oncology
Feature: Oncology: Reorder Auth

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMOncologyReorder  @UMPortal
Scenario: Oncology: Create Pend Review auth using IC user ,Modify and Approve using CR user and Reorder using IC user

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_approved_reorderauth_creation_static)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1) 
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Oncology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.ProviderRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click()* Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.NetworkName)
    * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getauthcreationdata.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"

   # Assertion Pending here
   # Add clinical Information like Diagnosis code ECOG
   * Ele(input.partName,'DiagnosisCodeDesc').waitFor().input(getauthcreationdata.DiagnosisCode)
   * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
   * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory)
   * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType)
   * Ele(select.partName,'Ecog').waitFor().select("{}"+getauthcreationdata.ECOG)
   * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

   # Custom Selection additional service item
   * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode).delay(5000)
   * Ele(input.id,'btnSearchServiceItem').waitFor().click()
   * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

   # Supportive Medication
   * Ele(select.partName,'TypeOfMedication').waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(2000)
   * Ele(select.partName,'DirectionsForUse').select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
   * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input("1")
   * Ele(select.partName,'NumberOfCycles').waitFor().select("{}2")

   # Enter Service Start date
   * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

   # Add additional comment
   * def additionalComment = randomAlphanumeric(100)
   * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

   # Click on Next button
   * Ele(button.txt,'Next').click()

   # Click on Submit button
   * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
   * Ele(button.txt,'Submit').waitFor().click()

   # Save reference number into variable
   * retry(100,3000).waitFor(tag.strong)
   * Ele(a.class,'authRequestLink').waitFor().delay(3000)
   * def refNumber = Ele(a.class,'authRequestLink','getText')
   * print "UM Oncology Pend Review Auth Generated: "+ refNumber

   # Verify auth request pending review and get Reference number
   * match text(tag.strong).trim() == "PENDING REVIEW"
   * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

   # Click on authlink and proceed to modify
   * Ele(a.class,'authRequestLink').click().delay(20000)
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
   * print "UM Oncology Auth Sucessfully Modified "+ refNumber
   * switchPage(appUrl + 'Determination/Home/Index')

   # LogOff IC User from UM Portal
   * call read('classpath:CarePro/Common/logout.feature')
     
   # Login to UM Portal again with CR User
   * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
   # Search for auth request id created by CR user 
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
     

   # LogOff CR User from UM Portal
   * switchPage(appUrl + 'Determination/Search/Search')
   * call read('classpath:CarePro/Common/logout.feature')

   # Login to UM portal application
   * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

   # Create New Oncology request
   # General Information
   * Ele(a.txt,'New Request').waitFor().click()
   * Ele(span.txt,'Loading...','waitUntilDisappear')
   * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType).delay(5000)
   * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel).delay(5000)
   * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(5000)
   * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
   * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
   * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
   * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.ProviderRequest)

   # Add requesting provider details
   * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName)
   * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click()
   * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.NetworkName)
   * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName)
   * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
   * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(3000)

   # Select Place of Service
   * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

   # Add Patient Information
   * Ele(input.partName,'ExternalId').input(getauthcreationdata.MemberId)
   * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
   * Ele(span.txt,'Loading...','waitUntilDisappear')
   * Ele(tblCell.partTxt,getauthcreationdata.MemberId).waitFor().click()
   * Ele(input.value,'Select Member').waitFor().click()
   * Ele(span.txt,'Loading...','waitUntilDisappear')
   * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
   * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
   * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
   * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"

   # Reorder flow 
   * Ele(button.txt,'Reorder').click().delay(60000)
   * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(3000)
   * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority).delay(2000)
   * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName).delay(2000)
   * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
   * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(3000)
   * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
   * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.addDaysCurrentDate(7) + Key.ENTER).delay(5000)

   # Load Reorder Q&A
   * Ele(input.value,'Load Reorder Q&A').click().delay(10000)
   * Ele(label.txt,'More than 60 days ago').scroll().click().delay(3000)
   # Add additional comment
   * def additionalComment = randomAlphanumeric(100)
   * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

   # Click on Next button
   * Ele(button.txt,'Next').click()
   * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
   * delay(2000)

  
   * Ele(input.partId,'PhoneNumber').input(getauthcreationdata.PhoneNumber).delay(2000)
   * Ele(textarea.partName,'PhoneCallInitiatedDocumentationViewModel').input(additionalComment).delay(2000)

   # Click on Submit button
   
   * Ele(button.txt,'Submit').waitFor().click()

   # Save reference number into variable
   * retry(100,3000).waitFor(tag.strong)
   * Ele(a.class,'authRequestLink').waitFor().delay(3000)
   * def newauthgenerated = Ele(a.class,'authRequestLink','getText')
   * print "UM Oncology Pend Review Auth Generated after Approved Auth Reorder: "+ newauthgenerated

   # Verify auth request pending review and get Reference number
   * match text(tag.strong).trim() == "PENDING REVIEW"
   * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Reordered auth request is not generated successfully")

   # Clean the Auth via void API
   * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus') {authReqName : #(newauthgenerated)}
   * print "UM Oncology Pend Review Auth Generated By Reorder Voided via API "+ newauthgenerated




@UMOncologyReorderApproved @UMPortal
Scenario: Oncology: Create Pend Review auth using IC user , Approve using CR user, and Reorder using IC user that AA

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_approved_reorderauth_creation_data)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1) 
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Oncology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.ProviderRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click()* Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.NetworkName)
    * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getauthcreationdata.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"

   # Assertion Pending here
   # Add clinical Information like Diagnosis code ECOG
   * Ele(input.partName,'DiagnosisCodeDesc').waitFor().input(getauthcreationdata.DiagnosisCode)
   * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
   * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory)
   * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType)
   * Ele(select.partName,'Ecog').waitFor().select("{}"+getauthcreationdata.ECOG)
   * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

   # Custom Selection additional service item
   * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode).delay(5000)
   * Ele(input.id,'btnSearchServiceItem').waitFor().click()
   * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

   # Supportive Medication
   * Ele(select.partName,'TypeOfMedication').waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(2000)
   * Ele(select.partName,'DirectionsForUse').select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
   * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input("1")
   * Ele(select.partName,'NumberOfCycles').waitFor().select("{}2")

   # Enter Service Start date
   * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

   # Add additional comment
   * def additionalComment = randomAlphanumeric(100)
   * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

   # Click on Next button
   * Ele(button.txt,'Next').click()

   # Click on Submit button
   * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
   * Ele(button.txt,'Submit').waitFor().click()

   # Save reference number into variable
   * retry(100,3000).waitFor(tag.strong)
   * Ele(a.class,'authRequestLink').waitFor().delay(3000)
   * def refNumber = Ele(a.class,'authRequestLink','getText')
   * print "UM Oncology Pend Review Auth Generated: "+ refNumber

   # Verify auth request pending review and get Reference number
   * match text(tag.strong).trim() == "PENDING REVIEW"
   * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")   

   # Click on authlink and proceed to modify
   * Ele(a.class,'authRequestLink').click().delay(20000)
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
   * print "UM Oncology Auth Sucessfully Modified "+ refNumber
   * switchPage(appUrl + 'Determination/Home/Index')

   # LogOff IC User from UM Portal
   * call read('classpath:CarePro/Common/logout.feature')
     
   # Login to UM Portal again with CR User
   * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
   # Search for auth request id created by CR user 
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
     

   # LogOff CR User from UM Portal
   * switchPage(appUrl + 'Determination/Search/Search')
   * call read('classpath:CarePro/Common/logout.feature')

   # Login to UM portal application
   * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

   # Create New Oncology request
   # General Information
   * Ele(a.txt,'New Request').waitFor().click()
   * Ele(span.txt,'Loading...','waitUntilDisappear')
   * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType).delay(5000)
   * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel).delay(5000)
   * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(5000)
   * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
   * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
   * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
   * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.ProviderRequest)

   # Add requesting provider details
   * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName)
   * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click()
   * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.NetworkName)
   * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName)
   * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
   * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(3000)

   # Select Place of Service
   * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

   # Add Patient Information
   * Ele(input.partName,'ExternalId').input(getauthcreationdata.MemberId)
   * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
   * Ele(span.txt,'Loading...','waitUntilDisappear')
   * Ele(tblCell.partTxt,getauthcreationdata.MemberId).waitFor().click()
   * Ele(input.value,'Select Member').waitFor().click()
   * Ele(span.txt,'Loading...','waitUntilDisappear')
   * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
   * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
   * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
   * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"

   # Reorder flow 
   * Ele(button.txt,'Reorder').click().delay(60000)
   * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(3000)
   * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority).delay(2000)
   * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName).delay(2000)
   * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
   * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(3000)
   * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
   * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.addDaysCurrentDate(7) + Key.ENTER).delay(5000)

   # Load Reorder Q&A
   * Ele(input.value,'Load Reorder Q&A').click().delay(10000)
   * Ele(label.txt,'Completion of the planned 6 months of therapy with one of the following regimens: BR, R-CVP, R-CHOP').scroll().click().delay(3000)
   # Add additional comment
   * def additionalComment = randomAlphanumeric(100)
   * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

   # Click on Next button
   * Ele(button.txt,'Next').click()
   * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
   * delay(2000)

  
   * Ele(input.partId,'PhoneNumber').input(getauthcreationdata.PhoneNumber).delay(2000)
   * Ele(textarea.partName,'PhoneCallInitiatedDocumentationViewModel').input(additionalComment).delay(2000)

   # Click on Submit button 
   * Ele(button.txt,'Submit').waitFor().click()

   # Save reference number into variable
   * retry(100,3000).waitFor(tag.strong)
   * Ele(a.class,'authRequestLink').waitFor().delay(3000)
   * def newauthgenerated = Ele(a.class,'authRequestLink','getText')
   * print "UM Oncology Approved Auth Generated after Approved Auth Reorder: "+ newauthgenerated

   # Verify auth request approved and get Reference number
   * match text(tag.strong).trim() == "APPROVED"
   * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Reordered auth request is not generated successfully")

   # Clean the Auth via void API
   * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus') {authReqName : #(newauthgenerated)}
   * print "UM Oncology Approved Auth Generated By Reorder Voided via API "+ newauthgenerated