@Oncology @parallel=false
Feature: Oncology: Modify & Submit Auth Request

 


@UMPortal @Oncologymodify
Scenario: Oncology: IC user Modify, Skip Q&A, Save & Close Auth

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}

    # Click on authlink and proceed to modify
    * Ele(a.class,'authRequestLink').click().delay(20000)
   
    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')
 
    # Enter to be modified data in auth request
    * Ele(input.id,'red').waitFor().clear()
    * Ele(input.id,'red').input(dateTime.addDaysCurrentDate(4) + Key.ENTER)
    * Ele(select.name,'IsPatientInOffice').waitFor().select("{}Yes")
    * Ele(select.name,'siteOfServiceAdminPicker').waitFor().select("{}Provider Office").delay(2000)
 
    # Submit Changes and approve the changes
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(5000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.' ,"isExists")) karate.fail("Auth modification failed with user/provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(5000)
    * print "UM Oncology Pending Review Auth Sucessfully Modified "+ refNumber
   
    


@UMPortal @OncologymodifyCRsubmit
Scenario: Oncology: CR user Modify, Skip Q&A, Approve the Auth

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    
    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')
 
    # Enter to be modified data in auth request
    * Ele(input.id,'red').waitFor().clear()
    * Ele(input.id,'red').input(dateTime.addDaysCurrentDate(4) + Key.ENTER)
    * Ele(select.name,'IsPatientInOffice').waitFor().select("{}Yes")
    * Ele(select.name,'siteOfServiceAdminPicker').waitFor().select("{}Provider Office").delay(2000)
 
    # Submit Changes and save & close
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(5000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.' ,"isExists")) karate.fail("Auth modification failed with user/provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(5000)
    * print "UM Oncology Pending Review Auth Sucessfully Modified "+ refNumber

    


@UMPortal @OncologymodifyFLRsubmit
Scenario: Oncology: FLR user Modify PendReview Skip Q&A, Save & Close Auth

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.FLRUMUser), password: #(VAR.FLRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    
    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')
 
    # Enter to be modified data in auth request
    * Ele(input.id,'red').waitFor().clear()
    * Ele(input.id,'red').input(dateTime.addDaysCurrentDate(4) + Key.ENTER)
    * Ele(select.name,'IsPatientInOffice').waitFor().select("{}Yes")
    * Ele(select.name,'siteOfServiceAdminPicker').waitFor().select("{}Provider Office").delay(2000)
 
    # Submit Changes and save & close
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(5000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.' ,"isExists")) karate.fail("Auth modification failed with user/provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(5000)
    * print "UM Oncology Pending Review Auth Sucessfully Modified "+ refNumber




@develop @OncologymodifyApprove
Scenario Outline: Oncology: Modify SkipQ&A and Approve from Modify Screen as per - <UserType>

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR & FLR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    
    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')
 
    # Enter to be modified data in auth request
    * Ele(input.id,'red').waitFor().clear()
    * Ele(input.id,'red').input(dateTime.addDaysCurrentDate(4) + Key.ENTER)
    * Ele(select.name,'IsPatientInOffice').waitFor().select("{}Yes")
    * Ele(select.name,'siteOfServiceAdminPicker').waitFor().select("{}Provider Office").delay(2000)

    # Submit Changes and approve the changes
    * Ele(input.id,'ApproveAndSubmitAuth').waitFor().scroll().click().delay(2000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.',"isExists")) karate.fail("Auth modification failed with provider is not allowed message")
    * switchPage(appUrl +'Determination/Action/Approve')

        * def verifyuserRole =
    """
    function(){
        if(UserName == VAR.CRUMUser)
    { 


     Ele(label.txt,'Meets Peer-Reviewed Literature Support').waitFor().click()
     Ele(label.partTxt,'Continuation of non-preferred drug').waitFor().click()
     Ele(label.partTxt,'Meets Arizona Health Care Cost Containment').waitFor().click()
           }

        if(UserName == VAR.FLRUMUser)
    { 


     Ele(label.txt,'Meets Peer-Reviewed Literature Support').waitFor().click()
     Ele(label.partTxt,'Continuation of non-preferred drug').waitFor().click()
           }

    }

    """
    * call verifyuserRole

    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)
   
    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * delay(15000)
    * switchPage(appUrl +'Determination/Request/Detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Medication Request Finalized"
    * print "Oncology Auth Sucessfully Approved "+ refNumber
   
    Examples:
    |UserName                 |PassWord                   |UserType                   |
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
