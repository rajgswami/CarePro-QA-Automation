@RadiationOncology
Feature: Radiation Oncology: Auth Adverse Determination workflow


@RadOncAD @UMPortal
Scenario: Radiation Oncology: CR completes Peer to Peer and marks Adverse Determination Status and IC generates notification 
 
    # Define after sceanrio for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Radiation Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_RadiationOncology.feature@RadOncPendreview') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
        
    # Enter Peer to Peer Call details
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthActivity_Steps.feature@UMAuthActivitySelectDocumentationPeerToPeer')    
    
    # Click on Work On to move status to Clinical Review
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.id,'authdetailWorkOnButton').waitFor().click().delay(3000)

    # Perform AD over the auth via action
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'ad').waitFor().click().delay
    * switchPage(appUrl +'Determination/Action/RAD')
    * Ele(a.txt,'Proceed').waitFor().click().delay(10000)

    # Add CLINICAL REVIEWER RATIONALE Comment and submit AD
    * def additionalComment = randomAlphanumeric(5000)
    * Ele(textarea.id,'clinicalReviewerRationale').scroll().waitFor().input(additionalComment)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().waitFor().input(additionalComment).delay(2000)
    # * if(!Ele(label.txt,'0 characters remaining', "isExists")) karate.fail("5000 characters not accepted")
    * Ele(input.partValue + "[type='button']",'AD').waitFor().click().delay(5000)
    * Ele(label.txt,'Does Not Meet Health Plan Policy').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click().delay(15000)
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(3000)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Adverse Determination"
    * print "UM Radtiation Oncology Auth Sucessfully Adverse Determined "+ refNumber
    * switchPage(appUrl +'determination/request/detail')
    * driver.close()

    # LogOff CR User from UM Portal
    * switchPage(appUrl +'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with IC User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Search for auth request id created by IC user in Notifiction and work on auth request
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@WorkOnAuthRequest')

    # Generate notification letters for AD auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@GenerateNotificationDocumentsForADAuth')