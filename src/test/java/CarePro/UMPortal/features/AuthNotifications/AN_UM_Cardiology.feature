@UMPortal @parallel=false @UMAuthNotificationValidation
Feature: Create New Auth Requests with different Status and validate functionalities

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
   
@UMCardiologyPendNotificationValidation
Scenario: Cardiology: Create New auth Request in pending review and approve it with CR user and verify the auth request notifications letters.
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create pend review Cardio auth
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview')

    # Validate the documents generated    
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
    * Ele(input.partClass,'reasoneCodeCheck').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApproveAuc').waitFor().click()
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Service Request Finalized"
    * print "Cardiology Auth Sucessfully Approved "+ refNumber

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
   


    
@CardioApprovedAuthNotificationValidation
Scenario: Cardiology: Create New auth Request in approved status and verify the auth request notifications letters.
    
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    
    # Create Cardio request and approve
    * call read('classpath:CarePro/UMPortal/features/AuthApprove/AA_Cardiology.feature@CardiologyApprove')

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

@CardioADAuthNotificationValidation
Scenario: Cardiology: Create New auth Request in adverse determination status and verify the auth request notifications letters.

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    
    # Create cardio auth and AD  
    * call read('classpath:CarePro/UMPortal/features/AuthAdverseDetermination/AD_Cardiology.feature@CardiologyAD')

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