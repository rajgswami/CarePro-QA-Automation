@CareProPlusAPIValidation @CareProPlusPingBulkProvisioning @CareProPlus
Feature: PingBulkProvisioning API validations

@ReadOnlyAPI @ProductionSmokeTest
Scenario: PingBulkProvisioning is working as expected
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'pingbulkprovisioning'
    * method get 
    * status 200
    * match response == 'pong'
