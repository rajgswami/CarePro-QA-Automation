@CarePro
Feature: Validate CarePro Login 

Background: Set Background and Supply Data to the created scenario
   
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@CareProLoginLogout @NoTouch @ProdSmoke @ptesmoke @Login @UMPortal @ProviderPortal
Scenario Outline: Validate UM & Provider Portal login for IC/FLR/CLR/Pharmacy/OfficeManager/Provider/PCPProvider UserTypes - <userType>
 
    # Verify validation message displayed when password is blank
    * Ele(input.value,'Log On').waitFor().click()
    * if(!Ele(span.txt,'The User name field is required.',"isExists")) karate.fail("Error message not displayed")
    * if(!Ele(span.txt,'The Password field is required.',"isExists")) karate.fail("Error message not displayed")

    # Verify validation message displayed when username is blank
    * Ele(input.id,'Password').waitFor().input(<password>)
    * Ele(input.value,'Log On').waitFor().click()
    * if(!Ele(span.txt,'The User name field is required.',"isExists")) karate.fail("Error message not displayed")

    # Verify validation message displayed when password is incorrect
    * Ele(input.id,'UserName').waitFor().input(<userName>)
    * Ele(input.id,'Password').waitFor().clear()
    * Ele(input.id,'Password').waitFor().input("abcd67gy")
    * Ele(input.value,'Log On').waitFor().click()
    * if(!Ele(li.txt,'The user name or password provided is incorrect.')) karate.fail("Error message not displayed")

    # Verify validation message displayed when username is incorrect
    * Ele(input.id,'UserName').waitFor().clear().input("testuser")
    * Ele(input.id,'Password').waitFor().clear().input(<password>)
    * Ele(input.value,'Log On').waitFor().click()
    * if(!Ele(li.txt,'The user name or password provided is incorrect.')) karate.fail("Error message not displayed")
   
    # Verify validation message displayed when username and password is incorrect
    * Ele(input.id,'UserName').waitFor().clear().input("testuser")
    * Ele(input.id,'Password').waitFor().clear().input("abc263")
    * Ele(input.value,'Log On').waitFor().click()
    * if(!Ele(li.txt,'The user name or password provided is incorrect.')) karate.fail("Error message not displayed")

    # Verify user logged in successfully after entering valid username and password
    * Ele(input.id,'UserName').waitFor().clear().input(<userName>)
    * Ele(input.id,'Password').waitFor().clear().input(<password>)
    * Ele(input.value,'Log On').waitFor().click()

    # Call the SQL script to retreive the display name
    * replace get_common_login_user_data.LOGINNAME = <userName>
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    
    # Verify the tabs exist as per different userrole
    * def verifyuserRole =
    """
    function(){
        if(<userType> == "Intake Coordinator user")
    {     
            let ActualLoggedInUserName = text(loggedInUserName)
            if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin user is not matched.Expected:-"+userDisplayName.intakeUMUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
            optional("{td}Intake Coordinator").click()
            if(!Ele(a.txt,'Home',"isExists")) karate.fail("Login failed")
            if(!Ele(label.txt,'My View',"isExists")) karate.fail("Intake link not displayed")
            if(!Ele(label.txt,'ALL',"isExists")) karate.fail("All link not displayed")
            if(!Ele(label.txt,'Intake',"isExists")) karate.fail("Intake link not displayed")
            if(!Ele(label.txt,'Notification',"isExists")) karate.fail("Notification link not displayed")
            print("UM Intake Co Ordinator User Login Validation Completed")

    }
        if(<userType> == "First Level Reviewer user")
    {
            let ActualLoggedInUserName = text(loggedInUserName)
            if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin user is not matched.Expected:-"+userDisplayName.FLRUMUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
            optional("{td}First Level Reviewer").click()
            if(!Ele(a.txt,'Home',"isExists")) karate.fail("Login failed")
            if(Ele(label.txt,'Intake',"isExists")) karate.fail("Intake link not displayed")
            if(Ele(label.txt,'Drafts',"isExists")) karate.fail("Intake link not displayed")
            print("UM First Level Reviewer User Login Validaiton Completed")
    }
        if(<userType> == "Clinical Reviewer user")
    {
            let ActualLoggedInUserName = text(loggedInUserName)
            if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin user is not matched.Expected:-"+userDisplayName.CRUMUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
            optional("{td}Clinical Reviewer").click()    
            if(!Ele(a.txt,'Home',"isExists")) karate.fail("Login failed")
            if(!Ele(label.txt,'My View',"isExists")) karate.fail("My view link not displayed")
            if(!Ele(label.txt,'ALL',"isExists")) karate.fail("All link not displayed")
            if(Ele(label.txt,'Intake',"isExists")) karate.fail("Intake link displayed")
            if(Ele(label.txt,'Notification',"isExists")) karate.fail("Notification link not displayed")
            print("UM Clinical Reviewer User Login Validation Completed")
    }
        if(<userType> == "Pharmacy Reviewer user")
    {
            let ActualLoggedInUserName = text(loggedInUserName)
            if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin user is not matched.Expected:-"+userDisplayName.PharmacyUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
            optional("{td}Pharmacy").click()
            if(!Ele(a.txt,'Home',"isExists")) karate.fail("Login failed")
            if(!Ele(label.txt,'My View',"isExists")) karate.fail("My view link not displayed")
            if(!Ele(label.txt,'ALL',"isExists")) karate.fail("All link not displayed")
            if(Ele(label.txt,'Intake',"isExists")) karate.fail("Intake link displayed")
            if(Ele(label.txt,'Notification',"isExists")) karate.fail("Notification link not displayed")
            print("UM Pharmacy User Login Validation Completed")
    }
        if(<userType> == "Office Manager user")
    {
            let ActualLoggedInUserName = text(loggedInUserName)
            if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin User Is Not Matched.Expected:-"+userDisplayName.PharmacyUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
            optional("{td}Provider Portal").click()
            if(!Ele(span.txt,'Provider Portal',"isExists")) karate.fail("Provider Portal Label Not Displayed")
            if(!Ele(a.txt,'Auth Status Tracker',"isExists")) karate.fail("Auth Status Tracker Tab Not Displayed")
            if(!Ele(a.txt,'Home',"isExists")) karate.fail("Home Tab Not Displayed")
            if(!Ele(a.txt,'Useful Tools',"isExists")) karate.fail("Useful Tools Tab Not Displayed")
            if(!Ele(a.txt,'New Request',"isExists")) karate.fail("New Request Tab Not Displayed")
            if(!Ele(a.txt,'Dashboard',"isExists")) karate.fail("Dashboard Tab Not Displayed")
            if(!Ele(a.txt,'Outcomes Reporting Pilot',"isExists")) karate.fail("Outcomes Reporting Pilot Tab Not Displayed")
            if(!Ele(h2.txt,'Advanced Search',"isExists")) karate.fail("Advanced Search Label Not Displayed")
            print("PP Office Manager User Login Validation Completed")
    }
        if(<userType> == "Provider user")
    {
           let ActualLoggedInUserName = text(loggedInUserName)
           if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin User Is Not Matched.Expected:-"+userDisplayName.PharmacyUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
           optional("{td}Provider Portal").click()
           if(!Ele(span.txt,'Provider Portal',"isExists")) karate.fail("Provider Portal Label Not Displayed")
           if(!Ele(a.txt,'Auth Status Tracker',"isExists")) karate.fail("Auth Status Tracker Tab Not Displayed")
           if(!Ele(a.txt,'Home',"isExists")) karate.fail("Home Tab Not Displayed")
           if(!Ele(a.txt,'Useful Tools',"isExists")) karate.fail("Useful Tools Tab Not Displayed")
           if(!Ele(a.txt,'New Request',"isExists")) karate.fail("New Request Tab Not Displayed")
           if(!Ele(a.txt,'Dashboard',"isExists")) karate.fail("Dashboard Tab Not Displayed")
           if(!Ele(a.txt,'Outcomes Reporting Pilot',"isExists")) karate.fail("Outcomes Reporting Pilot Tab Not Displayed")
           if(!Ele(h2.txt,'Advanced Search',"isExists")) karate.fail("Advanced Search Label Not Displayed")
           print("PP Provider User Login Validation Completed")
    }
        if(<userType> == "PCP Provider user")
    {
            let ActualLoggedInUserName = text(loggedInUserName)
            if(!ActualLoggedInUserName == getloginuserdata.LoggedInUserLableName) karate.fail("Loggedin User Is Not Matched.Expected:-"+userDisplayName.PharmacyUserDisplayName+"but Actual:-"+ActualLoggedInUserName)
            optional("{td}Provider Portal").click()
            if(!Ele(span.txt,'Provider Portal',"isExists")) karate.fail("Provider Portal Label Not Displayed")
            if(!Ele(a.txt,'Auth Status Tracker',"isExists")) karate.fail("Auth Status Tracker Tab Not Displayed")
            if(!Ele(a.txt,'Home',"isExists")) karate.fail("Home Tab Not Displayed")
            if(!Ele(a.txt,'Useful Tools',"isExists")) karate.fail("Useful Tools Tab Not Displayed")
            if(!Ele(a.txt,'New Request',"isExists")) karate.fail("New Request Tab Not Displayed")
            if(!Ele(a.txt,'Dashboard',"isExists")) karate.fail("Dashboard Tab Not Displayed")
            if(!Ele(a.txt,'Outcomes Reporting Pilot',"isExists")) karate.fail("Outcomes Reporting Pilot Tab Not Displayed")
            if(!Ele(h2.txt,'Advanced Search',"isExists")) karate.fail("Advanced Search Label Not Displayed")
            print("PP PCP Provider User Login Validation Completed")
    }
    }
    """

    # This function calls the above defined function.
    * call verifyuserRole
   
    # Logout and check it redirects to login page
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * Ele(li.txt,'Log Off').waitFor().click().delay(5000)
    * if(!Ele(label.txt,'User name',"isExists")) karate.fail("User is not loggedout")

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |userName                 |password                   |userType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
    |VAR.PharmacyUser         |VAR.PharmacyPassword       |"Pharmacy Reviewer user"   |
    |VAR.OfficeManagerUserName|VAR.OfficeManagerPassword  |"Office Manager user"      |  
    |VAR.ProviderUserName     |VAR.ProviderPassword       |"Provider user"            |
    |VAR.PCPProviderUserName  |VAR.PCPProviderPassword    |"PCP Provider user"        |




