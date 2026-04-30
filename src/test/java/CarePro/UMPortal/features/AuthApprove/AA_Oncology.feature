@UMPortal @Oncology @UMAuthApprove
Feature: Oncology: Approve Auth


@OncologyApprove @CenteneOH @HumanaNational
Scenario: Oncology: CR Approve PendReview Skip Q&A Auth created by IC
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}
    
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
    * Ele(label.txt,'Meets Peer-Reviewed Literature Support').waitFor().click()
    * Ele(label.partTxt,'Continuation of non-preferred drug').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * delay(15000)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Medication Request Finalized"
    * print "Oncology Auth Sucessfully Approved "+ refNumber




@Oncologyemblemapprove @ignore
Scenario Outline: Oncology: CR Approve PendReview Skip Q&A Auth created by IC  - <NotificationType>
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyEmblemPendReview') {isVoid: 0, memberid:<Memberid>}
    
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
    * Ele(input.id,'f9f983b7-00b0-e511-8c8c-00155d506602').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(60)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Medication Request Finalized"
    * print "Auth Sucessfully Approved "+ refNumber

    # Time taken for out bound file creation
    * delay(240000)
    * print "OutBound File Generated for auth"+ refNumber


    # Data Sets Supplied for different notification
    Examples:
    |Memberid      |NotificationType       |
    # Automation Data Sets can be used for day today testing work
    # |K4053833701   |ElectronicVerbalSpanish|
    # |K3777917901   |MailVerbalEnglish      |
    # |W8055514705   |MailElectronicSpanish  |
    # |W8050888406   |BothElectronicChinese  |

    # Emblem QA Integration Test MemberId's use only During IT
    # |JGH00095J01   |ElectronicVerbal|
    # |AGH00400J01   |MailElectronic|
    # |ADR80219S01   |ElectronicElectronic|
    # |KX000610501   |MailVerbal|
    # |JGH00096J01   |MailVerbal|
    # |KX000610401   |ElectronicVerbal|
    # |ADR14964D01   |MailElectronic|
    # |ADR16770C01   |ElectronicVerbal|

