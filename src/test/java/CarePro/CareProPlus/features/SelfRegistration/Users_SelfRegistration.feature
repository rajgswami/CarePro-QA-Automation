@CareProPlusAPIValidation @CareProPlusUsers_SelfRegistration @CareProPlus
Feature: Users/SelfRegistration API validation and functional testing

Background: Trust the CareProPlus certificate, set the base URL, and call utility.feature.
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey


@ReadOnlyAPI @APIKeyValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration is secured with API key
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method post
    * status 401




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration is missing key/value pair
    
    * path 'users/selfregistration'
    * def req = {"user": {"lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'missing required properties, including the following: firstName'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration User.FirstName is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": null,"lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The FirstName field is required'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration User.LastName is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": null,"email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The LastName field is required'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration User.email is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": null,"phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The Email field is required'    




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration User.phoneNumber is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": null,"phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The PhoneNumber field is required'      




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration Manager.firstname is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": null,"lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The FirstName field is required'




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration Manager.lastname is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": null,"email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The LastName field is required'
    



@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration Manager.email is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": null,"phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The Email field is required'        




@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration Manager.phonenumber is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": null,"phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": true}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The PhoneNumber field is required'
    



@ReadOnlyAPI @APIResponseValidation @ProductionSmokeTest
Scenario: Users/SelfRegistration isSelfRegistered is required
    
    * path 'users/selfregistration'
    * def req = {"user": {"firstName": "John","lastName": "Smith","email": "jsmith@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": null},"manager": {"firstName": "Alice","lastName": "Doe","email": "adoe@anyemail.com","phoneNumber": "1234567890","phoneExtension": "9999","faxNumber": "9876543210"},"tins": ["112233344"],"isSelfRegistered": null}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Boolean. Path: $.isSelfRegistered'      




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user appears on the list of Guest users and in table UserPracticeAffiliation - randomized email address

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
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)
    
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1 FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffGuest = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * match userPractAffGuest.RoleName == 'Guest'
    * match userPractAffGuest.carepro_TaxID == '05-1020244'
    * match userPractAffGuest.EMailAddress1 == email
    * match karate.toString(userPractAffGuest.EffectiveTo) contains '2100-12-31'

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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''     




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user is approved and does not appear on the list of Guest users and is in table UserPracticeAffiliation - randomized email address

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def selfRegPayload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest.json')
    * set selfRegPayload.user.email = email
    * request selfRegPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
      
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email
   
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

    # Approve the user as a Practice User
    * path 'users/approve'
    * def approvalRoleId = "79325754-e45e-4ede-a43d-9ee96bed49bc"
    * def approvePracticeUserPayload = read('classpath:CarePro/CareProPlus/testData/approveSingleAffiliation.json')
    * set approvePracticeUserPayload.approvalRequests[0].roleId = approvalRoleId
    * set approvePracticeUserPayload.approvalRequests[0].userPracticeAffiliationId = userPractAffId
    * request approvePracticeUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the user does not appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffPostApp = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * match userPractAffPostApp.RoleName == 'Practice User'
    * match userPractAffPostApp.carepro_TaxID == '05-1020244'
    * match userPractAffPostApp.EMailAddress1 == email
    * match karate.toString(userPractAffPostApp.EffectiveTo) contains '2100-12-31'
   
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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''      
    
    


@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user is rejected and does not appear on the list of Guest users and is in table UserPracticeAffiliation - randomized email address

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def selfRegPayload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest.json')
    * set selfRegPayload.user.email = email
    * request selfRegPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
      
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email
   
    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSQL = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreRej = db.readRow(userPractAffSQL+userPractAffWhereEmail)
    * def userPractAffId = userPractAffPreRej.UserPracticeAffiliationId
    * match userPractAffPreRej.RoleName == 'Guest'
    * match userPractAffPreRej.carepro_TaxID == '05-1020244'
    * match userPractAffPreRej.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej.EffectiveTo) contains '2100/12/31'
  
    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Reject the user 
    * path 'users/reject'
    * def rejectUserPayload = read('classpath:CarePro/CareProPlus/testData/rejectSingleAffiliation.json')
    * set rejectUserPayload.userPracticeAffiliationIds[0] = userPractAffId
    * request rejectUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the user does not appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020244, and Email sent on the registration
    * def yesterdaysDate = db.readValue("SELECT CONVERT(VARCHAR, (DATEADD(DAY,-1,GETDATE())),111)")
    * def userPractAffPostRej = db.readRow(userPractAffSQL+userPractAffWhereEmail)
   * match userPractAffPostRej.RoleName == 'Guest'
    * match userPractAffPostRej.carepro_TaxID == '05-1020244'
    * match userPractAffPostRej.EMailAddress1 == email
    * match karate.toString(userPractAffPostRej.EffectiveTo) == yesterdaysDate
   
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
    * def provRequestWhere = "'"+email+"' Order by CreatedOn Desc"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == '' 




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user appears on the list of Guest users and in table UserPracticeAffiliation - randomized email address, 2 Tax IDs

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set payload.user.email = email
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)
    
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1 FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffGuest1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffGuest1.RoleName == 'Guest'
    * match userPractAffGuest1.carepro_TaxID == '05-1020244'
    * match userPractAffGuest1.EMailAddress1 == email
    * match karate.toString(userPractAffGuest1.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1 FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffGuest2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffGuest2.RoleName == 'Guest'
    * match userPractAffGuest2.carepro_TaxID == '05-1020241'
    * match userPractAffGuest2.EMailAddress1 == email
    * match karate.toString(userPractAffGuest2.EffectiveTo) contains '2100-12-31'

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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''   




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user is approved and does not appear on the list of Guest users and is in table UserPracticeAffiliation - randomized email address, 2 Tax Ids

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def selfRegPayload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set selfRegPayload.user.email = email
    * request selfRegPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
      
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email
   
    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreApp1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * def userPractAffId1 = userPractAffPreApp1.UserPracticeAffiliationId
    * match userPractAffPreApp1.RoleName == 'Guest'
    * match userPractAffPreApp1.carepro_TaxID == '05-1020244'
    * match userPractAffPreApp1.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp1.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreApp2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * def userPractAffId2 = userPractAffPreApp2.UserPracticeAffiliationId
    * match userPractAffPreApp2.RoleName == 'Guest'
    * match userPractAffPreApp2.carepro_TaxID == '05-1020241'
    * match userPractAffPreApp2.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp2.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Approve the user as a Practice User
    * path 'users/approve'
    * def approvalRoleId = "79325754-e45e-4ede-a43d-9ee96bed49bc"
    * def approvePracticeUserPayload = read('classpath:CarePro/CareProPlus/testData/approveTwoAffiliations.json')
    * set approvePracticeUserPayload.approvalRequests[0].roleId = approvalRoleId
    * set approvePracticeUserPayload.approvalRequests[0].userPracticeAffiliationId = userPractAffId1
    * set approvePracticeUserPayload.approvalRequests[1].roleId = approvalRoleId
    * set approvePracticeUserPayload.approvalRequests[1].userPracticeAffiliationId = userPractAffId2
    * request approvePracticeUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the user does not appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffPostApp1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffPostApp1.RoleName == 'Practice User'
    * match userPractAffPostApp1.carepro_TaxID == '05-1020244'
    * match userPractAffPostApp1.EMailAddress1 == email
    * match karate.toString(userPractAffPostApp1.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffPostApp2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffPostApp2.RoleName == 'Practice User'
    * match userPractAffPostApp2.carepro_TaxID == '05-1020241'
    * match userPractAffPostApp2.EMailAddress1 == email
    * match karate.toString(userPractAffPostApp2.EffectiveTo) contains '2100-12-31'
   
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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''      




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user is rejected and does not appear on the list of Guest users and is in table UserPracticeAffiliation - randomized email address, 2 Tax Ids

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def selfRegPayload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set selfRegPayload.user.email = email
    * request selfRegPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
      
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email
   
    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreRej1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * def userPractAffId1 = userPractAffPreRej1.UserPracticeAffiliationId
    * match userPractAffPreRej1.RoleName == 'Guest'
    * match userPractAffPreRej1.carepro_TaxID == '05-1020244'
    * match userPractAffPreRej1.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej1.EffectiveTo) contains '2100/12/31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreRej2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * def userPractAffId2 = userPractAffPreRej2.UserPracticeAffiliationId
    * match userPractAffPreRej2.RoleName == 'Guest'
    * match userPractAffPreRej2.carepro_TaxID == '05-1020241'
    * match userPractAffPreRej2.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej2.EffectiveTo) contains '2100/12/31'
  
    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Reject the user 
    * path 'users/reject'
    * def rejectUserPayload = read('classpath:CarePro/CareProPlus/testData/rejectTwoAffiliations.json')
    * set rejectUserPayload.userPracticeAffiliationIds[0] = userPractAffId1
    * set rejectUserPayload.userPracticeAffiliationIds[1] = userPractAffId2
    * request rejectUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the user does not appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020244, and Email sent on the registration
    * def yesterdaysDate = db.readValue("SELECT CONVERT(VARCHAR, (DATEADD(DAY,-1,GETDATE())),111)")
    * def userPractAffPostRej1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffPostRej1.RoleName == 'Guest'
    * match userPractAffPostRej1.carepro_TaxID == '05-1020244'
    * match userPractAffPostRej1.EMailAddress1 == email
    * match karate.toString(userPractAffPostRej1.EffectiveTo) == yesterdaysDate

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffPostRej2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffPostRej2.RoleName == 'Guest'
    * match userPractAffPostRej2.carepro_TaxID == '05-1020241'
    * match userPractAffPostRej2.EMailAddress1 == email
    * match karate.toString(userPractAffPostRej2.EffectiveTo) == yesterdaysDate

   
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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == '' 


    