@UMAuthcleanupvialoginuserfromDB  @UMPortal @ptesmoke
Scenario Outline: UM auth clean up via created user and - <LoginUsername>

    # This scaenrios is meant only for qa & pte data clean up never use it for prod
    # please double check that ur launch.json pointing to qa env before doing anyting in this scenario

    # # Supply input to the sql script
    * replace get_common_search_auth_via_createduser.LOGINNAME = <LoginUsername>
    * replace get_common_search_auth_via_createduser.CLEANFORNDAYS = "60"

    # based on environment select the rownumber and columna auth number and pass it to end point to void
    * def searchandcleanauth = 

        """
            function() {
            if(env =='qa' || env =='pte' )
            { 
            var getauthcleanupdata = db.readRows(get_common_search_auth_via_createduser)
            print('UMAuthCountToBeCleanedUp:', getauthcleanupdata.length)
            getauthcleanupdata.forEach(row => karate.log('UMAuthsToBeCleanedUp: ', row.AuthName)) 
            getauthcleanupdata.forEach(row => karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : row.AuthName}))
            }
            else if (env == 'prod' )
            {
         
            }
            }
        """

    * call searchandcleanauth
    * driver.close()

    
    # Input for parameterized execution
    Examples:
    |LoginUsername|
    |'svc_auto_ic2'|
    |'svc_auto_cr2'|
    |'svc_autopte_ic1'|


    

