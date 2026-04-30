@CareProPlusAPIValidation @CareProPlusUsers_Tin @CareProPlus
Feature: Users/Tin API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    # Call the roles file
    * call read 'classpath:CarePro/CareProPlus/testData/UserAccessRoles.json'    

    
@ReadOnlyAPI @APIKeyValidation
Scenario: Users/Tin is secured with API key
    
    * path 'users/tin'
    * def req = {"tins": ["05-1020241"],"roleId": "#(Practice_User)","userId": "8DB6C40B-74CC-483A-B60A-5EAE9B0B456A"}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method post
    * status 401




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Tin requires key/value pair
    
    * path 'users/tin'
    * def req = {"roleId": "#(Practice_User)","userId": "8DB6C40B-74CC-483A-B60A-5EAE9B0B456A"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The Tins field is required'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Tin requires RoleId value
    
    * path 'users/tin'
    * def req = {"tins": ["05-1020241"],"roleId": "","userId": "8DB6C40B-74CC-483A-B60A-5EAE9B0B456A"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.roleId'    




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Tin requires userId value
    
    * path 'users/Tin'
    * def req = {"tins": ["05-1020241"],"roleId": "#(Practice_User)","userId": ""}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.userId'    




@TransactionalAPI @APIKeyValidation
Scenario: Users/Tin is working as expected
    
    * call read('classpath:CarePro/Common/utility.feature')

    # Send the request
    * path 'users/Tin'
    * def req = {"tins": ["05-1020246"],"roleId": "#(Practice_User)","userId": "8DB6C40B-74CC-483A-B60A-5EAE9B0B456A"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    
    # Confirm data is updated in the appropriate table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
    * def getDateQry = "SELECT CONVERT(VARCHAR,GETDATE(),110)"
    * def accessUpdateQry = "SELECT TOP 1 uar.RoleName, upa.UserPracticeAffiliationId, ab.carepro_TaxID TaxId, CONVERT(VARCHAR, upa.EffectiveFrom, 110) EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 110) EffectiveTo, CONVERT(VARCHAR, upa.ModifiedOn, 110) ModifiedOn FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE upa.UserContactId='8DB6C40B-74CC-483A-B60A-5EAE9B0B456A' ORDER BY ModifiedOn DESC"
    * def curDate = db.readValue(getDateQry)
    * def accessUpdateResult = db.readRow(accessUpdateQry)
    * if(accessUpdateResult.EffectiveFrom =! '06-01-2000') karate.fail("Effective From Date is not updated")
    * if(accessUpdateResult.EffectiveTo =! '12-31-2100') karate.fail("Effective To Date is not updated")
    * if(accessUpdateResult.RoleName =! 'Practice User') karate.fail("Role is not updated")
    * if(accessUpdateResult.TaxId =! '05-1020246') karate.fail("Tin is not updated")
    * if(accessUpdateResult.ModifiedOn =! curDate) karate.fail("Modified On is not updated")    