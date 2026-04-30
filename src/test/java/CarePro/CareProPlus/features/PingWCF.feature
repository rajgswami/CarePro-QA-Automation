@CareProPlusAPIValidation @CareProPlusPingWCF @CareProPlus
Feature: PingWCF API validations

@ReadOnlyAPI @ProductionSmokeTest
Scenario: PingWCF is working as expected

    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'pingwcf'
    * method get 
    * status 200
    * match response == 'pong'