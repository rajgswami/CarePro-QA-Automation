@CareProPlusAPIValidation @CareProPlusUsers_Approve @CareProPlus
Feature: Users/Approve API validations

Background: Trust the CareProPlus certificate and set the base URL
    
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    
@ReadOnlyAPI @APIKeyValidation
Scenario: Users/Approve is secured with API key
    
    * path 'users/approve'
    * def req = {"approvalRequests": [{"roleId": "79325754-E45E-4EDE-A43D-9EE96BED49BC","userPracticeAffiliationId": "8AFFF6F2-D73D-4E69-BA9B-2D46EF630D4E"}],"approvedByUserId": "5D6F7BAA-4011-EF11-A304-0050568538FF"}
    * request req
    * headers {X-API-Key: 'abc123XYZ', Content-Type: 'application/json'}
    * method post
    * status 401




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Approve requires key/value pair
    
    * path 'users/approve'
    * def req = {"approvalRequests": [{"userPracticeAffiliationId": "8AFFF6F2-D73D-4E69-BA9B-2D46EF630D4E"}],"approvedByUserId": "5D6F7BAA-4011-EF11-A304-0050568538FF"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'missing required properties, including the following: roleId'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Approve requires roleId value
    
    * path 'users/approve'
    * def req = {"approvalRequests": [{"roleId": "","userPracticeAffiliationId": "8AFFF6F2-D73D-4E69-BA9B-2D46EF630D4E"}],"approvedByUserId": "5D6F7BAA-4011-EF11-A304-0050568538FF"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.approvalRequests[0].roleId'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Approve requires userPracticeAffiliationId value
    
    * path 'users/approve'
    * def req = {"approvalRequests": [{"roleId": "79325754-E45E-4EDE-A43D-9EE96BED49BC","userPracticeAffiliationId": ""}],"approvedByUserId": "5D6F7BAA-4011-EF11-A304-0050568538FF"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.approvalRequests[0].userPracticeAffiliationId'




@ReadOnlyAPI @APIResponseValidation
Scenario: Users/Approve requires approvedByUserId value
    
    * path 'users/approve'
    * def req = {"approvalRequests": [{"roleId": "79325754-E45E-4EDE-A43D-9EE96BED49BC","userPracticeAffiliationId": "8AFFF6F2-D73D-4E69-BA9B-2D46EF630D4E"}],"approvedByUserId": ""}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 400
    * match karate.toString(response.errors) contains 'The JSON value could not be converted to System.Guid. Path: $.approvedByUserId'




@TransactionalAPI 
Scenario: Users/Approve working as expected
    
    * path 'users/approve'
    * def req = {"approvalRequests": [{"roleId": "79325754-E45E-4EDE-A43D-9EE96BED49BC","userPracticeAffiliationId": "8AFFF6F2-D73D-4E69-BA9B-2D46EF630D4E"}],"approvedByUserId": "5D6F7BAA-4011-EF11-A304-0050568538FF"}
    * request req
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200




@TransactionalAPI @CareProPlusIntegratedAPITests
Scenario: Users/Approve successfully approves multiple PracticeAffiliationId's from a single user in a single call and those PracticeAffiliationId's have an effectiveto date = 2100-12-31 and PracticeAffiliationID's role is changed and modified user field reflects the approved by userID from the request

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
    * def userPractAffPreApprove1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * def userPractAffId1 = userPractAffPreApprove1.UserPracticeAffiliationId
    * match userPractAffPreApprove1.RoleName == 'Guest'
    * match userPractAffPreApprove1.carepro_TaxID == '05-1020244'
    * match userPractAffPreApprove1.EMailAddress1 == email
    * match karate.toString(userPractAffPreApprove1.EffectiveTo) contains '2100/12/31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreApprove2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * def userPractAffId2 = userPractAffPreApprove2.UserPracticeAffiliationId
    * match userPractAffPreApprove2.RoleName == 'Guest'
    * match userPractAffPreApprove2.carepro_TaxID == '05-1020241'
    * match userPractAffPreApprove2.EMailAddress1 == email
    * match karate.toString(userPractAffPreApprove2.EffectiveTo) contains '2100/12/31'
  
    # Confirm the user exists in the EmailLog table with EmailTemplate = WelcomeEmailTemplate, IsSuccess = True, CreatedOn = Today, Email Address = email sent on registration
    * def todaysDate = db.readValue("SELECT CONVERT(VARCHAR, GETDATE(),111)")
    * def emailLogSQL = "SELECT EmailAddress, EmailTemplateName, IsSuccess, CONVERT(VARCHAR, CreatedOn, 111) 'CreatedOn' FROM carepro.EmailLog WHERE EmailAddress ="
    * def emailLogWhere = "'"+email+"'"
    * def emailLogRow = db.readRow(emailLogSQL+emailLogWhere)
    * match emailLogRow.EmailAddress == email
    * match emailLogRow.EmailTemplateName == 'WelcomeEmailTemplate'
    * match emailLogRow.IsSuccess == true
    * match emailLogRow.CreatedOn == todaysDate

    # Approve the user 
    * path 'users/approve'
    * def approveUserPayload = read('classpath:CarePro/CareProPlus/testData/approveTwoAffiliations.json')
    * def practiceUserRoleId = "79325754-E45E-4EDE-A43D-9EE96BED49BC"
    * set approveUserPayload.approvalRequests[0].roleId = practiceUserRoleId
    * set approveUserPayload.approvalRequests[0].userPracticeAffiliationId = userPractAffId1
    * set approveUserPayload.approvalRequests[1].roleId = practiceUserRoleId
    * set approveUserPayload.approvalRequests[1].userPracticeAffiliationId = userPractAffId2
    * request approveUserPayload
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

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020244, ModifiedBy = '5D6F7BAA-4011-EF11-A304-0050568538FF', and Email sent on the registration
    * def userPractAffPostApprove1 = db.readRow(userPractAffSqlTin1+userPractAffWhereEmail)
    * match userPractAffPostApprove1.RoleName == 'Practice User'
    * match userPractAffPostApprove1.carepro_TaxID == '05-1020244'
    * match userPractAffPostApprove1.EMailAddress1 == email
    * match userPractAffPostApprove1.ModifiedBy == '5D6F7BAA-4011-EF11-A304-0050568538FF'
    * match karate.toString(userPractAffPostApprove1.EffectiveTo) == '2100/12/31'

    # Confirm the user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020241, ModifiedBy = '5D6F7BAA-4011-EF11-A304-0050568538FF', and Email sent on the registration
    * def userPractAffPostApprove2 = db.readRow(userPractAffSqlTin2+userPractAffWhereEmail)
    * match userPractAffPostApprove2.RoleName == 'Practice User'
    * match userPractAffPostApprove2.carepro_TaxID == '05-1020241'
    * match userPractAffPostApprove2.EMailAddress1 == email
    * match userPractAffPostApprove2.ModifiedBy == '5D6F7BAA-4011-EF11-A304-0050568538FF'
    * match karate.toString(userPractAffPostApprove2.EffectiveTo) == '2100/12/31'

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
Scenario: Users/Approve successfully approves multiple PracticeAffiliationId's from mulitple users in a single call and those PracticeAffiliationId's have an effectiveto date = 2100-12-31 and PracticeAffiliationID's role is changed and modified user field reflects the approved by userID from the request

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
    * def userPractAffPreApprove1User1 = db.readRow(userPractAffSqlTin1User1+userPractAffWhereEmail1)
    * def userPractAffId1User1 = userPractAffPreApprove1User1.UserPracticeAffiliationId
    * match userPractAffPreApprove1User1.RoleName == 'Guest'
    * match userPractAffPreApprove1User1.carepro_TaxID == '05-1020244'
    * match userPractAffPreApprove1User1.EMailAddress1 == email1
    * match karate.toString(userPractAffPreApprove1User1.EffectiveTo) contains '2100/12/31'

    # Confirm the first user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2User1 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy, upa.ModifiedOn FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreApprove2User1 = db.readRow(userPractAffSqlTin2User1+userPractAffWhereEmail1)
    * def userPractAffId2User1 = userPractAffPreApprove2User1.UserPracticeAffiliationId
    * match userPractAffPreApprove2User1.RoleName == 'Guest'
    * match userPractAffPreApprove2User1.carepro_TaxID == '05-1020241'
    * match userPractAffPreApprove2User1.EMailAddress1 == email1
    * match karate.toString(userPractAffPreApprove2User1.EffectiveTo) contains '2100/12/31'

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, and Email sent on the registration
    * def userPractAffSqlTin1User2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020244' AND c.EMailAddress1="
    * def userPractAffWhereEmail2 = "'"+email2+"'"
    * def userPractAffPreApprove1User2 = db.readRow(userPractAffSqlTin1User2+userPractAffWhereEmail2)
    * def userPractAffId1User2 = userPractAffPreApprove1User2.UserPracticeAffiliationId
    * match userPractAffPreApprove1User2.RoleName == 'Guest'
    * match userPractAffPreApprove1User2.carepro_TaxID == '05-1020244'
    * match userPractAffPreApprove1User2.EMailAddress1 == email2
    * match karate.toString(userPractAffPreApprove1User2.EffectiveTo) contains '2100/12/31'

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, and Email sent on the registration
    * def userPractAffSqlTin2User2 = "SELECT uar.RoleName,c.FirstName,c.LastName,ab.name,ab.carepro_TaxID,upa.EffectiveFrom, CONVERT(VARCHAR, upa.EffectiveTo, 111) 'EffectiveTo', c.EMailAddress1, upa.UserPracticeAffiliationId, upa.ModifiedBy FROM carepro.UserPracticeAffiliation upa JOIN carepro.UserAccessRole uar ON uar.UserAccessRoleId = upa.UserAccessRoleId JOIN dbo.ContactBase c ON c.ContactId=upa.UserContactId JOIN dbo.AccountBase ab ON ab.AccountId=upa.PracticeId WHERE ab.carepro_TaxID='05-1020241' AND c.EMailAddress1="
    * def userPractAffPreApprove2User2 = db.readRow(userPractAffSqlTin2User2+userPractAffWhereEmail2)
    * def userPractAffId2User2 = userPractAffPreApprove2User2.UserPracticeAffiliationId
    * match userPractAffPreApprove2User2.RoleName == 'Guest'
    * match userPractAffPreApprove2User2.carepro_TaxID == '05-1020241'
    * match userPractAffPreApprove2User2.EMailAddress1 == email2
    * match karate.toString(userPractAffPreApprove2User2.EffectiveTo) contains '2100/12/31'    
  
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

    # Approve both affiliations Ids for both users
    * path 'users/approve'
    * def practiceUserRoleId = "79325754-E45E-4EDE-A43D-9EE96BED49BC"
    * def ApproveUserPayload = read('classpath:CarePro/CareProPlus/testData/approveTwoAffiliations.json')
    * set ApproveUserPayload.approvalRequests[0].roleId = practiceUserRoleId
    * set ApproveUserPayload.approvalRequests[0].userPracticeAffiliationId = userPractAffId1User1
    * set ApproveUserPayload.approvalRequests[1].roleId = practiceUserRoleId
    * set ApproveUserPayload.approvalRequests[1].userPracticeAffiliationId = userPractAffId2User1
    * set ApproveUserPayload.approvalRequests[2].roleId = practiceUserRoleId
    * set ApproveUserPayload.approvalRequests[2].userPracticeAffiliationId = userPractAffId1User2
    * set ApproveUserPayload.approvalRequests[3].roleId = practiceUserRoleId
    * set ApproveUserPayload.approvalRequests[3].userPracticeAffiliationId = userPractAffId2User2
    * request ApproveUserPayload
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

    # Confirm the first user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020244, ModifiedBy = '5D6F7BAA-4011-EF11-A304-0050568538FF', and Email sent on the registration
    * def userPractAffPostApprove1User1 = db.readRow(userPractAffSqlTin1User1+userPractAffWhereEmail1)
    * def modifiedDateTime = userPractAffPostApprove1User1.ModifiedOn
    * match userPractAffPostApprove1User1.RoleName == 'Practice User'
    * match userPractAffPostApprove1User1.carepro_TaxID == '05-1020244'
    * match userPractAffPostApprove1User1.EMailAddress1 == email1
    * match userPractAffPostApprove1User1.ModifiedBy == '5D6F7BAA-4011-EF11-A304-0050568538FF'
    * match karate.toString(userPractAffPostApprove1User1.EffectiveTo) == '2100/12/31'

    # Confirm the first user exists in the UserPracticeAffiliation table with role = Practice User, Effective to Date = 2100-12-31, TIN = 05-1020241, ModifiedBy = '5D6F7BAA-4011-EF11-A304-0050568538FF', and Email sent on the registration
    * def userPractAffPostApprove2User1 = db.readRow(userPractAffSqlTin2User1+userPractAffWhereEmail1)
    * match userPractAffPostApprove2User1.RoleName == 'Practice User'
    * match userPractAffPostApprove2User1.carepro_TaxID == '05-1020241'
    * match userPractAffPostApprove2User1.EMailAddress1 == email1
    * match userPractAffPostApprove2User1.ModifiedBy == '5D6F7BAA-4011-EF11-A304-0050568538FF'
    * match karate.toString(userPractAffPostApprove2User1.EffectiveTo) == '2100/12/31'

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020244, ModifiedBy = '5D6F7BAA-4011-EF11-A304-0050568538FF', and Email sent on the registration
    * def userPractAffPostApprove1User2 = db.readRow(userPractAffSqlTin1User2+userPractAffWhereEmail2)
    * match userPractAffPostApprove1User2.RoleName == 'Practice User'
    * match userPractAffPostApprove1User2.carepro_TaxID == '05-1020244'
    * match userPractAffPostApprove1User2.EMailAddress1 == email2
    * match userPractAffPostApprove1User2.ModifiedBy == '5D6F7BAA-4011-EF11-A304-0050568538FF'
    * match karate.toString(userPractAffPostApprove1User2.EffectiveTo) == '2100/12/31'

    # Confirm the second user exists in the UserPracticeAffiliation table with role = Guest, Effective to Date = 2100-12-31, TIN = 05-1020241, ModifiedBy = '5D6F7BAA-4011-EF11-A304-0050568538FF', and Email sent on the registration
    * def userPractAffPostApprove2User2 = db.readRow(userPractAffSqlTin2User2+userPractAffWhereEmail2)
    * match userPractAffPostApprove2User2.RoleName == 'Practice User'
    * match userPractAffPostApprove2User2.carepro_TaxID == '05-1020241'
    * match userPractAffPostApprove2User2.EMailAddress1 == email2
    * match userPractAffPostApprove2User2.ModifiedBy == '5D6F7BAA-4011-EF11-A304-0050568538FF'
    * match karate.toString(userPractAffPostApprove2User2.EffectiveTo) == '2100/12/31'
    
    # Confirm the users/approve call only effected the intended rows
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
