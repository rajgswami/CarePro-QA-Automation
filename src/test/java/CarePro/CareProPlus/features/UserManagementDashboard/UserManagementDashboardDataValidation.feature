@UserManagementDashboard @CareProPlus
Feature: Validate the data content of the User Management Dashbaord

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@TransactionalUi @UserManagementDashboard
Scenario: TIN and Manager popup work and contain the expected data; User & Manager have a Phone Extension
    
    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = '0123'
    * def userFax = '3129876543'
    * def mgrPhExt = '9876'
    * def mgrFax = '3123216549'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

    # Click on Date Tme Requested twice to sort in descending order
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")

    # Validate the top row of data on the screen is reflecting the data from the request
    * def actualNameRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualName = actualNameRow[0]
    * if(actualName != 'John Smith') karate.fail("The User Name does not match")

    * def actualEmailRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualEmail = actualEmailRow[1]
    * if(actualEmail != email) karate.fail("The User Email does not match")
    
    * def actualTinRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualTin = actualTinRow[2]
    * if(actualTin != '05-1020244') karate.fail("The TIN does not match")

    * def actualStateRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualState = actualStateRow[3]
    * if(actualState != 'IL') karate.fail("The State does not match")

    * def actualPracticeRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPractice = actualPracticeRow[4]
    * if(actualPractice != 'SE Parent Four') karate.fail("The Practice Name does not match")

    * def actualPhoneRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPhone = actualPhoneRow[5]
    * match actualPhone contains '7081234567'

    * def actualSpecialtyRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualSpecialty = actualSpecialtyRow[6]
    * if(actualSpecialty != 'Cardiology') karate.fail("The Specialty does not match")

    * def actualManagerRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualManager = actualManagerRow[7]
    * if(actualManager != 'Alice Doe') karate.fail("The Manager Name does not match")
    
    # Open and validate the data from the TIN pop up
    * def tins = locateAll("div [name='tin']")
    * tins[0].click().delay(2000)
    * def tinPopUp = text("div[class='popup-content'] table")
    * def expPracticeName1 = "SE Child One of Parent Four"
    * def expPracticeState1 = "IL"
    * def expPracticeNetwork1 = "HUMANA MICHIGAN"
    * def expPracticeSpecialty2 = "Radiation Oncology"
    * def expPracticeName1 = "SE Child One of Parent Four"
    * def expPracticeState1 = "IL"
    * def expPracticeNetwork1 = "HUMANA INDIANA"
    * def expPracticeSpecialty2 = "Radiation Oncology"
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty2
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty2
    * Ele(span.txt,'×').click()

    # Open and validate the Manager pop up
    * def mgrs = locateAll("div [data-bs-toggle='popover']")
    * mgrs[0].click().delay(2000)
    * def expMgrPhone = '1234567890' + ' (' + mgrPhExt + ')'
    * def expMgrFax = mgrFax
    * def expMgrEmail = 'adoe@anyemail.com'
    * def mgrPopUp = text("div [class='popover-body']")
    * match mgrPopUp contains 'Phone: ' + expMgrPhone
    * match mgrPopUp contains 'Fax:' + expMgrFax
    * match mgrPopUp contains 'Email:' + expMgrEmail
    * mgrs[0].click()




