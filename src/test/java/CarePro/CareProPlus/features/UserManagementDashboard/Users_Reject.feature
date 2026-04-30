@CareProPlusAPIValidation @CareProPlusUsers_Reject @CareProPlus
Feature: Users/Reject API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey
  
    
@ReadOnlyAPI @APIKeyValidation
Scenario: Users/Reject is secured with API key
    
    * path 'users/reject'
    * def req = {"userPracticeAffiliationIds": ["1DE5BC9A-4486-4C2E-9075-2F808A94F455"],"rejectedByUserId": "5E6BB8DF-3421-4F53-AA1B-A079BD83032F"}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method post 
    * status 401




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Reject requires key/value pair
    
    * path 'users/reject'
    * def req = {"userPracticeAffiliationIds": ["1DE5BC9A-4486-4C2E-9075-2F808A94F455"]}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post 
    * status 400
    * match karate.toString(response.errors.$) contains 'missing required properties, including the following: rejectedByUserId'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Reject requires userPracticeAffiliationIds value
    
    * path 'users/reject'
    * def req = {"userPracticeAffiliationIds": [""],"rejectedByUserId": "5E6BB8DF-3421-4F53-AA1B-A079BD83032F"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post 
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.userPracticeAffiliationIds[0]'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Reject requires rejectedByUserId value
    
    * path 'users/reject'
    * def req = {"userPracticeAffiliationIds": ["1DE5BC9A-4486-4C2E-9075-2F808A94F455"],"rejectedByUserId": ""}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post 
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.rejectedByUserId'      




@TransactionalAPI
Scenario: Users/Reject working as expected
    
    * path 'users/reject'
    * def req = {"userPracticeAffiliationIds": ["1DE5BC9A-4486-4C2E-9075-2F808A94F455"],"rejectedByUserId": "5E6BB8DF-3421-4F53-AA1B-A079BD83032F"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post 
    * status 200
    
    


@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: Users/Reject successfully rejects multiple PracticeAffiliationId's from a single user in a single call and those PracticeAffiliationId's have an effectiveto date = today minus 1 day and PracticeAffiliationID's role is not changed and modified user field reflects the rejected by userID from the request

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
    * def userPractAffSqlTin1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail = "'"+email+"'"
    * def userPractAffPreRej1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * def userPractAffId1 = userPractAffPreRej1.UserPracticeAffiliationId
    * match userPractAffPreRej1.RoleName == 'Guest'
    * match userPractAffPreRej1.carepro_TaxID == '05-1020244'
    * match userPractAffPreRej1.EMailAddress1 == email
    * match karate.toString(userPractAffPreRej1.EffectiveTo) contains '2100/12/31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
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

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020244, ModifiedBy = '5E6BB8DF-3421-4F53-AA1B-A079BD83032F', and Email sent on the registration
    * def yesterdaysDate = db.readValue("SELECT CONVERT(VARCHAR, (DATEADD(DAY,-1,GETDATE())),111)")
    * def userPractAffPostRej1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffPostRej1.RoleName == 'Guest'
    * match userPractAffPostRej1.carepro_TaxID == '05-1020244'
    * match userPractAffPostRej1.EMailAddress1 == email
    * match userPractAffPostRej1.ModifiedBy == '5E6BB8DF-3421-4F53-AA1B-A079BD83032F'
    * match karate.toString(userPractAffPostRej1.EffectiveTo) == yesterdaysDate

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020241, ModifiedBy = '5E6BB8DF-3421-4F53-AA1B-A079BD83032F', and Email sent on the registration
    * def userPractAffPostRej2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffPostRej2.RoleName == 'Guest'
    * match userPractAffPostRej2.carepro_TaxID == '05-1020241'
    * match userPractAffPostRej2.EMailAddress1 == email
    * match userPractAffPostRej2.ModifiedBy == '5E6BB8DF-3421-4F53-AA1B-A079BD83032F'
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
    * def provisioningRequestSQL = "SELECT TOP 1 CreatedOn 'Sort Date', CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere = "'"+email+"' ORDER BY 'Sort Date' DESC"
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
Scenario: Users/Reject successfully rejects multiple PracticeAffiliationId's from mulitple users in a single call and those PracticeAffiliationId's have an effectiveto date = today minus 1 day and PracticeAffiliationID's role is not changed and modified user field reflects the rejected by userID from the request

    * call read('classpath:CarePro/Common/utility.feature')

    # Register the first new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber1 = Math.floor(Math.random() * 1000000)
    * def email1 = 'jsmith'+ranNumber1+'@noemail.com'
    * def selfRegPayload1 = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set selfRegPayload1.user.email = email1
    * request selfRegPayload1
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"

    # Register the second new user via Self Registration endpoint using a generated email address    
    * path 'users/selfregistration'
    * def ranNumber2 = Math.floor(Math.random() * 1000000)
    * def email2 = 'jsmith'+ranNumber2+'@noemail.com'
    * def selfRegPayload2 = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequest_2TaxIds.json')
    * set selfRegPayload2.user.email = email2
    * request selfRegPayload2
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"    
       
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
      
    # Confirm the users appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail contains any email1
    * match response[*].userEmail contains any email2
   
    # Confirm the first user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1User1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy, CONVERT(VARCHAR, upa.ModifiedOn, 20) 'ModifiedOn' FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail1 = "'"+email1+"'"
    * def userPractAffPreRej1User1 = db.readRow(userPractAffSqlTin1User1+userPractAffWhereEmail1)
    * def userPractAffId1User1 = userPractAffPreRej1User1.UserPracticeAffiliationId
    * match userPractAffPreRej1User1.RoleName == 'Guest'
    * match userPractAffPreRej1User1.carepro_TaxID == '05-1020244'
    * match userPractAffPreRej1User1.EMailAddress1 == email1
    * match karate.toString(userPractAffPreRej1User1.EffectiveTo) contains '2100/12/31'

    # Confirm the first user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2User1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy, upa.ModifiedOn FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreRej2User1 = db.readRow(userPractAffSqlTin2User1+userPractAffWhereEmail1)
    * def userPractAffId2User1 = userPractAffPreRej2User1.UserPracticeAffiliationId
    * match userPractAffPreRej2User1.RoleName == 'Guest'
    * match userPractAffPreRej2User1.carepro_TaxID == '05-1020241'
    * match userPractAffPreRej2User1.EMailAddress1 == email1
    * match karate.toString(userPractAffPreRej2User1.EffectiveTo) contains '2100/12/31'

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1User2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail2 = "'"+email2+"'"
    * def userPractAffPreRej1User2 = db.readRow(userPractAffSqlTin1User2+userPractAffWhereEmail2)
    * def userPractAffId1User2 = userPractAffPreRej1User2.UserPracticeAffiliationId
    * match userPractAffPreRej1User2.RoleName == 'Guest'
    * match userPractAffPreRej1User2.carepro_TaxID == '05-1020244'
    * match userPractAffPreRej1User2.EMailAddress1 == email2
    * match karate.toString(userPractAffPreRej1User2.EffectiveTo) contains '2100/12/31'

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2User2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreRej2User2 = db.readRow(userPractAffSqlTin2User2+userPractAffWhereEmail2)
    * def userPractAffId2User2 = userPractAffPreRej2User2.UserPracticeAffiliationId
    * match userPractAffPreRej2User2.RoleName == 'Guest'
    * match userPractAffPreRej2User2.carepro_TaxID == '05-1020241'
    * match userPractAffPreRej2User2.EMailAddress1 == email2
    * match karate.toString(userPractAffPreRej2User2.EffectiveTo) contains '2100/12/31'    
  
    # Confirm the first user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere1 = "'"+email1+"'"
    * def emailLogRowUser1 = db.readRow(emailLogSQL+emailLogWhere1)
    * match emailLogRowUser1.EmailAddress == email1
    * match emailLogRowUser1.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRowUser1.IsSuccess == true
    * match emailLogRowUser1.CreatedOn == todaysDate

    # Confirm the second user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere2 = "'"+email2+"'"
    * def emailLogRow2 = db.readRow(emailLogSQL+emailLogWhere2)
    * match emailLogRow2.EmailAddress == email2
    * match emailLogRow2.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow2.IsSuccess == true
    * match emailLogRow2.CreatedOn == todaysDate    

    # Reject both affiliations Ids for both users
    * path 'users/reject'
    * def rejectUserPayload = read('classpath:CarePro/CareProPlus/testData/rejectTwoAffiliations.json')
    * set rejectUserPayload.userPracticeAffiliationIds[0] = userPractAffId1User1
    * set rejectUserPayload.userPracticeAffiliationIds[1] = userPractAffId2User1
    * set rejectUserPayload.userPracticeAffiliationIds[2] = userPractAffId1User2
    * set rejectUserPayload.userPracticeAffiliationIds[3] = userPractAffId2User2
    * request rejectUserPayload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200

    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(5)

    # Confirm the users do not appear in the get Guests endpoint using the generated email address    
    * path 'users/guests'
    * configure headers = {'X-API-Key': '#(apiKey)'}
    * header accept = '*/*'
    * method get 
    * status 200
    * match response[*].userEmail !contains email1
    * match response[*].userEmail !contains email2

    # Confirm the first user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020244, ModifiedBy = '5E6BB8DF-3421-4F53-AA1B-A079BD83032F', and Email sent on the registration
    * def yesterdaysDate = db.readValue("SELECT CONVERT(VARCHAR, (DATEADD(DAY,-1,GETDATE())),111)")
    * def userPractAffPostRej1User1 = db.readRow(userPractAffSqlTin1User1+userPractAffWhereEmail1)
    * def modifiedDateTime = userPractAffPostRej1User1.ModifiedOn
    * match userPractAffPostRej1User1.RoleName == 'Guest'
    * match userPractAffPostRej1User1.carepro_TaxID == '05-1020244'
    * match userPractAffPostRej1User1.EMailAddress1 == email1
    * match userPractAffPostRej1User1.ModifiedBy == '5E6BB8DF-3421-4F53-AA1B-A079BD83032F'
    * match karate.toString(userPractAffPostRej1User1.EffectiveTo) == yesterdaysDate

    # Confirm the first user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020241, ModifiedBy = '5E6BB8DF-3421-4F53-AA1B-A079BD83032F', and Email sent on the registration
    * def userPractAffPostRej2User1 = db.readRow(userPractAffSqlTin2User1+userPractAffWhereEmail1)
    * match userPractAffPostRej2User1.RoleName == 'Guest'
    * match userPractAffPostRej2User1.carepro_TaxID == '05-1020241'
    * match userPractAffPostRej2User1.EMailAddress1 == email1
    * match userPractAffPostRej2User1.ModifiedBy == '5E6BB8DF-3421-4F53-AA1B-A079BD83032F'
    * match karate.toString(userPractAffPostRej2User1.EffectiveTo) == yesterdaysDate

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020244, ModifiedBy = '5E6BB8DF-3421-4F53-AA1B-A079BD83032F', and Email sent on the registration
    * def userPractAffPostRej1User2 = db.readRow(userPractAffSqlTin1User2+userPractAffWhereEmail2)
    * match userPractAffPostRej1User2.RoleName == 'Guest'
    * match userPractAffPostRej1User2.carepro_TaxID == '05-1020244'
    * match userPractAffPostRej1User2.EMailAddress1 == email2
    * match userPractAffPostRej1User2.ModifiedBy == '5E6BB8DF-3421-4F53-AA1B-A079BD83032F'
    * match karate.toString(userPractAffPostRej1User2.EffectiveTo) == yesterdaysDate

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = today minus 1 day, TIN = 05-1020241, ModifiedBy = '5E6BB8DF-3421-4F53-AA1B-A079BD83032F', and Email sent on the registration
    * def userPractAffPostRej2User2 = db.readRow(userPractAffSqlTin2User2+userPractAffWhereEmail2)
    * match userPractAffPostRej2User2.RoleName == 'Guest'
    * match userPractAffPostRej2User2.carepro_TaxID == '05-1020241'
    * match userPractAffPostRej2User2.EMailAddress1 == email2
    * match userPractAffPostRej2User2.ModifiedBy == '5E6BB8DF-3421-4F53-AA1B-A079BD83032F'
    * match karate.toString(userPractAffPostRej2User2.EffectiveTo) == yesterdaysDate
    
    # Confirm the users/reject call only effected the intended rows
    * def userPractAffRowCountSql = "SELECT COUNT(*) 'Count' FROM carepro.UserPracticeAffiliation WHERE CONVERT(VARCHAR, ModifiedOn, 20) ="
    * def modifiedDateTimeWhere = "'"+modifiedDateTime+"'"
    * def userPractAffRowCount = db.readValue(userPractAffRowCountSql+modifiedDateTimeWhere)
    * match userPractAffRowCount == 4

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgSQL = "SELECT email, IsApproved, IsLocked, CONVERT(VARCHAR, CreationDate, 111) 'CreationDate' FROM QA_VisualGuard_Security_2019.dbo.vg_Users WHERE Email ="
    * def vgWhere1 = "'"+email1+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere1)
    * match vgRow.email == email1
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
            
    # Allow the data time to be updated in the ProvisioningRequest table
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(8)
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provisioningRequestSQL = "SELECT TOP 1 CreatedOn 'Sort Date', CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn', UserEmail, Success, IsSelfRegistration, ManagerFirstName, ManagerLastName, ManagerEmail, ManagerPhoneNumber, ManagerPhoneExtension, ManagerFaxNumber FROM carepro.ProvisioningRequest WHERE UserEmail ="
    * def provRequestWhere1 = "'"+email1+"' ORDER BY 'Sort Date' DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere1)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email1
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''         

    # Confirm the user exists in Visual Guard table VG_Users with IsApproved = True, IsLocked = False, CreationDate = Today, Email = email sent on registration
    * def vgWhere2 = "'"+email2+"'"
    * def vgRow = db.readRow(vgSQL+vgWhere2)
    * match vgRow.email == email2
    * match vgRow.IsApproved == true
    * match vgRow.IsLocked == false
    * match vgRow.CreationDate == todaysDate
    
    # Confirm the user exists in the ProvisioningRequest table with CreatedOn = Today, UserEmail = email sent on registration, Success = True, IsSelfRegisteration = True, 
    # ManagerFirstName ManagerLastName ManagerEmail ManagerPhoneNumber ManagerExtension ManagerFaxNumber all = data sent on registration
    * def provRequestWhere2 = "'"+email2+"' ORDER BY 'Sort Date' DESC"
    * def provisioningRequestRow = db.readRow(provisioningRequestSQL+provRequestWhere2)
    * match provisioningRequestRow.CreatedOn == todaysDate
    * match provisioningRequestRow.UserEmail == email2
    * match provisioningRequestRow.Success == true
    * match provisioningRequestRow.IsSelfRegistration == true
    * match provisioningRequestRow.ManagerFirstName == 'Alice'
    * match provisioningRequestRow.ManagerLastName == 'Doe'
    * match provisioningRequestRow.ManagerEmail == 'adoe@anyemail.com'
    * match provisioningRequestRow.ManagerPhoneNumber == '1234567890'
    * match provisioningRequestRow.ManagerPhoneExtension == ''
    * match provisioningRequestRow.ManagerFaxNumber == ''     