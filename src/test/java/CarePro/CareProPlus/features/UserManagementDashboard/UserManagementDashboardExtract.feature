@UserManagementDashboard @CareProPlus
Feature: Excel extract is available on the User Management dashboard
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@UserManagementDashboard
Scenario: Validate Download Extract on User Management Portal
   
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
  
    # Validate Download section label and help text. 
    * if(!Ele(button.txt,'Export to Excel',"isExists")) karate.fail("Excel Export is not displayed")
    
    # Download the CSV file.
    * Ele(button.txt,'Export to Excel').waitFor().click().delay(5000)

   