@TransactionalUi @UserManagementDashboard
Scenario: TIN and Manager popup work and contain the expected data; Manager has a Phone Extension
    
    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = ''
    * def userFax = '3129876543'
    * def mgrPhExt = '9876'
    * def mgrFax = '3123216549'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

    # Click on Date Tme Requested twice to sort in descending order
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")

    # Validate the top row of data on the screen is reflecting the data from the request
    * def actualNameRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualName = actualNameRow[0]
    * if(actualName != 'John Smith') karate.fail("The User Name does not match")

    * def actualEmailRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualEmail = actualEmailRow[1]
    * if(actualEmail != email) karate.fail("The User Email does not match")
    
    * def actualTinRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualTin = actualTinRow[2]
    * if(actualTin != '05-1020244') karate.fail("The TIN does not match")

    * def actualStateRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualState = actualStateRow[3]
    * if(actualState != 'IL') karate.fail("The State does not match")

    * def actualPracticeRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPractice = actualPracticeRow[4]
    * if(actualPractice != 'SE Parent Four') karate.fail("The Practice Name does not match")

    * def actualPhoneRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPhone = actualPhoneRow[5]
    * match actualPhone contains '7081234567'

    * def actualSpecialtyRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualSpecialty = actualSpecialtyRow[6]
    * if(actualSpecialty != 'Cardiology') karate.fail("The Specialty does not match")

    * def actualManagerRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualManager = actualManagerRow[7]
    * if(actualManager != 'Alice Doe') karate.fail("The Manager Name does not match")
    

    # Open and validate the data from the TIN pop up
    * def tins = locateAll("div [name='tin']")
    * tins[0].click().delay(2000)
    * def tinPopUp = text("div[class='popup-content'] table")
    * def expPracticeName1 = "SE Child One of Parent Four"
    * def expPracticeState1 = "IL"
    * def expPracticeNetwork1 = "HUMANA MICHIGAN"
    * def expPracticeSpecialty2 = "Radiation Oncology"
    * def expPracticeName1 = "SE Child One of Parent Four"
    * def expPracticeState1 = "IL"
    * def expPracticeNetwork1 = "HUMANA INDIANA"
    * def expPracticeSpecialty2 = "Radiation Oncology"
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty2
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty2
    * Ele(span.txt,'×').click()

    # Open and validate the Manager pop up
    * def mgrs = locateAll("div [data-bs-toggle='popover']")
    * mgrs[0].click().delay(2000)
    * def expMgrPhone = '1234567890' + ' (' + mgrPhExt + ')'
    * def expMgrFax = mgrFax
    * def expMgrEmail = 'adoe@anyemail.com'
    * def mgrPopUp = text("div [class='popover-body']")
    * match mgrPopUp contains 'Phone: ' + expMgrPhone
    * match mgrPopUp contains 'Fax:' + expMgrFax
    * match mgrPopUp contains 'Email:' + expMgrEmail
    * mgrs[0].click()   
    
    


@TransactionalUi @UserManagementDashboard
Scenario: TIN and Manager popup work and contain the expected data; Manager has no Extension or fax number
    
    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = '0123'
    * def userFax = '3129876543'
    * def mgrPhExt = ''
    * def mgrFax = ''
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020244'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

    # Click on Date Tme Requested twice to sort in descending order
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")

    # Validate the top row of data on the screen is reflecting the data from the request
    * def actualNameRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualName = actualNameRow[0]
    * if(actualName != 'John Smith') karate.fail("The User Name does not match")

    * def actualEmailRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualEmail = actualEmailRow[1]
    * if(actualEmail != email) karate.fail("The User Email does not match")
    
    * def actualTinRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualTin = actualTinRow[2]
    * if(actualTin != '05-1020244') karate.fail("The TIN does not match")

    * def actualStateRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualState = actualStateRow[3]
    * if(actualState != 'IL') karate.fail("The State does not match")

    * def actualPracticeRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPractice = actualPracticeRow[4]
    * if(actualPractice != 'SE Parent Four') karate.fail("The Practice Name does not match")

    * def actualPhoneRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPhone = actualPhoneRow[5]
    * match actualPhone contains '7081234567'

    * def actualSpecialtyRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualSpecialty = actualSpecialtyRow[6]
    * if(actualSpecialty != 'Cardiology') karate.fail("The Specialty does not match")

    * def actualManagerRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualManager = actualManagerRow[7]
    * if(actualManager != 'Alice Doe') karate.fail("The Manager Name does not match")
    

    # Open and validate the data from the TIN pop up
    * def tins = locateAll("div [name='tin']")
    * tins[0].click().delay(2000)
    * def tinPopUp = text("div[class='popup-content'] table")
    * def expPracticeName1 = "SE Child One of Parent Four"
    * def expPracticeState1 = "IL"
    * def expPracticeNetwork1 = "HUMANA MICHIGAN"
    * def expPracticeSpecialty2 = "Radiation Oncology"
    * def expPracticeName1 = "SE Child One of Parent Four"
    * def expPracticeState1 = "IL"
    * def expPracticeNetwork1 = "HUMANA INDIANA"
    * def expPracticeSpecialty2 = "Radiation Oncology"
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty2
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty2
    * Ele(span.txt,'×').click()

    # Open and validate the Manager pop up
    * def mgrs = locateAll("div [data-bs-toggle='popover']")
    * mgrs[0].click().delay(2000)
    * def expMgrPhone = '1234567890'
    * def expMgrFax = mgrFax
    * def expMgrEmail = 'adoe@anyemail.com'
    * def mgrPopUp = text("div [class='popover-body']")
    * match mgrPopUp contains 'Phone: ' + expMgrPhone
    * match mgrPopUp contains 'Fax:' + expMgrFax
    * match mgrPopUp contains 'Email:' + expMgrEmail
    * mgrs[0].click()                    




