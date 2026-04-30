@Cardiology @parallel=false
Feature: Cardiology: Modify & Submit Auth Request


@UMPortal @CardiomodifyIC  
Scenario: Cardiology: IC user Modify, Skip Q&A, Save & Close Auth

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New cardiology request
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}

    # Click on authlink and proceed to modify using the same IC user
    * Ele(a.class,'authRequestLink').click().delay(20000)

    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')

    # call servicing provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServicingProviderPhoneFaxDetails')

    # call ServiceDate ReasonDetails modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServiceDateReasonDetails')

    # Submit Changes and save and close
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(2000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.' ,"isExists")) karate.fail("Auth modification failed with provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(5000)
    * print "UM Cardiology Pending Review Auth Sucessfully Modified by IC User"+ refNumber
    

@CardiomodifyCR @UMPortal
Scenario: Cardiology: CR user Modify, Skip Q&A, Save & Close Auth
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New cardiology request
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}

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

    # call servicing provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServicingProviderPhoneFaxDetails')

    # call ServiceDate ReasonDetails modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServiceDateReasonDetails')
   
    # call UMAuthModifyEditQADiagnosisReasoncode modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyEditQADiagnosisReasoncode')

    # Submit Changes and save and close
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(2000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.',"isExists")) karate.fail("Auth modification failed with provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(10000)

    * switchPage(appUrl +'Determination/Request/Detail')
    * if(!Ele(a.partTxt,'Clinical Questions and Answers:',"isExists")) karate.fail("Clinical Questions and Answers: label not displayed")
    * if(!Ele(span.partTxt,'Updated',"isExists")) karate.fail("updated label not displayed")
    * if(!Ele(a.txt,'Modification History:',"isExists")) karate.fail("Modification History: label not displayed")
    * print "UM Cardiology Pending Review Auth Sucessfully Modified by CRUser "+ refNumber



@CardiomodifyFLRsubmit @UMPortal
Scenario: Cardiology: FLR user Modify PendReview Skip Q&A, Save & Close Auth

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New cardiology request
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with FLR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.FLRUMUser), password: #(VAR.FLRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')

    # call servicing provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServicingProviderPhoneFaxDetails')

    # call ServiceDate ReasonDetails modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServiceDateReasonDetails')
   
    # call UMAuthModifyEditQADiagnosisReasoncode modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyEditQADiagnosisReasoncode')

    # Submit Changes and approve the changes
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(2000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.',"isExists")) karate.fail("Auth modification failed with provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(10000)

    * switchPage(appUrl +'Determination/Request/Detail')
    * if(!Ele(a.partTxt,'Clinical Questions and Answers:',"isExists")) karate.fail("Clinical Questions and Answers: label not displayed")
    * if(!Ele(span.partTxt,'Updated',"isExists")) karate.fail("updated label not displayed")
    * if(!Ele(a.txt,'Modification History:',"isExists")) karate.fail("Modification History: label not displayed")
    * print "UM Cardiology Pending Review Auth Sucessfully Modified by FLRUser "+ refNumber




@develop @CardiomodifyApprove
Scenario Outline: Cardiology: CR User Modify SkipQ&A and Approve from Modify Screen as per - <UserType>

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Create New cardiology request
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # call auth modify action common feature 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')
   
    # call requesting provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyRequestingProviderPhoneFaxDetails')

    # call servicing provider phone fax modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServicingProviderPhoneFaxDetails')

    # call ServiceDate ReasonDetails modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyServiceDateReasonDetails')
   
    # call UMAuthModifyEditQADiagnosisReasoncode modify common feature  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyEditQADiagnosisReasoncode')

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

     Ele(label.txt,'Meets Health Plan Policy').waitFor().click()
     Ele(label.partTxt,'American College of Cardiology').waitFor().click()
     Ele(label.partTxt,'Society of Vascular Surgery').waitFor().click()
               }

        if(UserName == VAR.FLRUMUser)
    { 


     Ele(label.txt,'Meets New Century Health Clinical Policy').waitFor().click()
     Ele(label.partTxt,'Support for Guideline-Directed Medical Therapy').waitFor().click()
               }
           
    }

    """
    * call verifyuserRole

    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(3000)
    * switchPage(appUrl +'Determination/Request/Detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Service Request Finalized"
    * print "Cardiology Auth Sucessfully Approved "+ refNumber

    * if(!Ele(a.partTxt,'Clinical Questions and Answers:',"isExists")) karate.fail("Clinical Questions and Answers: label not displayed")
    * if(!Ele(span.partTxt,'Updated',"isExists")) karate.fail("updated label not displayed")
    * if(!Ele(a.txt,'Modification History:',"isExists")) karate.fail("Modification History: label not displayed")
    * print "UM Cardiology Pending Review Auth Sucessfully Modified by CRUser "+ refNumber

    Examples:
    |UserName                 |PassWord                   |UserType                   |
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