@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user is approved for different roles to different Tins and does not appear on the list of Guest users and is in table UserPracticeAffiliation - randomized email address, 2 Tax Ids

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def selfRegPayload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set selfRegPayload.user.email = email
    * request selfRegPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
      
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email
   
    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreApp1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * def userPractAffId1 = userPractAffPreApp1.UserPracticeAffiliationId
    * match userPractAffPreApp1.RoleName == 'Guest'
    * match userPractAffPreApp1.carepro_TaxID == '05-1020244'
    * match userPractAffPreApp1.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp1.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, upa.EffectiveTo, c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreApp2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * def userPractAffId2 = userPractAffPreApp2.UserPracticeAffiliationId
    * match userPractAffPreApp2.RoleName == 'Guest'
    * match userPractAffPreApp2.carepro_TaxID == '05-1020241'
    * match userPractAffPreApp2.EMailAddress1 == email
    * match karate.toString(userPractAffPreApp2.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Approve the user as a Practice User
    * path 'users/approve'
    * def practiceUserRoleId = "79325754-e45e-4ede-a43d-9ee96bed49bc"
    * def practiceViewerRoleId = "09E1FB0D-EAB2-4C33-BA2E-496FAEF8A817"
    * def approvePracticeUserPayload = read('classpath:CarePro/CareProPlus/testData/approveTwoAffiliations.json')
    * set approvePracticeUserPayload.approvalRequests[0].roleId = practiceUserRoleId
    * set approvePracticeUserPayload.approvalRequests[0].userPracticeAffiliationId = userPractAffId1
    * set approvePracticeUserPayload.approvalRequests[1].roleId = practiceViewerRoleId
    * set approvePracticeUserPayload.approvalRequests[1].userPracticeAffiliationId = userPractAffId2
    * request approvePracticeUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the user does not appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffPostApp1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffPostApp1.RoleName == 'Practice User'
    * match userPractAffPostApp1.carepro_TaxID == '05-1020244'
    * match userPractAffPostApp1.EMailAddress1 == email
    * match karate.toString(userPractAffPostApp1.EffectiveTo) contains '2100-12-31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffPostApp2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffPostApp2.RoleName == 'Practice Viewer'
    * match userPractAffPostApp2.carepro_TaxID == '05-1020241'
    * match userPractAffPostApp2.EMailAddress1 == email
    * match karate.toString(userPractAffPostApp2.EffectiveTo) contains '2100-12-31'
   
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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: A self registered user is rejected for 1 TIN and left as Guest for another TIN and does appear on the list of Guest users and is in table UserPracticeAffiliation - randomized email address, 2 Tax Ids

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def selfRegPayload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set selfRegPayload.user.email = email
    * request selfRegPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)
      
    # Confirm the user appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email
   
    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreRej1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * def userPractAffId1 = userPractAffPreRej1.UserPracticeAffiliationId
    * match userPractAffPreRej1.RoleName == 'Guest'
    * match userPractAffPreRej1.carepro_TaxID == '05-1020244'
    * match userPractAffPreRej1.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej1.EffectiveTo) contains '2100/12/31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreRej2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * def userPractAffId2 = userPractAffPreRej2.UserPracticeAffiliationId
    * match userPractAffPreRej2.RoleName == 'Guest'
    * match userPractAffPreRej2.carepro_TaxID == '05-1020241'
    * match userPractAffPreRej2.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej2.EffectiveTo) contains '2100/12/31'
  
    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Reject the user 
    * path 'users/reject'
    * def rejectUserPayload = read('classpath:CarePro/CareProPlus/testData/rejectSingleAffiliation.json')
    * set rejectUserPayload.userPracticeAffiliationIds[0] = userPractAffId1
    * request rejectUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user still appears in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020244, and Email sent on the registration
    * def yesterdaysDate = db.readValue("SELECT CONVERT(VARCHAR, (DATEADD(DAY,-1,GETDATE())),111)")
    * def userPractAffPostRej1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffPostRej1.RoleName == 'Guest'
    * match userPractAffPostRej1.carepro_TaxID == '05-1020244'
    * match userPractAffPostRej1.EMailAddress1 == email
    * match karate.toString(userPractAffPostRej1.EffectiveTo) == yesterdaysDate

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffPostRej2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffPostRej2.RoleName == 'Guest'
    * match userPractAffPostRej2.carepro_TaxID == '05-1020241'
    * match userPractAffPostRej2.EMailAddress1 == email
    * match karate.toString(userPractAffPostRej2.EffectiveTo) == '2100/12/31'

   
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
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''    