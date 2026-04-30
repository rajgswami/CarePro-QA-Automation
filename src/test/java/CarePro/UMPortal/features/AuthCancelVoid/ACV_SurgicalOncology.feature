@UMPortal @UMSurgicalOncology @parallel=false @UMAuthCancelVoid
Feature: UM SurgicalOncology: Cance & Void Auth Request


@UMSurgicalOncologyCancel
Scenario: Surgical Oncology: Cancel PendReview SkipQ&A Auth

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Surgonc request
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with FLR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.FLRUMUser), password: #(VAR.FLRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
  
    # Proceed to action and cancel auth 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'cancel / void').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Action/CancelVoid')
    
    # Select Cancel Reason
    * Ele(input.id,'c666d79e-2715-e911-80e6-005056855f9a').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(140)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit Cancel Reason
    * Ele(input.id,'submitCancelVoid').waitFor().click()
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Request Withdrawn By Peer Review"
    * print "UM Surgical Oncology PendReview Auth Sucessfully Cancelled "+ refNumber


    
@UMSurgicalOncologyVoid
Scenario: Surgical Oncology: Void PendReview SkipQ&A Auth

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New surgonc request
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with FLR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.FLRUMUser), password: #(VAR.FLRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
     
    # Proceed to Action and Cancel/Void Auth 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'cancel / void').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Action/CancelVoid')
    
    # Select Void Reason
    * Ele(input.id,'d3e95898-2a00-ea11-80f8-005056855f9a').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(110)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit Void Reason
    * Ele(input.id,'submitCancelVoid').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Void"
    * print "UM Surgical Oncology Pend Review Auth Sucessfully Voided "+ refNumber
