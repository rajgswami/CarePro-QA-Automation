@CareProPlusAPIValidation @CareProPlusUsers_Access @CareProPlus
Feature: Users/Access API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
    
    # Call the roles file
    * call read 'classpath:CarePro/CareProPlus/testData/UserAccessRoles.json'

    
@ReadOnlyAPI @APIKeyValidation
Scenario: Users/Access is secured with API key
    
    * path 'users/access'
    * def req = {"roleId": #(Practice_Claim_Viewer),"userPracticeAffiliationId": "1451CD05-D718-4CCF-BC69-4BB7D879DF7F","effectiveTo": "2024-12-31","effectiveFrom": "2024-01-01"}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method put
    * status 401




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Access requires key/value pair
    
    * path 'users/access'
    * def req = {"userPracticeAffiliationId": "1451CD05-D718-4CCF-BC69-4BB7D879DF7F","effectiveTo": "2024-12-31","effectiveFrom": "2024-01-01"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method put
    * status 400
    * match karate.toString(response.errors) contains 'The updateUserAccessRequest field is required'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Access requires roleId value
    
    * path 'users/access'
    * def req = {"roleId": "","userPracticeAffiliationId": "1451CD05-D718-4CCF-BC69-4BB7D879DF7F","effectiveTo": "2024-12-31","effectiveFrom": "2024-01-01"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method put
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.roleId'
    
    


@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Access requires userPracticeAffiliationId value
    
    * path 'users/access'
    * def req = {"roleId": #(Practice_Claim_Viewer),"userPracticeAffiliationId": "","effectiveTo": "2024-12-31","effectiveFrom": "2024-01-01"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method put
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.userPracticeAffiliationId'    




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Access requires effectiveTo value
    
    * path 'users/access'
    * def req = {"roleId": #(Practice_Claim_Viewer),"userPracticeAffiliationId": "1451CD05-D718-4CCF-BC69-4BB7D879DF7F","effectiveTo": "","effectiveFrom": "2024-01-01"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method put
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.DateTime. Path: $.effectiveTo'    




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Access requires effectiveFrom value
    
    * path 'users/access'
    * def req = {"roleId": #(Practice_Claim_Viewer),"userPracticeAffiliationId": "1451CD05-D718-4CCF-BC69-4BB7D879DF7F","effectiveTo": "2024-12-31","effectiveFrom": ""}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method put
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.DateTime. Path: $.effectiveFrom'    




@TransactionalAPI @APIKeyValidation
Scenario: Users/Access is working as expected
    
    * call read('classpath:CarePro/Common/utility.feature')

    # Send the request
    * path 'users/access'
    * def req = {"roleId": #(Practice_Claim_Viewer),"userPracticeAffiliationId": "1451CD05-D718-4CCF-BC69-4BB7D879DF7F","effectiveTo": "2024-12-31","effectiveFrom": "2024-01-01"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method put
    * status 200
    
    # Confirm data is updated in the appropriate table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
    * def getDateQry = "SELECT CONVERT(VARCHAR,GETDATE(),110)"
    * def accessUpdateQry = "SELECT uar.RoleName, upa.UserPracticeAffiliationId, CONVERT(VARCHAR, upa.EffectiveFrom, 110) EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 110) EffectiveTo, CONVERT(VARCHAR, upa.ModifiedOn, 110) ModifiedOn FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId WHERE upa.UserPracticeAffiliationId='1451CD05-D718-4CCF-BC69-4BB7D879DF7F'"
    * def curDate = db.readValue(getDateQry)
    * def accessUpdateResult = db.readRow(accessUpdateQry)
    * if(accessUpdateResult.EffectiveFrom =! '01-01-2024') karate.fail("Effective From Date is not updated")
    * if(accessUpdateResult.EffectiveTo =! '12-31-2024') karate.fail("Effective To Date is not updated")
    * if(accessUpdateResult.RoleName =! 'Practice Claim Viewer') karate.fail("Role is not updated")
    * if(accessUpdateResult.ModifiedOn =! curDate) karate.fail("Modified On is not updated")