@TransactionalUi @UserManagementDashboard
Scenario: All data from the request is visible on the dashboard including pop-ups; multi practice and state TIN
    
    # API request needed information
    * configure ssl = true
    * url careProPlusBaseUrl
    * def apiKey = careProPlusApiKey

    # Register the new user via Self Registration endpoint using a generated email address
    * path 'users/selfregistration'
    * def ranNumber = Math.floor(Math.random() * 1000000)
    * def email = 'jsmith'+ranNumber+'@noemail.com'
    * def userPhExt = 'Option 9'
    * def userFax = '3129876543'
    * def mgrPhExt = '#6'
    * def mgrFax = '8886543210'
    * def payload = read('classpath:CarePro/CareProPlus/testData/selfRegistrationRequestUmDashboard.json')
    * set payload.user.email = email
    * set payload.user.phoneExtension = userPhExt
    * set payload.user.faxNumber = userFax
    * set payload.manager.phoneExtension = mgrPhExt
    * set payload.manager.faxNumber = mgrFax
    * set payload.tins[0] = '05-1020246'
    * request payload
    * headers {X-API-Key: '#(apiKey)', Content-Type: 'application/json'}
    * method post
    * status 200
    * match karate.toString(response) contains "SelfRegistration has been successfully submitted"
    
    # Allow the data time to be saved so it can be pulled by users/guests    
    * def sleep = function(pause){ java.lang.Thread.sleep(pause*1000) }
    * sleep(3)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

    # Click on Date Tme Requested twice to sort in descending order
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")

    # Validate the top row of data on the screen is reflecting the data from the request
    * def actualNameRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualName = actualNameRow[0]
    * if(actualName != 'John Smith') karate.fail("The User Name does not match")

    * def actualEmailRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualEmail = actualEmailRow[1]
    * if(actualEmail != email) karate.fail("The User Email does not match")
    
    * def actualTinRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualTin = actualTinRow[2]
    * if(actualTin != '05-1020246') karate.fail("The TIN does not match")

    * def actualStateRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualState = actualStateRow[3]
    * if(actualState != 'CA, TX, IN') karate.fail("The State does not match")

    * def actualPracticeRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPractice = actualPracticeRow[4]
    * if(actualPractice != 'SE Parent Six') karate.fail("The Practice Name does not match")

    * def actualPhoneRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualPhone = actualPhoneRow[5]
    * match actualPhone contains '7081234567'

    * def actualSpecialtyRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualSpecialty = actualSpecialtyRow[6]
    * if(actualSpecialty != 'Cardiology') karate.fail("The Specialty does not match")

    * def actualManagerRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualManager = actualManagerRow[7]
    * if(actualManager != 'Alice Doe') karate.fail("The Manager Name does not match")
    

    # Open and validate the data from the TIN pop up
    * def tins = locateAll("div [name='tin']")
    * tins[0].click().delay(2000)
    * def tinPopUp = text("div[class='popup-content'] table")
    * def expPracticeName1 = "Active Affiliation Parent Six - IN State"
    * def expPracticeState1 = "IN"
    * def expPracticeNetwork1 = "COUNTYCARE ILLINOIS"
    * def expPracticeSpecialty1 = "Medical Oncology"
    * def expPracticeName2 = "Future Affiliation Parent Six - TX State"
    * def expPracticeState2 = "TX"
    * def expPracticeSpecialty2 = "Neuro Oncology"
    * def expPracticeName3 = "Mixed Affiliations SE Parent Six - CA State"
    * def expPracticeState3 = "CA"
    * def expPracticeSpecialty3 = "Dermatology"
    * def expPracticeSpecialty4 = "Imaging"
    * match tinPopUp contains expPracticeName1
    * match tinPopUp contains expPracticeState1
    * match tinPopUp contains expPracticeNetwork1
    * match tinPopUp contains expPracticeSpecialty1
    * match tinPopUp contains expPracticeName2
    * match tinPopUp contains expPracticeState2
    * match tinPopUp contains expPracticeSpecialty2
    * match tinPopUp contains expPracticeName3
    * match tinPopUp contains expPracticeState3
    * match tinPopUp contains expPracticeSpecialty3
    * match tinPopUp contains expPracticeSpecialty4
    * Ele(span.txt,'×').click()

    # Open and validate the Manager pop up
    * def mgrs = locateAll("div [data-bs-toggle='popover']")
    * mgrs[0].click().delay(2000)
    * def expMgrPhone = '1234567890' + " (" + mgrPhExt + ")"
    * def expMgrFax = mgrFax
    * def expMgrEmail = 'adoe@anyemail.com'
    * def mgrPopUp = text("div [class='popover-body']")
    * match mgrPopUp contains 'Phone: ' + expMgrPhone
    * match mgrPopUp contains 'Fax:' + expMgrFax
    * match mgrPopUp contains 'Email:' + expMgrEmail
    * mgrs[0].click()