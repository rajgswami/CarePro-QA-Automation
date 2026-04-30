@CareProPlusAPIValidation @CareProPlusUsers_Provisioning @CareProPlus
Feature: Users/Provisioning API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
    
    
@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Users/Provisioning is secured with API key
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method post
    * status 401




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning is missing key/value pair
    
    * path 'users/provisioning'
    * def req = {"user": {"lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'missing required properties, including the following: firstName'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning User.FirstName is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": null,"lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The FirstName field is required'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning User.LastName is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": null,"email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The LastName field is required'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning User.email is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": null,"phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The Email field is required'    




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning User.phoneNumber is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": null,"phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The PhoneNumber field is required'      




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning Manager.firstname is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": null,"lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The FirstName field is required'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning Manager.lastname is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": null,"email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The LastName field is required'
    



@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning Manager.email is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": null,"phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The Email field is required'        




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning Manager.phonenumber is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": null,"phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The PhoneNumber field is required'
    



@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/Provisioning isSelfRegistered is required
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": null,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Boolean. Path: $.isSelfRegistered'      



    
@TransactionalAPI
Scenario: Users/Provisioning values not required: User.PhoneExtention, Manager.PhoneExtention
    
    * path 'users/provisioning'
    * def req = {"user": {"firstName": "JOHN","lastName": "SMITH","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": null,"faxNumber": "9876543210"},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": null,"faxNumber": "9876543210"},"tins": ["112233449"],"isSelfRegistered": false,"runDetails": {"runId": "3fa85f64-5717-4562-b3fc-2c963f66afa6","bulkFileName": "string","bulkRowNumber": 1}}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"




@TransactionalAPI
Scenario: Users/Provisioning creates a valid user with 1 TIN that can be seen in table UserPracticeAffiliation as a Practice User
    
    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Provisioning endpoint using a generated email address    
    * path 'users/provisioning'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = "John"
    * set payload.user.lastName = "Smith"
    * set payload.user.email = email
    * set payload.tins[0] = "112233449"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"
    
    # Allow the data time to be saved so it can be pulled by the query    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 11-2233449, and Email sent on the request
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAff = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAff.UserPracticeAffiliationId
    * match userPractAff.RoleName == 'Practice User'
    * match userPractAff.carepro_TaxID == '11-2233449'
    * match userPractAff.EMailAddress1 == email
    * match karate.toString(userPractAff.EffectiveTo) contains '2100/12/31'

    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgSQL = "SELECT email, IsApproved, IsLocked, CONVERT(VARCHAR, CreationDate, 111) 'CreationDate' FROM QA_VisualGuard_Security_2019.dbo.vg_Users WHERE Email ="
    * def vgWhere = "'"+email+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere)
    * match vgRow.email == email
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
            
    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provisioningRequestSQL = "SELECT TOP 1 CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+email+"' ORDER BY CreatedOn DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == false
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == "9876543210"  




@TransactionalAPI
Scenario: Users/Provisioning creates a valid user with 1 TIN that can be approved with users/approve and can be seen in table UserPracticeAffiliation as the assigned role
    
    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Provisioning endpoint using a generated email address    
    * path 'users/provisioning'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = "John"
    * set payload.user.lastName = "Smith"
    * set payload.user.email = email
    * set payload.tins[0] = "112233449"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"
    
    # Allow the data time to be saved so it can be found by users/accept
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 11-2233449, and Email sent on the registration
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreApp = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreApp.UserPracticeAffiliationId
    * match userPractAffPreApp.RoleName == 'Practice User'
    * match userPractAffPreApp.carepro_TaxID == '11-2233449'
    * match userPractAffPreApp.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp.EffectiveTo) contains '2100-12-31'

    # Approve the user as a Practice User
    * path 'users/approve'
    * def approvalRoleId = "4AEC1D02-6DDB-44DF-96D7-FE0AC7C37DF5"
    * def approvePracticeUserPayload = read('classpath:CarePro/CareProPlus/testData/approveSingleAffiliation.json')
    * set approvePracticeUserPayload.approvalRequests[0].roleId = approvalRoleId
    * set approvePracticeUserPayload.approvalRequests[0].userPracticeAffiliationId = userPractAffId
    * request approvePracticeUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be found by the query
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice Attestation Claim Viewer, Effective to Date = 2100-12-31, TIN = 11-2233449, and Email sent on the request
    * def userPractAffPostApproval = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * match userPractAffPostApproval.RoleName == 'Practice Attestation Claim Viewer'
    * match userPractAffPostApproval.carepro_TaxID == '11-2233449'
    * match userPractAffPostApproval.EMailAddress1 == email
    * match karate.toString(userPractAffPostApproval.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgSQL = "SELECT email, IsApproved, IsLocked, CONVERT(VARCHAR, CreationDate, 111) 'CreationDate' FROM QA_VisualGuard_Security_2019.dbo.vg_Users WHERE Email ="
    * def vgWhere = "'"+email+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere)
    * match vgRow.email == email
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
            
    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provisioningRequestSQL = "SELECT TOP 1 CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+email+"' ORDER BY CreatedOn DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == false
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == "9876543210"     




@TransactionalAPI
Scenario: Users/Provisioning creates a valid user with 1 TIN that can be rejected with users/reject and can be seen in table UserPracticeAffiliation with an effectiveto date = to date of rejection minus 1 day
    
    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Provisioning endpoint using a generated email address    
    * path 'users/provisioning'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = "John"
    * set payload.user.lastName = "Smith"
    * set payload.user.email = email
    * set payload.tins[0] = "112233449"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"
    
    # Allow the data time to be saved so it can be found by users/reject
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)  
    
    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 11-2233449, and Email sent on the registration
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreRej = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreRej.UserPracticeAffiliationId
    * match userPractAffPreRej.RoleName == 'Practice User'
    * match userPractAffPreRej.carepro_TaxID == '11-2233449'
    * match userPractAffPreRej.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej.EffectiveTo) contains '2100/12/31'

    # Reject the user 
    * path 'users/reject'
    * def rejectUserPayload = read('classpath:CarePro/CareProPlus/testData/rejectSingleAffiliation.json')
    * set rejectUserPayload.userPracticeAffiliationIds[0] = userPractAffId
    * request rejectUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by the query
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = today minus 1 day, TIN = 11-2233449, and Email sent on the registration
    * def yesterdaysDate = db.readValue("SELECT CONVERT(VARCHAR, (DATEADD(DAY,-1,GETDATE())),111)")
    * def userPractAffPostRej = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * match userPractAffPostRej.RoleName == 'Practice User'
    * match userPractAffPostRej.carepro_TaxID == '11-2233449'
    * match userPractAffPostRej.EMailAddress1 == email
    * match karate.toString(userPractAffPostRej.EffectiveTo) == yesterdaysDate
    
    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgSQL = "SELECT email, IsApproved, IsLocked, CONVERT(VARCHAR, CreationDate, 111) 'CreationDate' FROM QA_VisualGuard_Security_2019.dbo.vg_Users WHERE Email ="
    * def vgWhere = "'"+email+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere)
    * match vgRow.email == email
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
            
    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provisioningRequestSQL = "SELECT TOP 1 CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+email+"' ORDER BY CreatedOn DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == false
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == "9876543210"     


