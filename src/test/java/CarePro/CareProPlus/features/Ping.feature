@CareProPlusAPIValidation @CareProPlusPing @CareProPlus
Feature: Ping API validations

@ReadOnlyAPI @ProductionSmokeTest
Scenario: Ping is working as expected

    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'ping'
    * method get 
    * status 200
    * match response == 'pong'