@CareProPlusAPIValidation @CareProPlusUsers_Guests @CareProPlus
Feature: Users/Guests API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    
@ReadOnlyAPI @APIKeyValidation
Scenario: Users/Guests is secured with API key
    
    * path 'users/guests'
    * configure headers = {'X-API-Key': 'abc123XYZ'}
    * header accept = '*/*'
    * method get 
    * status 401




@ReadOnlyAPI
Scenario: Users/Guests works as expected and returns expected key/value pairs

    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response contains {"contactId": "##string","userName": "##string","userFirstName": "##string","userLastName": "##string","userPhone": "##string","userPhoneExt": "##string","userEmail": "##string","userFax": "##string","managerFirstName": "##string","managerLastName": "##string","managerPhone": "##string","managerPhoneExt": "##string","managerEmail": "##string","managerFax": "##string","specialty": ##string,"tin": "##string","practice": "##string","states": ##string,"dateSubmitted": "##string","userPracticeAffiliationId": "##string"}




@ReadOnlyAPI
Scenario: Users/Guests endpoint returns the same amount of guest users that exists in UserPracticeAffiliation table determined by query guestUsersSqlQuery.txt

    * call read('classpath:CarePro/Common/utility.feature')

    # Execute the query and get the total number of returned records
    * def guestsSqlQuery = read("classpath:CarePro/CareProPlus/testData/guestUsersSqlQuery.txt")
    * def guestsQueryResults = db.readRows(guestsSqlQuery)
    * def guestQueryResultCount = guestsQueryResults.length 
    
    # Exeute the API and get the total number of returned records
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * def guestApiResponse = response
    * def guestApiResultCount = guestApiResponse.length
    
    # Compare the total number of records from the query to the total number of records from the API
    * match guestApiResultCount == guestQueryResultCount


    

@ReadOnlyAPI
Scenario: Users/Guests endpoint does not return records with effectiveto date in the UserPracticeAffilation table less than today

    * call read('classpath:CarePro/Common/utility.feature')

    # Execute the query to find a termed Guest user
    * def getTermedGuestEmail = "SELECT TOP 1 c.EMailAddress1 FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId WHERE uar.RoleName='Guest'AND upa.EffectiveTo < GETDATE() AND c.EMailAddress1 <> 'ysawant@evolent.com'"
    * def termedGuestEmail = db.readValue(getTermedGuestEmail)
    
    # Confirm the termed Guest user does not appear in the get Guests endpoint
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains termedGuestEmail



@TransactionalAPI
Scenario: Users/Guests endpoint returns all active affiliation States for a guest user and returns all active affiliation Parent Practice Names for a guest user 

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds_GuestStateValidation.json')
    * set payload.user.email = email
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)
    
    # Set the expected responses from User/Guest
    * def expectedResponseTin1 = {"contactId": "#ignore","userName": "#ignore","userFirstName": "#ignore","userLastName": "#ignore","userPhone": "#ignore","userPhoneExt": #ignore,"userEmail": "#ignore","userFax": "#ignore","managerFirstName": "#ignore","managerLastName": "#ignore","managerPhone": "#ignore","managerPhoneExt": "#ignore","managerEmail": "#ignore","managerFax": "#ignore","specialty": "#ignore","tin": "05-1020244","practice": "SE Parent Four","states": "IL","dateSubmitted": "#ignore","userPracticeAffiliationId": "#ignore"}
    * def expectedResponseTin2 = {"contactId": "#ignore","userName": "#ignore","userFirstName": "#ignore","userLastName": "#ignore","userPhone": "#ignore","userPhoneExt": "#ignore","userEmail": "#ignore","userFax": "#ignore","managerFirstName": "#ignore","managerLastName": "#ignore","managerPhone": "#ignore","managerPhoneExt": "#ignore","managerEmail": "#ignore","managerFax": "#ignore","specialty": "#ignore","tin": "05-1020246","practice": "SE Parent Six","states": "CA, TX, IN","dateSubmitted": "#ignore","userPracticeAffiliationId": "#ignore"}

    # Confirm the user appears in the get Guests endpoint with the expected Practice Names and States
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*] contains any expectedResponseTin1
    * match response[*] contains any expectedResponseTin2

        