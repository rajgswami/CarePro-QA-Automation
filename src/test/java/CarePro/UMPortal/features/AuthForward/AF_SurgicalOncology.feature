@UMPortal @UMSurgicalOncology @UMAuthForward
Feature: Surgical Oncology: Forward Auth


@UMSurgicalOncologyForward
Scenario: Surgical Oncology: IC Forward PendReview Skip Q&A Auth created by IC 

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with IC User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
  
    # Proceed to action and approve auth 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'forward').waitFor().click().delay(10000)
    * switchPage(appUrl +'Determination/Action/Forward')
    
    # Select Forwarded Out Of Scope Reason
    * Ele(label.txt,'Out of Scope Out of Network').waitFor().click()
    * Ele(label.txt,'Out of Scope Inpatient Request').waitFor().click()

    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit Forwarded Reason
    * Ele(input.value,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Forwarded Request Only"
    * print "UM Surgical Oncology Auth Sucessfully Forwarded "+ refNumber