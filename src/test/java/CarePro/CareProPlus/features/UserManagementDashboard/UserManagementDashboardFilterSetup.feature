@ignore
Feature: Create a user the User Management Dashboard scenario outline 


@ignore
Scenario: Create a user the User Management Dashboard scenario outline 
    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = ''
    * def userFax = '3129876543'
    * def mgrPhExt = ''
    * def mgrFax = ''
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020246'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"