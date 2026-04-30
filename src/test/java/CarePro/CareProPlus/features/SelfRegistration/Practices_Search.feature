@CareProPlusAPIValidation @CareProPlusPractices_Search @CareProPlus
Feature: Practices/Search API validations

@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Practices/Search is secured with API key
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "05-1020241"}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method post
    * status 401    




@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Practices/Search works as expected and returns expected key/value pairs
    
    * def apiKey = careProPlusApiKey
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "05-1020241"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response == [{"name": "#string","tin": "#string","id": "#string"}]   




@ReadOnlyAPI @APIKeyValidation 
Scenario: Practices/Search is returning all expected values when a dash is submitted in the TIN
    
    * def apiKey = careProPlusApiKey
    * def expectedResponse = 
    """
        [
            {
                "name": "SE Parent One",
                "tin": "05-1020241",
                "id": "00000000-0000-0000-0000-000000000000"
            }
        ]
    """
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "05-1020241"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response == expectedResponse




@ReadOnlyAPI @APIKeyValidation 
Scenario: Practices/Search is returning all expected values when a dash is not submitted in the TIN
    
    * def apiKey = careProPlusApiKey
    * def expectedResponse = 
    """
        [
            {
                "name": "SE Parent One",
                "tin": "05-1020241",
                "id": "00000000-0000-0000-0000-000000000000"
            }
        ]
    """
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "051020241"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response == expectedResponse    
    



@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Practices/Search returns no results when a TIN is not in CRM
    
    * def apiKey = careProPlusApiKey
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "999888770"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response == []




@ReadOnlyAPI @APIKeyValidation 
Scenario: Practices/Search returns no results when a TIN has no Affiliations in CRM
    
    * def apiKey = careProPlusApiKey
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "051020249"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response == []    




@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Practices/Search returns no results when a TIN has no Affiliations in CRM
    
    * def apiKey = careProPlusApiKey
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "760545192"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response == []
    
    


@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Practices/Search is returning all expected values when multiple parents share a TIN
    
    * def apiKey = careProPlusApiKey
    * def expectedResponse = 
    """
        [
            {
                "name": "VHS of Illinois dba MacNeal Hospital",
                "tin": "62-1796152",
                "id": "00000000-0000-0000-0000-000000000000"
            },
            {
                "name": "MacNeal Hospital",
                "tin": "62-1796152",
                "id": "00000000-0000-0000-0000-000000000000"
            }
        ]
    """
    * configure ssl = true
    * url careProPlusBaseUrl
    * path 'practices/search'
    * def req = {"tin": "62-1796152"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200   
    * match response contains expectedResponse    