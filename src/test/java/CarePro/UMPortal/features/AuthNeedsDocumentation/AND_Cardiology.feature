@Cardiology @UMNeedsDocumentation 
Feature: Cardiology: Auth Needs documentation workflow

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMCardiologyAND  @UMPortal
Scenario: Cardiology: CR fills Needs Documentation 
     
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    
    # Create New Cardiology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')
    
    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
        
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
            
    # Proceed to action and fill needs documentation details as CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'00000000-0000-0000-0000-000000000000').waitFor().click().delay(5000)

    # Select PEER to PEER call documentation Reason and submit
    * switchPage(appUrl +'Determination/Activity/Documentation')
    * Ele(input.id,'CTRChk').click()
    * Ele(select.class,'nchSelect').select("{}"+'Peer to Peer Call Returned by Clinician')
    * Ele(textarea.id,'documentNote').waitFor().input('Testing notes')
    * Ele(button.id,'btnSubmit').click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()

    # Validate updated entities under Activities section on Auth Detail page
    * switchPage(appUrl +'determination/request/detail')
    * replace get_common_login_user_data.LOGINNAME = VAR.CRUMUser 
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    * def allActivities = Ele(tr.class + " td", 'activityRow',"locateAll")
    * match allActivities[0].getText().trim() == "Documentation - Peer to Peer"
    * match allActivities[1].getText().trim() == "Peer to Peer Call Returned by Clinician"
    * match allActivities[2].getText().trim() == "Testing notes"
    * match allActivities[3].getText().trim() == getloginuserdata.LoggedInUserLableName
    * print "UM Cardiology Needs Documentation Added and Validated Successfully for "+ refNumber    


    @UMCardiologyANDLetter @UMPortal
    Scenario Outline: Cardiology: User logged in as <userType> and saving Letter Documentation 

    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Cardiology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@UMCardiologyApprovedReUse' ) {isVoid: 0, Dataset: #(UMSQLData.get_um_cardiology_simplyhealthcare_approved_auth_creation)}
    * delay(50000)

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with as IC/FLR/CR user
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<userName>), password: #(<password>)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Proceed to activity perform Activity Documentation Letter
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthActivity_Steps.feature@UMAuthActivityDocumentationLetter') {AuthNumber : #(refNumber)}

    # Validate updated entities under Activities section on Auth Detail page
    * switchPage(appUrl +'determination/request/detail')
    * replace get_common_login_user_data.LOGINNAME = VAR.CRUMUser 
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    * def allActivities = Ele(tr.class + " td", 'activityRow',"locateAll")
    * match allActivities[0].getText().trim() == "Documentation - Letter"
    * match allActivities[1].getText().trim() == "Provider Notification"
    * match allActivities[2].getText().trim() == "Saving Letter sent note from Documentation Letter option"
    * print "Documentation successfully saved and validated for Cardiology from Activity > Documentation > Letter option for " + refNumber

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |userName                 |password                   |userType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