Scenario: Users/Provisioning allows additional TIN access for a user created before 6/15/24 and has been created through legacy provisioning    
   
    * call read('classpath:CarePro/Common/utility.feature')

    # Find a user to add a TIN to and get their information
    * def getUsersQuery = "SELECT TOP 600 FirstName, LastName, EMailAddress1, CreatedOn FROM ContactBase WHERE carepro_PortalLogin IS NOT NULL AND CreatedOn < '6/15/2024' AND EMailAddress1<>'mgrimm@newcenturyhealth.com' ORDER BY CreatedOn DESC"
    * def userQueryResults = db.readRows(getUsersQuery)
    * def ranNumber = Math.floor(Math.random() * (600 - 1 + 1)) + 1
    * def reqFirstName = userQueryResults[ranNumber].FirstName
    * def reqLastName = userQueryResults[ranNumber].LastName
    * def reqEmail = userQueryResults[ranNumber].EMailAddress1
    
    # Send the provisioning request to add a TIN to the found user's information
    * path 'users/provisioning'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = reqFirstName
    * set payload.user.lastName = reqLastName
    * set payload.user.email = reqEmail
    * set payload.tins[0] = "112233449"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "Added TINs to the existing provisioning process successfully"

    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def provisioningRequestSQL = "SELECT TOP 1 CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+reqEmail+"' ORDER BY CreatedOn DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == reqEmail
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == false
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == "9876543210"     




