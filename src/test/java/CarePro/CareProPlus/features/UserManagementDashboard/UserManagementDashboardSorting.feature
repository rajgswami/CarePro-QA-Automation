@UserManagementDashboard @CareProPlus
Feature: All columns of the User Management Dashbaord can be sorted Ascending and Descending

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    # Call the query file
    * call read 'classpath:CarePro/CareProPlus/testData/UserManagementDashboardQueries.json'
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}


@ProductionSmokeTest @UserManagementDashboard
Scenario Outline: User Management Dashboard all columns can be sorted
    
    # Click on the NAME Column to sort Ascending and Descending 
    * click("th[data-title='<ColumnName>']")
    * def ascQueryResult = db.readRows(<AscQuery>)
    * def expectedAsc = <AscQueryValue>
    * def actualAscRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualAscValue = <ActualAscValue>
    * if(expectedAsc != actualAscValue) karate.fail("Ascending <ColumnName> Column is not showing the expected value")
    
    * click("th[data-title='<ColumnName>']")
    * def descQueryResult = db.readRows(<DescQuery>)
    * def expectedDesc = <DescQueryValue>
    * def actualDescRow = scriptAll("td[style='word-wrap: break-word;']",'_.textContent')
    * def actualDescValue = <ActualDescValue>.trim()
    * if(expectedDesc != actualDescValue) karate.fail("Descending <ColumnName> Column is not showing the expected value")


    # Input for parameterized execution
    Examples:
    |ColumnName             |AscQuery  											      |AscQueryValue														       |ActualAscValue |DescQuery                                                 |DescQueryValue	                                                             |ActualDescValue |
	|NAME		            |get_guest_users_sorted_by_user_first_and_last_name_asc   |ascQueryResult[0].UserFirstName + ' '+ ascQueryResult[0].UserLastName       |actualAscRow[0]|get_guest_users_sorted_by_user_first_and_last_name_desc   |descQueryResult[0].UserFirstName + ' '+ descQueryResult[0].UserLastName       |actualDescRow[0]|
    |EMAIL                  |get_guest_users_sorted_by_user_email_asc	              |ascQueryResult[0].UserEmail                                                 |actualAscRow[1]|get_guest_users_sorted_by_user_email_desc                 |descQueryResult[0].UserEmail                                                  |actualDescRow[1]|
    |TIN                    |get_guest_users_sorted_by_tin_asc      	              |ascQueryResult[0].Tin                                                       |actualAscRow[2]|get_guest_users_sorted_by_tin_desc                        |descQueryResult[0].Tin                                                        |actualDescRow[2]|
    |STATES                 |get_guest_users_sorted_by_state_asc      	              |ascQueryResult[0].States                                                    |actualAscRow[3]|get_guest_users_sorted_by_state_desc                      |descQueryResult[0].States                                                     |actualDescRow[3]|
    |PRACTICE<br/>NAME      |get_guest_users_sorted_by_practice_name_asc              |ascQueryResult[0].Name                                                      |actualAscRow[4]|get_guest_users_sorted_by_practice_name_desc              |descQueryResult[0].Name                                                       |actualDescRow[4]|
    |PHONE/FAX<br/>NUMBER   |get_guest_users_sorted_by_user_phone_fax_number_asc      |ascQueryResult[0].UserPhone                                                 |actualAscRow[5]|get_guest_users_sorted_by_user_phone_fax_number_desc      |descQueryResult[0].UserPhone                                                  |actualDescRow[5]|
    |SPECIALTY              |get_guest_users_sorted_by_specialty_asc                  |ascQueryResult[0].Specialty                                                 |actualAscRow[6]|get_guest_users_sorted_by_specialty_desc                  |descQueryResult[0].Specialty                                                  |actualDescRow[6]|
    |MANAGER                |get_guest_users_sorted_by_manager_first_and_last_name_asc|ascQueryResult[0].ManagerFirstName + ' ' + ascQueryResult[0].ManagerLastName|actualAscRow[7]|get_guest_users_sorted_by_manager_first_and_last_name_desc|descQueryResult[0].ManagerFirstName + ' ' + descQueryResult[0].ManagerLastName|actualDescRow[7]|
    |DATE/TIME<br/>REQUESTED|get_guest_users_sorted_by_date_time_requested_asc        |ascQueryResult[0].UserEmail                                                 |actualAscRow[1]|get_guest_users_sorted_by_date_time_requested_desc        |descQueryResult[0].UserEmail                                                  |actualDescRow[1]|