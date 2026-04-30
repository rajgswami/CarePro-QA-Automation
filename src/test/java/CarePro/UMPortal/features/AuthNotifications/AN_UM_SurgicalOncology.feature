@UMPortal @UMSurgicalOncology @parallel=false @UMAuthNotificationValidation
Feature: SurgicalOncology: Submit New Requests with different Status
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@SurgOncApprovedAuthNotificationValidation
Scenario: SurgicalOncology: Create New auth Request in approved status and verify the auth request notifications letters.  
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_surgoncapproved_auth_creation_data)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})
    * Ele(input.partId,'IsPatientInOffice').click()

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').scroll().waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Tin').input("12-3456789")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address1').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_City').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Zipcode').input("12343")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_PlaceOfServiceName').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Npi').input("2323232345")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address2').input("42342").delay(3000)
    * Ele(select.id,'PlaceOfServiceBaseViewModel_State').select("{}FL")

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.PatientMemberID), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').scroll().input(getauthcreationdata.SurgOncDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)

    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.SurgOncIndication).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.SurgOncTumourType).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Stagingwithimagingperformed).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Ispatienteligibleforsurgery).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Indicationforprocedure).waitFor().click()

    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.SurgOncApprovedRegimen).waitFor().click().delay(6000)
    # * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Treatment Start Date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(5000)
   
    # validate um retro standard functionality 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrocrossinglimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrowithinlimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})
   
    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')

    # Submit approved auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitApproved' ){ Specialty: #(getauthcreationdata.Specialty)}
   
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Proceed auth details page 
    * switchPage(appUrl +'determination/request/detail')

    # Validate auth request notifications letters
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForApprovedAuth')
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationName).trim()
    * def providerNotificationDocName = text(providerNotificationName).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName


@SurgOncPendingAuthNotificationValidation
Scenario: SurgicalOncology: Create New auth Request in pending review and approve it with CR user and verify the auth request notifications letters.
   
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
   
    
    # Proceed to action and approve auth 
    * switchPage(appUrl +'determination/request/detail')

    # Validate notification documents for pending review auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForPendingReviewAuth')

    # Proceed to action and approve auth 
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'approve').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Action/Approve')
    
    # Select approval Reason
    * Ele(label.txt,'Clinically appropriate variance').waitFor().click()
    * Ele(label.partTxt,'Meets PRLS per Humana HCO 01-058 Policy').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Service Request Finalized"
    * print "UM Surgical Oncology Auth Sucessfully Approved "+ refNumber

    # Validate auth request notifications letters
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForApprovedAuth')
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationName).trim()
    * def providerNotificationDocName = text(providerNotificationName).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName

@SurgOncADAuthNotificationValidation
Scenario: Surgical Oncology: Create New auth Request in adverse determination status and verify the auth request notifications letters.
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_surgoncpendreview_auth_creation_data)

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})
    * Ele(input.partId,'IsPatientInOffice').click()

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.RequestingNetworkName)
    * Ele(input.partName,'SubmittedByName').scroll().input(getauthcreationdata.ProviderLastName)
    * Ele(li.txt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)

    # Fill Servicing Provider Details and validate Practice Phone Fax 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMNewrequestServicingProviderValidation',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.PatientMemberID), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.SurgOncDiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.SurgOncServiceItem)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.SurgOncServiceItem).click().delay(5000)
    * Ele(input.partId,'ServiceItem_Quantity').input(getauthcreationdata.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")

    # validate submitted by phone fax details 
    * if(!Ele(span.txt,'0000000000' ,"isExists")) karate.fail("SubmittedByPhone not displayed on review and submit page")
    * if(!Ele(span.txt,'0101010101' ,"isExists")) karate.fail("SubmittedByFax not displayed on review and submit page")
   
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click()
    * karate.set("isPending", 1)
    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM SurgicalOncology Pending Review Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    
    # Proceed to action and fill needs attention details as CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'9d1cdc54-8113-e911-80e6-005056855f9a').waitFor().click().delay(20000)
    
    # Select PEER to PEER Needs Attention Reason
    * switchPage(appUrl +'Determination/Activity/NeedsAttention')
    * Ele(label.txt,'Requested dose does not meet dosing guidelines').waitFor().click()
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * print "Auth Needs Attention Added Successfully "+ refNumber

    # Click on Work On to move status to Clinical Review
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.id,'authdetailWorkOnButton').waitFor().click()

    # Perform AD over the auth via action
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'ad').waitFor().click()
    * switchPage(appUrl +'Determination/Action/RAD')
    * Ele(a.txt,'Proceed').waitFor().click()

    # Add CLINICAL REVIEWER RATIONALE Comment and submit AD
    * def additionalComment = randomAlphanumeric(60)
    * Ele(textarea.id,'clinicalReviewerRationale').scroll().waitFor().input(additionalComment)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().waitFor().input(additionalComment).delay(2000)
    * Ele(input.partValue + "[type='button']",'AD').waitFor().click().delay(5000)
    * Ele(label.txt,'Does Not Meet Health Plan Policy').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    # Set flags for auth AD to 1 to overturn auth after execution to avoid duplication
    # and pending status to 0 as AD auth is not in pending status
    * karate.set("isAuthAD", 1)
    * karate.set("isPending", 0)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Adverse Determination"
    * print "UM Surgical Oncology Auth Sucessfully Adverse Determined "+ refNumber

    # Generate notification letters for AD auth by IC user and validate the documents generated
    # LogOff CR User from UM Portal
    * switchPage(appUrl +'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with IC User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Search for auth request id created by IC user in Notifiction and work on auth request
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@WorkOnAuthRequest')

    # Generate notification letters for AD auth
   * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@GenerateNotificationDocumentsForADAuth')

    # Search for auth request id created by IC user 
    * switchPage(appUrl +'Determination/Home')
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    
    # Proceed auth details page 
    * switchPage(appUrl +'determination/request/detail')

    # Validate auth request notifications letters
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForADAuth')
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationForADAuth).trim()
    * def providerNotificationDocName = text(providerNotificationNameForADAuth).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName
    * print "Auth notification documents validated successfully for AD auth "+ refNumber
