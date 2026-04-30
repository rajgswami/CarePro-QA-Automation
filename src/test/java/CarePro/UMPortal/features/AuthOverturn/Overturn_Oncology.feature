@Oncology
Feature: Oncology: Auth Overturn Workflow


@OncologyOverturn @UMPortal
Scenario: Oncology: Overturn by IC
         
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
        
    # Create new request and AD Oncology scenario
    * call read('classpath:CarePro/UMPortal/features/AuthAdverseDetermination/AD_Oncology.feature@OncologyAD') {isVoid: 0}

    # LogOff IC User from UM Portal
    * switchPage(appUrl +'Determination/Home')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login as IC user
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
     
    # Click on Overturn
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'overturn').waitFor().click()
    * Ele(input.id,'SubmitOverturnAppeal').waitFor().click().delay(5000)
    * Ele(input.id,'SubmitOverturnAppeal').waitFor().click().delay(5000)
    * Ele(button.partClass,'message-okay-button').waitFor().click()
   # * Ele("div[id='MessageDialog'] ~ div "+button.partClass,'message-okay-button').waitFor().click()
    * waitFor("//h2")
    * match text("h2") contains "Overturn Appeal"
    * def newauthgenerated = Ele(span.id,'authRequestId_GUID','getText')
    * print "Oncology Auth overturned "+ newauthgenerated

    # Clean the Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "Oncology overturned Auth voided via API "+ newauthgenerated



        
        
        