@CareProPlusAPIValidation @CareProPlusConfigurations_AppConfigs @CareProPlus
Feature: Configurations/AppConfigs API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl


    
@APIKeyValidation @ProductionSmokeTest
Scenario: Configurations/AppConfigs is secured with API key
    
    * path 'configurations/appconfigs'
    * configure headers = {'X-API-Key': 'abc123XYZ'}
    * header accept = '*/*'
    * method get 
    * status 401




@ReadOnlyAPI @ProductionSmokeTest
Scenario: Configurations/AppConfigs works as expected and returns expected key/value pairs

    * def apiKey = careProPlusApiKey
    * path 'configurations/appconfigs'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response contains {"AllowedUserNames": "#string","IsNewRequestAccessEnabled": "#string","NewRequestAccessCutOffDate": "#string","UseNewSelfRegistrationUI": "#string"}



    
@ReadOnlyAPI    
Scenario: Configurations/AppConfigs is returning all expected values

    * def expectedResponse = 
    """
        {
            ".appconfig.featureflag/UseCareProPlusAPI": "{\"id\":\"UseCareProPlusAPI\",\"description\":\"\",\"enabled\":true,\"conditions\":{}}",
            ".appconfig.featureflag/UseNewSelfRegistrationUI": "{\"id\":\"UseNewSelfRegistrationUI\",\"description\":\"\",\"enabled\":true,\"conditions\":{}}",
            "AllowedUserNames": "NExistingOne1,NExistingTwo,NExistingThree,NExistingFour,NExistingFive,NGuestOne,NGuestTwo,NGuestThree,NGuestFour,NGuestFive",
            "IsNewRequestAccessEnabled": "false",
            "NewRequestAccessCutOffDate": "2024-06-28 21:00:00.000",
            "UseNewSelfRegistrationUI": "true"
        }
    """
    * def apiKey = careProPlusApiKey
    * path 'configurations/appconfigs'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response contains expectedResponse