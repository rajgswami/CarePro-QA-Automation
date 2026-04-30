@develop @UMSurgicalOncology
Feature: Radiation Oncology: Auth Recommended Adverse Determination workflow

        
@UMSurgicalOncologyRAD
Scenario: Surgical Oncology: CR fills Needs Attention and marks recommended Adverse Determination Status
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRADAuth',{authReqName : refNumber})})

    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReviewRAD') {isVoid: 0}
   
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
       
    # Proceed to action and fill needs attention details as CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'9d1cdc54-8113-e911-80e6-005056855f9a').waitFor().click().delay(20000)
    
    # Select PEER to PEER Needs Attention Reason
    * switchPage(appUrl +'Determination/Activity/NeedsAttention')
    * Ele(label.txt,'Requested dose does not meet dosing guidelines').waitFor().click()
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * print "Auth Needs Attention Added Successfully "+ refNumber

    # Click on Work On to move status to Clinical Review
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.id,'authdetailWorkOnButton').waitFor().click()
     
    # Perform RAD over the auth via action
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'rad').waitFor().click()
    * switchPage(appUrl +'Determination/Action/RAD')
    * Ele(a.txt,'Proceed').waitFor().click()

    # Add CLINICAL REVIEWER RATIONALE Comment and submit RAD
    * def additionalComment = randomAlphanumeric(60)
    * Ele(textarea.id,'clinicalReviewerRationale').scroll().waitFor().input(additionalComment)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().waitFor().input(additionalComment).delay(2000)
    * Ele(input.partValue + "[type='button']",'RAD').waitFor().click().delay(5000)
    * Ele(label.txt,'Does Not Meet Health Plan Policy').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Recommended Adverse Determination"
    * print "UM Surgical Oncology Auth Sucessfully Recommended Adverse Determined "+ refNumber