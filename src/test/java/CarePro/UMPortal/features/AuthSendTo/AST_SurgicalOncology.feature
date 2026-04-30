@UMPortal @UMSurgicalOncology  @parallel=false
Feature: Surgical Oncology: Auth Send to Functionality


@UMSurgicalOncologyICSendtoCr
Scenario: Surgical Oncology: IC send to CR
         
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
        
    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview') {isVoid: 0}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
         
    # Proceed to Send to CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to CR').waitFor().click().delay(3000)
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Clinical Review"
    * print "UM Surigical Oncology Auth Sucessfully Sent to Clinical Review "+ refNumber


    
    
@UMSurgicalOncologyICSendtoFlr
Scenario: Surgical Oncology: IC send to FLR, FLR send to CR
         
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
        
    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview') {isVoid: 0}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
 
    # IC Send To FLR 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to FLR').waitFor().click().delay(3000)
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "First Level Review"
    * print "Auth Sucessfully sent to FLR "+ refNumber

    # LogOff IC User from UM Portal
    * switchPage(appUrl +'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with FLR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.FLRUMUser), password: #(VAR.FLRUMPassword)}

    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
     
    # Proceed to Send to CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to CR').waitFor().click().delay(3000)
    * switchPage(appUrl +'Determination/Assignment')
    * Ele(input.id,'c4ed1076-a313-e911-80e6-005056855f9a').waitFor().click()
    * Ele(input.id,'tokenHeaderValue').waitFor().input('testAutomation')
    * Ele(input.id,'contactNumber').input('1111111111')
    * Ele(input.id,'contactName').input('test')
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Clinical Review"
    * print "UM Surgical Oncology Auth Sucessfully Sent to Clinical Review "+ refNumber
    
    