@PPAuthcleanupvialoginuserfromDB  @ProviderPortal @ptesmoke
Scenario Outline: PP auth clean up via created user and - <LoginUsername>

    # This scaenrios is meant only for qa & pte data clean up never use it for prod
    # please double check that ur launch.json pointing to qa env before doing anyting in this scenario

    #  Supply data input to the sql script
    * replace get_common_search_auth_via_createduser.LOGINNAME = <LoginUsername>
    * replace get_common_search_auth_via_createduser.CLEANFORNDAYS = "60"

    # based on environment select the rownumber and columna auth number and pass it to end point to void
    * def searchandcleanauth = 

        """
            function() {
            if(env =='qa' || env =='pte' )
            { 
            var getauthcleanupdata = db.readRows(get_common_search_auth_via_createduser)
            print('PPAuthCountToBeCleanedUp:', getauthcleanupdata.length)
            getauthcleanupdata.forEach(row => karate.log('PPAuthsToBeCleanedUp: ', row.AuthName)) 
            getauthcleanupdata.forEach(row => karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : row.AuthName}))
            }
            else if (env == 'prod' )
            {
         
            }
            }
        """

    * call searchandcleanauth
    * driver.close()
    
    # Input for parameterized execution
    Examples:
    |LoginUsername|
    |'svc_auto_Ofcmgr2'|
    |'svc_autopte_Ofcmgr1'|



    
@ppreferralcleanup  @ProviderPortal @ptesmoke
Scenario: PP referral clean up via created user and - <LoginUsername>

    # This scaenrios is meant only for qa & pte data clean up never use it for prod
    # please double check that ur launch.json pointing to qa env before doing anyting in this scenario

    # based on environment select the rownumber and columna auth number and pass it to end point to void
    * def searchandcleanauth = 

        """
            function() {
            if(env =='qa' || env =='pte' )
            { 
            var getauthcleanupdata = db.readRows(get_common_pp_referral_cleanup)
            print('PPReferralCountToBeCleanedUp:', getauthcleanupdata.length)
            getauthcleanupdata.forEach(row => karate.log('PPAuthsToBeCleanedUp: ', row.AuthName)) 
            getauthcleanupdata.forEach(row => karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : row.AuthName}))
            }
            else if (env == 'prod' )
            {
         
            }
            }
        """

    * call searchandcleanauth
    * driver.close()





    
@umreferralcleanup  @UMPortal @ptesmoke
Scenario: um referral clean up via created user and - <LoginUsername>

    # This scaenrios is meant only for qa & pte data clean up never use it for prod
    # please double check that ur launch.json pointing to qa env before doing anyting in this scenario

    # based on environment select the rownumber and columna auth number and pass it to end point to void
    * def searchandcleanauth = 

        """
            function() {
            if(env =='qa' || env =='pte' )
            { 
            var getauthcleanupdata = db.readRows(get_common_um_referral_cleanup)
            print('PPReferralCountToBeCleanedUp:', getauthcleanupdata.length)
            getauthcleanupdata.forEach(row => karate.log('PPAuthsToBeCleanedUp: ', row.AuthName)) 
            getauthcleanupdata.forEach(row => karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : row.AuthName}))
            }
            else if (env == 'prod' )
            {
         
            }
            }
        """

    * call searchandcleanauth
    * driver.close()

 

 






    
 


 



 



    
 


 

