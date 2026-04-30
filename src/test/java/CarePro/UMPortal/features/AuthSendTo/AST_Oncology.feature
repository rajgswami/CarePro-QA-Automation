@UMPortal @Oncology  @parallel=false
Feature: Oncology: Auth Send to Functionality


@ICsendToPharmacy
Scenario: Oncology: IC send to Pharmacy
     
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}
        
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
      
    # Proceed to Send to Pharmacy
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to Pharmacy').waitFor().click()
    * switchPage(appUrl +'Determination/Assignment')
    * Ele(input.id,'contactNumber').input('1111111111')
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Clinical Trial"
    * print "UM Oncology Auth Sucessfully Sent to Pharmacy "+ refNumber




@CRSendtoPharmacy
Scenario: Oncology: CR send to Pharmacy
     
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
        
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
     
    # Proceed to Send to CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to CR').waitFor().click().delay(3000)
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Clinical Review"
    * print "Auth Sucessfully sent to Clinical Review "+ refNumber

    # LogOff IC User from UM Portal
    * switchPage(appUrl +'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}

    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
     
    # Proceed to Send to Pharmacy
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to Pharmacy').waitFor().click()
    * switchPage(appUrl +'Determination/Assignment')
    * Ele(input.id,'contactNumber').input('1111111111')
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Clinical Trial"
    * print "UM Oncology Auth Sucessfully Sent to Pharmacy "+ refNumber


    
    
@FLRsendToPharmacy
Scenario: Oncology: FLR send to Pharmacy
     
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}
        
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
     
    # Proceed to Send to Pharmacy
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'SEND TO').waitFor().click()
    * Ele(a.sendtoName,'Send to Pharmacy').waitFor().click()
    * switchPage(appUrl +'Determination/Assignment')
    * Ele(input.id,'contactNumber').input('1111111111')
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Clinical Trial"
    * print "UM Oncology Auth Sucessfully Sent to Pharmacy "+ refNumber
    

    



