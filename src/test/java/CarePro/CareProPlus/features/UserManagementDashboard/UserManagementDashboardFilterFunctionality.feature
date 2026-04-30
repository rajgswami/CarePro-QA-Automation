@UserManagementDashboard @CareProPlus
Feature: User Management Dashboard filter validations - all columns

Background: Create a new user to who's data will be used to validate all column filters

    * def getEmail = callonce read('classpath:CarePro/CareProPlus/features/UserManagementDashboard/UserManagementDashboardFilterSetup.feature')
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    * def email = getEmail.email
    

@TransactionalUi @UserManagementDashboard
Scenario Outline: Try Scenario Outlines    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

    # Sort the screen by Date/Time Requested
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")
    * click("th[data-title='DATE/TIME<br/>REQUESTED']")
        
    # Validate Is Equal To filtering option
    * waitFor("th[data-title='<ColumnName>'] a[class='k-grid-filter']").click()
    * click("select[data-bind='value: filters[0].operator']").delay(2000)
    * click("{li}<DropDownSelection>").delay(2000)
    * Ele(input.databind,'value:filters[0].value').input(<FilterCriteria>)
    * mouse("button[class='k-button k-primary']").click()
    * delay(2000)
    * screenshot()
    * def filteredRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * if(<ValidationLocator> <ValidationOperator> <ValidationData>) karate.fail("<DropDownSelection> <ColumnName> filter did not work")
    

    # Input for parameterized execution
    Examples:
    |ColumnName        |DropDownSelection|FilterCriteria  |ValidationLocator|ValidationOperator|ValidationData|
    |NAME              |Is equal to      |'John Smith'    |filteredRow[0]   |!=                |'John Smith'
    |NAME              |Is not equal to  |'John Smith'    |filteredRow[0]   |==                |'John Smith'
    |NAME              |Starts with		 |'John'          |filteredRow[0]   |!=                |'John Smith'
    |NAME              |Contains         |'John'          |filteredRow[0]   |!=                |'John Smith'
    |NAME              |Does not contain |'Smith'         |filteredRow[0]   |==                |'John Smith'
    |NAME              |Ends with        |'ith'           |filteredRow[0]   |!=                |'John Smith'
    |EMAIL             |Is equal to      |email    		  |filteredRow[1]   |!=                |email
    |EMAIL             |Is not equal to  |email    		  |filteredRow[1]   |==                |email
    |EMAIL             |Starts with		 |'jsmith'        |filteredRow[1]   |!=                |email
    |EMAIL             |Contains         |'smith'         |filteredRow[1]   |!=                |email
    |EMAIL             |Does not contain |'Smith'         |filteredRow[1]   |==                |email
    |EMAIL             |Ends with        |'noemail.com'   |filteredRow[1]   |!=                |email
    |TIN               |Is equal to      |'05-1020246'    |filteredRow[2]   |!=                |'05-1020246'
    |TIN               |Is not equal to  |'05-1020246'    |filteredRow[2]   |==                |'05-1020246'
    |TIN               |Starts with		 |'05-10'         |filteredRow[2]   |!=                |'05-1020246'
    |TIN               |Contains         |'2024'          |filteredRow[2]   |!=                |'05-1020246'
    |TIN               |Does not contain |'2024'          |filteredRow[2]   |==                |'05-1020246'
    |TIN               |Ends with        |'246'           |filteredRow[2]   |!=                |'05-1020246'
    |STATES            |Is equal to      |'CA, TX, IN'    |filteredRow[3]   |!=                |'CA, TX, IN'
    |STATES            |Is not equal to  |'CA, TX, IN'    |filteredRow[3]   |==                |'CA, TX, IN'
    |STATES            |Starts with		 |'CA'            |filteredRow[3]   |!=                |'CA, TX, IN'
    |STATES            |Contains         |'TX'            |filteredRow[3]   |!=                |'CA, TX, IN'
    |STATES            |Does not contain |'IN'            |filteredRow[3]   |==                |'CA, TX, IN'
    |STATES            |Ends with        |'N'             |filteredRow[3]   |!=                |'CA, TX, IN'
    |PRACTICE<br/>NAME |Is equal to      |'SE Parent Six' |filteredRow[4]   |!=                |'SE Parent Six'
    |PRACTICE<br/>NAME |Is not equal to  |'SE Parent Six' |filteredRow[4]   |==                |'SE Parent Six'
    |PRACTICE<br/>NAME |Starts with		 |'SE'            |filteredRow[4]   |!=                |'SE Parent Six'
    |PRACTICE<br/>NAME |Contains         |'Parent'        |filteredRow[4]   |!=                |'SE Parent Six'
    |PRACTICE<br/>NAME |Does not contain |'Parent'        |filteredRow[4]   |==                |'SE Parent Six'
    |PRACTICE<br/>NAME |Ends with        |'Six'           |filteredRow[4]   |!=                |'SE Parent Six'   