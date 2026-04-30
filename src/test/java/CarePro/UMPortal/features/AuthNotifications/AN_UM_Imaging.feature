@UMPortal @Imaging @parallel=false @UMAuthNotificationValidation
Feature: Imaging: Submit New Request with custom procedures + skip Q&A

Background: Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMImagingPendNotificationValidation
Scenario: Imaging: Create New auth Request in pending review and approve it with CR user and verify the auth request notifications letters.


    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_imaging_pendreview_auth_creation)
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.SiteOfService)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
   
    # Add clinical Information like primary service and diagnocode
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ProcedureCode)
    * Ele(input.value,'ADD ANOTHER SERVICE').scroll().click()
    * Ele(span.txt,getauthcreationdata.ProcedureCode).click()
    * match Ele(tr.serviceitemtype,'Custom Procedure','title') == getauthcreationdata.ProcedureCode

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # validate um retro standard functionality 
    # * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrocrossinglimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrowithinlimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})

    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')

    # Submit pending review auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}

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
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Service Request Finalized"
    * print "RadOnc Auth Sucessfully Approved "+ refNumber

    # Validate auth request notifications letters
    # For Imaging, Only member notification is enabled so validation is done for member notification only
   * def i = 0
    * def verifyNotificationDocsForApprovedAuth = 
    """
        function(){
            Ele(a.class,'doc-refresh').scroll().waitFor().click()
            delay(2000)
            if(Ele(td.partTxt,'Member Notification',"isExists")){
                let isMemNotification = karate.match("text(td.partTxt.replaceAll('<replace>','Member Notification')).trim() contains 'Member Notification'").pass
                if(!isMemNotification) karate.fail("Member Notification not found")
                return true;
            }
            if(i == 39){
                karate.fail("Notification documents not found after 40 attempts")
            }
            i++;
            return null;
        }
    """
    * retry(40,10000).waitUntil(verifyNotificationDocsForApprovedAuth)
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationName).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    
   


   
@ImagingApprovedAuthNotificationValidation
Scenario: Imaging: Create New auth Request in approved status and verify the auth request notifications letters. 

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_imaging_approved_auth_creation)

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.SiteOfService)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
   
    # Add clinical Information like primary service and diagnocode
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click().delay(6000)
    
    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.checkboxitemvalue,'6e315c50-00ee-ea11-a2ee-00505685f608').waitFor().click().delay(3000)

    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click().delay(6000)

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(6000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # validate um retro standard functionality 
    # * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrocrossinglimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})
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
    # For Imaging, Only member notification is enabled so validation is done for member notification only
   * def i = 0
    * def verifyNotificationDocsForApprovedAuth = 
    """
        function(){
            Ele(a.class,'doc-refresh').scroll().waitFor().click()
            delay(2000)
            if(Ele(td.partTxt,'Member Notification',"isExists")){
                let isMemNotification = karate.match("text(td.partTxt.replaceAll('<replace>','Member Notification')).trim() contains 'Member Notification'").pass
                if(!isMemNotification) karate.fail("Member Notification not found")
                return true;
            }
            if(i == 39){
                karate.fail("Notification documents not found after 40 attempts")
            }
            i++;
            return null;
        }
    """
    * retry(40,10000).waitUntil(verifyNotificationDocsForApprovedAuth)
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationName).trim()


    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName

@ImagingADAuthNotificationValidation
Scenario: Imaging: Create New auth Request in adverse determination status and verify the auth request notifications letters.

    # Defining after sceanrio for voiding auth post execution and failures
    * def isPending = karate.get('isPending',0)
    * def isAuthAD = karate.get('isAuthAD',0)
    * def afterExecution = 
    """
        function(){
            if(isPending == 1){
                karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})
            }
            if(isAuthAD == 1){
                karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@OverturnAuthRequestToICUser')
            }
        }
    """
    * karate.configure('afterScenario', afterExecution)

    # Create New Imaging Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Imaging.feature@ImagingPendReview') {isVoid: 0}
    * karate.set("isPending", 1)
    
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
    * Ele(label.txt,'Does Not Meet NCCN Imaging Appropriate Use Criteria').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    # Set flags for auth AD to 1 to overturn auth after execution to avoid duplication
    # and pending status to 0 as AD auth is not in pending status
    * karate.set("isAuthAD", 1)
    * karate.set("isPending", 0)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Adverse Determination"
    * print "Auth Sucessfully Adverse Determined "+ refNumber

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

   

   
