@parallel=false @Login
Feature: Logout from CarePro application

@ignore @Logout
Scenario: Logout of CarePro application

    # Click on logged in user label and logout
    Given waitUntil("document.readyState == 'complete'")
    And waitFor("div[id='loggedInUser'] span").click().delay(2000)
    And waitFor("{li}Log Off").click().delay(5000)