Scenario: Users/Provisioning allows additional TIN access for a user created after 6/15/24 and has been created through new bulk provisioning
   
    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Provisioning endpoint using a generated email address    
    * path 'users/provisioning'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = "John"
    * set payload.user.lastName = "Smith"
    * set payload.user.email = email
    * set payload.tins[0] = "112233449"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"
    
    # Allow the data time to be saved so it can be found by users/accept
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 11-2233449, and Email sent on the registration
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreApp = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreApp.UserPracticeAffiliationId
    * match userPractAffPreApp.RoleName == 'Practice User'
    * match userPractAffPreApp.carepro_TaxID == '11-2233449'
    * match userPractAffPreApp.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate
    
    # Send the provisioning request to add a TIN to the user's information
    * path 'users/provisioning'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = "John"
    * set payload.user.lastName = "Smith"
    * set payload.user.email = email
    * set payload.tins[0] = "051020241"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"

    # Allow the data time to be saved so it can be found by users/accept
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSQL = "SELECT TOP 1 uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"' ORDER BY upa.CreatedOn DESC"
    * def userPractAffPreApp = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreApp.UserPracticeAffiliationId
    * match userPractAffPreApp.RoleName == 'Practice User'
    * match userPractAffPreApp.carepro_TaxID == '05-1020241'
    * match userPractAffPreApp.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgSQL = "SELECT email, IsApproved, IsLocked, CONVERT(VARCHAR, CreationDate, 111) 'CreationDate' FROM QA_VisualGuard_Security_2019.dbo.vg_Users WHERE Email ="
    * def vgWhere = "'"+email+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere)
    * match vgRow.email == email
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
            
    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provisioningRequestSQL = "SELECT TOP 1 CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+email+"' ORDER BY CreatedOn DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == false
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == "9876543210"     




Scenario: Users/Provisioning allows additional TIN access for a user created after 6/15/24 and has been created through new self registration
   
    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest.json')
    * set payload.user.email = email
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be found by users/accept
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreApp = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreApp.UserPracticeAffiliationId
    * match userPractAffPreApp.RoleName == 'Guest'
    * match userPractAffPreApp.carepro_TaxID == '05-1020244'
    * match userPractAffPreApp.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate
    
    # Send the provisioning request to add a TIN to the user's information
    * path 'users/provisioning'
    * def payload = read('classpath:CarePro/CareProPlus/testData/provisioningRequest.json')
    * set payload.user.firstName = "John"
    * set payload.user.lastName = "Smith"
    * set payload.user.email = email
    * set payload.tins[0] = "051020241"
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "User has been successfully provisioned"

    # Allow the data time to be saved so it can be found by users/accept
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSQL = "SELECT TOP 1 uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"' ORDER BY upa.CreatedOn DESC"
    * def userPractAffPreApp = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreApp.UserPracticeAffiliationId
    * match userPractAffPreApp.RoleName == 'Practice User'
    * match userPractAffPreApp.carepro_TaxID == '05-1020241'
    * match userPractAffPreApp.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgSQL = "SELECT email, IsApproved, IsLocked, CONVERT(VARCHAR, CreationDate, 111) 'CreationDate' FROM QA_VisualGuard_Security_2019.dbo.vg_Users WHERE Email ="
    * def vgWhere = "'"+email+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere)
    * match vgRow.email == email
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
            
    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provisioningRequestSQL = "SELECT CreatedOn 'Sort Date', CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+email+"' ORDER BY 'Sort Date' DESC"
    * def provisioningRequestRow = db.readRows(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow[0].CreatedOn == todaysDate
    * match provisioningRequestRow[0].UserEmail == email
    * match provisioningRequestRow[0].Success == true
    * match provisioningRequestRow[0].IsSelfRegistration == false
    * match provisioningRequestRow[0].ManagerFirstName == 'Alice'
    * match provisioningRequestRow[0].ManagerLastName == 'Doe'
    * match provisioningRequestRow[0].ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow[0].ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow[0].ManagerPhoneExtension == ''
    * match provisioningRequestRow[0].ManagerFaxNumber == "9876543210"         