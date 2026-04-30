@parallel=false @Login
Feature: Login to CarePro application

@ignore @Login
Scenario: Login to CarePro application
    Given maximize()
    And waitUntil("document.readyState == 'complete'")
    And retry(20,5000).waitFor("input[id = 'UserName']").input(UserName)
    And waitFor("input[id = 'Password']").input(password)
    And click("input[value='Log On']").delay(5000)
    # Relogin on login failure
    * def reLoginOnError = 
    """
        function(){
            if(exists("div[class = 'validation-summary-errors']")){
                input("input[id = 'Password']",password)
                click("input[value='Log On']").delay(5000)
            }
        }
    """
    * call reLoginOnError
    # MFA code verification
    * def handleMfaIfPresent =
    """
        function(){
            if(exists("input[id = 'mfaCodeInput']")){
                karate.log('MFA page detected, handling MFA verification');
                get_common_login_user_data = get_common_login_user_data.replace('<LOGINNAME>', UserName);
                let userDetails = db.readRow(get_common_login_user_data);
                var mfaCode = userDetails.MFACode;
                input("input[id = 'mfaCodeInput']", mfaCode)
                
                // Check 'Remember this device'
                var checkbox = "input[type='checkbox']";
                if (!attribute(checkbox, 'checked')) {
                    click(checkbox);
                    karate.log('Remember this device selected');
                }
                // Click Continue
                click("input[value='Continue']");
                delay(4000);

            } else {
                karate.log('MFA page not displayed, continuing normal flow');
            }   
        }
        
    """    
    * call handleMfaIfPresent

    # this behaviour environment specific
    * optional("{td}Intake Coordinator").click()
    * optional("{td}First Level Reviewer").click()
    * optional("{td}Provider Portal").click()
