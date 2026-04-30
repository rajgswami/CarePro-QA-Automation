@UserManagementDashboard @CareProPlus
Feature: Validate the filter functionality of the User Management Dashbaord

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

@ProductionSmokeTest @UserManagementDashboard
Scenario Outline: Columns Name, Email, TIN, State, & Practice Name have 2 layered filtering capability
    
    # Confirm filtering options exist for column NAME
    * click("th[data-title='<ColumnName>'] a[class='k-grid-filter']")
    * click("select[data-bind='value: filters[0].operator']")
    * screenshot()
    * if(!exists("select[data-bind='value: filters[0].operator'] option[value = 'eq']")) karate.fail("The <ColumnName> filter does not have IS EQUAL TO in the first filter set")
    * if(!exists("select[data-bind='value: filters[0].operator'] option[value = 'neq']")) karate.fail("The <ColumnName> filter does not have IS NOT EQUAL TO in the first filter set")
    * if(!exists("select[data-bind='value: filters[0].operator'] option[value = 'startswith']")) karate.fail("The <ColumnName> filter does not have STARTS WITH in the first filter set")
    * if(!exists("select[data-bind='value: filters[0].operator'] option[value = 'contains']")) karate.fail("The <ColumnName> filter does not have CONTAINS in the first filter set")
    * if(!exists("select[data-bind='value: filters[0].operator'] option[value = 'doesnotcontain']")) karate.fail("The <ColumnName> filter does not have DOES NOT CONTAIN in the first filter set")
    * if(!exists("select[data-bind='value: filters[0].operator'] option[value = 'endswith']")) karate.fail("The <ColumnName> filter does not have ENDS WITH in the first filter set")
    * click("select[data-bind='value: filters[0].operator'] option[value = 'eq']")

    * click('{option}And')
    * screenshot()
    * if(!exists("select[data-bind='value: logic'] option[value = 'and']")) karate.fail("The <ColumnName> filter does not have AND operator in the filter")
    * if(!exists("select[data-bind='value: logic'] option[value = 'or']")) karate.fail("The <ColumnName> filter does not have OR operator in the filter")
    * click('{option}And')

    * click("select[data-bind='value: filters[1].operator']")
    * screenshot()
    * if(!exists("select[data-bind='value: filters[1].operator'] option[value = 'eq']")) karate.fail("The <ColumnName> filter does not have IS EQUAL TO in the second filter set")
    * if(!exists("select[data-bind='value: filters[1].operator'] option[value = 'neq']")) karate.fail("The <ColumnName> filter does not have IS NOT EQUAL TO in the second filter set")
    * if(!exists("select[data-bind='value: filters[1].operator'] option[value = 'startswith']")) karate.fail("The <ColumnName> filter does not have STARTS WITH in the second filter set")
    * if(!exists("select[data-bind='value: filters[1].operator'] option[value = 'contains']")) karate.fail("The <ColumnName> filter does not have CONTAINS in the second filter set")
    * if(!exists("select[data-bind='value: filters[1].operator'] option[value = 'doesnotcontain']")) karate.fail("The <ColumnName> filter does not have DOES NOT CONTAIN in the second filter set")
    * if(!exists("select[data-bind='value: filters[1].operator'] option[value = 'endswith']")) karate.fail("The <ColumnName> filter does not have ENDS WITH in the second filter set")
    
    Examples: 
    |ColumnName        |
    |NAME              |
    |EMAIL             |
    |TIN               |
    |STATES            |
    |PRACTICE<br/>NAME |