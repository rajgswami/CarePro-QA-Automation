@CareProPlusAPIValidation @CareProPlusGenerateEmailTemplate @CareProPlus
Feature: Test/GenerateEmailTemplate API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    
@ReadOnlyAPI @ProductionSmokeTest
Scenario: Test/GenerateEmailtemplate/WelcomeEmailTemplate is working as expected
    
    * path 'test/generateemailtemplate/WelcomeEmailTemplate'
    * def req = {"FirstName": "Automation", "CareProProviderPortalUrl": "https://karatelabs.github.io/karate/", "Username": "KarateAutomation"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post 
    * status 200
    * match karate.toString(response) contains "Automation" 
    * match karate.toString(response) contains "https://karatelabs.github.io/karate/" 
    * match karate.toString(response) contains "KarateAutomation" 
    * match karate.toString(response) contains "Welcome/Login Email" 



    
#@ReadOnlyAPI
#Scenario: Test/GenerateEmailTemplate/ExistingUserAdditionalTinEmailTemplate is working as expected
    
    # This functionality has been removed

    #* path 'test/generateemailtemplate/ExistingUserAdditionalTinEmailTemplate'
    #* def req = {"FirstName": "Automation", "CareProProviderPortalUrl": "https://karatelabs.github.io/karate/", "Username": "KarateAutomation"}
    #* request req
    #* headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    #* method post 
    #* status 200
    #* match karate.toString(response) contains "You were granted additional access for the following TIN(s)" 