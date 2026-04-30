@UMPortal @UMSurgicalOncology @UMAuthApprove
Feature: Surgical Oncology: Approve Auth


@UMSurgicalOncologyApprove
Scenario: Surgical Oncology: CR Approve PendReview Skip Q&A Auth created by IC
 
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
