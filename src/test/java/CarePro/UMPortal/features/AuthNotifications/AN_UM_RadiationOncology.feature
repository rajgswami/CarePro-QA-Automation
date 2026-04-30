@UMPortal @RadOnc @parallel=false @UMAuthNotificationValidation
Feature: RadiationOncology: Submit New Requests with different Status

Background: Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@RadOncPendingAuthNotificationValidation
Scenario: RadiationOncology: Create New auth Request in pending review and approve it with CR user and verify the auth request notifications letters.

   # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthApprove/AA_RadiationOncology.feature@RadOncApprove')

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



@RadOncApprovedAuthNotificationValidation
Scenario: Radiation Oncology: Create New auth Request in approved status and verify the auth request notifications letters.  

 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create RadOnc Auth
    * call read('classpath:CarePro/UMPortal/features/AuthApprove/AA_RadiationOncology.feature@RadOncApprove')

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

@RadOncoADAuthNotificationValidation
Scenario: Radiation Oncology: Create New auth Request in adverse determination status and verify the auth request notifications letters.

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Radiation Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_RadiationOncology.feature@RadOncPendreview') {isVoid: 0}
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
    * Ele(label.txt,'Does Not Meet NCCN Radiation Therapy Compendium').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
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

   
