@UserManagementDashboard @CareProPlus
Feature: Validate a Guest user can be managed on the User Management Dashbaord

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    # Call the query file
    * call read 'classpath:CarePro/CareProPlus/testData/UserManagementDashboardQueries.json'


@UserManagementDashboard
Scenario: A single user can be Approved on the User Management Dashboard

    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
    
    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = '0123'
    * def userFax = '3129876543'
    * def mgrPhExt = '9876'
    * def mgrFax = '3123216549'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
        
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
        
    # Filter the results to show the created user
    * waitFor("th[data-title='EMAIL'] a[class='k-grid-filter']").click()
    * click("select[data-bind='value: filters[0].operator']").delay(2000)
    * click("{li}Is equal to").delay(2000)
    * Ele(input.databind,'value:filters[0].value').input(email)
    * mouse("button[class='k-button k-primary']").click()
    * delay(2000)    

    # Select the user record and click Approve
    * click("input[name='chkSelect']")
    * click("button[id='approveAllRecordsButton']")
    * click("{}Ok")

    # Create and execute the validation query
    * def sqlWhere = "('" + email + "')"
    * def userOutcome = db.readRow(get_managed_user_details+sqlWhere)
    * def expRole = "Practice User"
    * def actRole = userOutcome.RoleName
    * if(expRole != actRole) karate.fail("User Approval did not work")

    


@UserManagementDashboard
Scenario: Multiple Users can be Approved on the User Management Dashboard

    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
    
    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email1 = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = '0123'
    * def userFax = '3129876543'
    * def mgrPhExt = '9876'
    * def mgrFax = '3123216549'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email1
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber2 = Math.floor(Math.random() * 1000000)
    * def email2 = 'jsmith'+ranNumber2+'@noemail.com'
    * def payload2 = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload2.user.email = email2
    * set payload2.user.phoneExtension = userPhExt
    * set payload2.user.faxNumber = userFax
    * set payload2.manager.phoneExtension = mgrPhExt
    * set payload2.manager.faxNumber = mgrFax
    * set payload2.tins[0] = '05-1020244'
    * request payload2
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"    
        
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
        
    # Filter the results to show the created user
    * waitFor("th[data-title='EMAIL'] a[class='k-grid-filter']").click()
    * click("select[data-bind='value: filters[0].operator']").delay(2000)
    * click("{li}Is equal to").delay(2000)
    * Ele(input.databind,'value:filters[0].value').input(email1)
    * click("select[data-bind='value: logic']")
    * click("{li}Or")
    * click("select[data-bind='value: filters[1].operator']")
    * click("{li}Is equal to").delay(2000)
    * Ele(input.databind,'value: filters[1].value').input(email2 + Key.ENTER)
    * delay(4000)

    # Select the user record and click Approve
    * click("input[id='chkSelectAll']")
    * click("button[id='approveAllRecordsButton']")
    * click("{}Ok")

    # Create and execute the validation query
    * def sqlWhere1 = "('" + email1 + "')"
    * def userOutcome1 = db.readRow(get_managed_user_details+sqlWhere1)
    * def expRole = "Practice User"
    * def actRole1 = userOutcome1.RoleName
    * if(expRole != actRole1) karate.fail("User Approval did not work for #(email1)")

    * def sqlWhere2 = "('" + email2 + "')"
    * def userOutcome2 = db.readRow(get_managed_user_details+sqlWhere2)
    * def expRole = "Practice User"
    * def actRole2 = userOutcome2.RoleName
    * if(expRole != actRole2) karate.fail("User Approval did not work for #(email2)")

    


@UserManagementDashboard
Scenario: A single user can be Rejected on the User Management Dashboard

    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
    
    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = '0123'
    * def userFax = '3129876543'
    * def mgrPhExt = '9876'
    * def mgrFax = '3123216549'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
        
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
        
    # Filter the results to show the created user
    * waitFor("th[data-title='EMAIL'] a[class='k-grid-filter']").click()
    * click("select[data-bind='value: filters[0].operator']").delay(2000)
    * click("{li}Is equal to").delay(2000)
    * Ele(input.databind,'value:filters[0].value').input(email)
    * mouse("button[class='k-button k-primary']").click()
    * delay(2000)    

    # Select the user record and click Reject
    * click("input[name='chkSelect']")
    * click("button[id='rejectAllRecordsButton']")
    * click("{}Ok")

    # Create and execute the validation query
    * def sqlWhere = "('" + email + "')"
    * def getDate = "SELECT CONVERT(VARCHAR, DATEADD(DAY,-1,GETDATE()), 110)"
    * def userOutcome = db.readRow(get_managed_user_details+sqlWhere)
    * def expEffTo = db.readValue(getDate)
    * def actEffTo = userOutcome.EffectiveTo
    * if(expEffTo != actEffTo) karate.fail("User Reject did not work")

    


@UserManagementDashboard
Scenario: Multiple Users can be Rejected on the User Management Dashboard

    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
    
    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email1 = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = '0123'
    * def userFax = '3129876543'
    * def mgrPhExt = '9876'
    * def mgrFax = '3123216549'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email1
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber2 = Math.floor(Math.random() * 1000000)
    * def email2 = 'jsmith'+ranNumber2+'@noemail.com'
    * def payload2 = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload2.user.email = email2
    * set payload2.user.phoneExtension = userPhExt
    * set payload2.user.faxNumber = userFax
    * set payload2.manager.phoneExtension = mgrPhExt
    * set payload2.manager.faxNumber = mgrFax
    * set payload2.tins[0] = '05-1020244'
    * request payload2
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"    
        
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
        
    # Filter the results to show the created user
    * waitFor("th[data-title='EMAIL'] a[class='k-grid-filter']").click()
    * click("select[data-bind='value: filters[0].operator']").delay(2000)
    * click("{li}Is equal to").delay(2000)
    * Ele(input.databind,'value:filters[0].value').input(email1)
    * click("select[data-bind='value: logic']")
    * click("{li}Or")
    * click("select[data-bind='value: filters[1].operator']")
    * click("{li}Is equal to").delay(2000)
    * Ele(input.databind,'value: filters[1].value').input(email2 + Key.ENTER)
    * delay(4000)

    # Select the user record and click Reject
    * click("input[id='chkSelectAll']")
    * click("button[id='rejectAllRecordsButton']")
    * click("{}Ok")
    
    # Create and execute the validation query
    * def getDate = "SELECT CONVERT(VARCHAR, DATEADD(DAY,-1,GETDATE()), 110)"
    * def expEffTo = db.readValue(getDate)

    * def sqlWhere1 = "('" + email1 + "')"
    * def userOutcome1 = db.readRow(get_managed_user_details+sqlWhere1)
    * def actEffTo1 = userOutcome1.EffectiveTo
    * if(expEffTo != actEffTo1) karate.fail("User Rejection did not work for #(email1)")

    * def sqlWhere2 = "('" + email2 + "')"
    * def userOutcome2 = db.readRow(get_managed_user_details+sqlWhere2)
    * def actEffTo2 = userOutcome2.EffectiveTo
    * if(expEffTo != actEffTo2) karate.fail("User Rejection did not work for #(email2)")