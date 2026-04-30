@RadiationOncology
Feature: Radiation Oncology: Auth Overturn Workflow



@RadOncOverturn @Develop
Scenario: Radiation Oncology: Overturn by IC
             
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
            
    # Create new request and AD Radiation Oncology scenario
    * call read('classpath:CarePro/UMPortal/features/AuthAdverseDetermination/AD_RadiationOncology.feature@RadOncAD') {isVoid: 0}
    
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
    * Ele(input.id,'SubmitOverturnAppeal').waitFor().click()
    * Ele(input.id,'SubmitOverturnAppeal').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * Ele("div[id='MessageDialog'] ~ div "+button.partClass,'message-okay-button').waitFor().click()
    * waitFor("//h2")
    * match text("h2") contains "Overturned Appeal"
    * def newauthgenerated = Ele(span.id,'authRequestId_GUID','getText')
    * print "Radiation Oncology Auth overturned "+ newauthgenerated

    # Clean the Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "Radiation Oncology overturned Auth voided via API "+ newauthgenerated