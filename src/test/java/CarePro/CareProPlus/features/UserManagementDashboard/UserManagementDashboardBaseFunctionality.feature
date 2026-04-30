@UserManagementDashboard @CareProPlus
Feature: Validate the base functionality of the User Management Dashbaord

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@ProductionSmokeTest @UserManagementDashboard
Scenario: User Management Dashboard displays all expected columns of data
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
        
    # Confirm all columns exist
    * if(!Ele(th.data_title,'NAME',"isExists")) karate.fail("NAME Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'EMAIL',"isExists")) karate.fail("EMAIL Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'TIN',"isExists")) karate.fail("TIN Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'STATES',"isExists")) karate.fail("STATES Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'PRACTICE<br/>NAME',"isExists")) karate.fail("PRACTICE NAME Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'PHONE/FAX<br/>NUMBER',"isExists")) karate.fail("PHONE/FAX NUMBER Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'SPECIALTY',"isExists")) karate.fail("SPECIALTY Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'MANAGER',"isExists")) karate.fail("MANAGER Column is not showing on the dashboard")
    * if(!Ele(th.data_title,'DATE/TIME<br/>REQUESTED',"isExists")) karate.fail("DATE/TIME REQUESTED Column is not showing on the dashboard")



    
@ProductionSmokeTest @UserManagementDashboard
Scenario: User Management Dashboard pagination works as expected
    
    # Call the query file
    * call read 'classpath:CarePro/CareProPlus/testData/UserManagementDashboardQueries.json'
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}

    # Scroll to the page numbers and click on Page 2
    * Ele(a.txt,'2').scroll().click()
    * if(!Ele(span.partTxt,'16 - 30',"isExists")) karate.fail("Switching to Page 2 did not work")

    # Scroll to the page numbers and click on Page 3
    * Ele(a.txt,'3').scroll().click()
    * if(!Ele(span.partTxt,'31 - 45',"isExists")) karate.fail("Switching to Page 3 did not work")

    # Scroll to the page numbers and click on Page 6
    * Ele(a.txt,'6').scroll().click()
    * if(!Ele(span.partTxt,'76 - 90',"isExists")) karate.fail("Switching to Page 6 did not work")

    # Reload the page to start back at 15 items per page default
    * reload()
    * delay(2000)
    * if(!Ele(span.partTxt,'1 - 15',"isExists")) karate.fail("Page Reload did not work")

    # Scroll to the page numbers and click on next page button
    * Ele(span.txt,'arrow-e').scroll().click()
    * if(!Ele(span.partTxt,'16 - 30',"isExists")) karate.fail("Clicking the next page button did not work")

    # Scroll to the page numbers and click on previous page button
    * Ele(span.txt,'arrow-w').scroll().click()
    * if(!Ele(span.partTxt,'1 - 15',"isExists")) karate.fail("Clicking the previous page button did not work")

    # Scroll to the page numbers and click on last page button
    * string numberOfGuestRecords = db.readValue(get_total_number_of_guest_users)
    * Ele(span.txt,'seek-e').scroll().click()
    * def numItems = Ele(span.class,'k-pager-info k-label','getText')
    * match numItems contains numberOfGuestRecords

    # Scroll to the page numbers and click on first page button
    * Ele(span.txt,'seek-w').scroll().click()
    * if(!Ele(span.partTxt,'1 - 15',"isExists")) karate.fail("Clicking the first page button did not work")    
    
    
    

@ProductionSmokeTest @UserManagementDashboard
Scenario: User Management Dashboard Items Per Page drop down works as expected
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.UserManagementUMUser), password: #(VAR.UserManagementUMPassword)}
 
    # Scroll to the Items Per Page drop down and click on 50
    * Ele(span.class,'k-icon k-i-arrow-s').scroll().click()
    * Ele(li.txt,'50').click()
    * if(!Ele(span.partTxt,'1 - 50',"isExists")) karate.fail("Switching to 50 items per page did not work")
    * def getCheckBoxes = locateAll("input[name='chkSelect']")
    * if(getCheckBoxes.length != 50) karate.fail("There are not 50 items displayed on the page")

    # Reload the page to start back at 15 items per page default
    * reload()
    * delay(2000)
    * if(!Ele(span.partTxt,'1 - 15',"isExists")) karate.fail("Page Reload did not work")
    * def getCheckBoxes = locateAll("input[name='chkSelect']")
    * if(getCheckBoxes.length != 15) karate.fail("There are not 15 items displayed on the page")
    
    # Scroll to the Items Per Page drop down and click on 100
    * Ele(span.class,'k-icon k-i-arrow-s').scroll().click()
    * Ele(li.txt,'100').click()
    * if(!Ele(span.partTxt,'1 - 100',"isExists")) karate.fail("Switching to 100 items per page did not work")
    * def getCheckBoxes = locateAll("input[name='chkSelect']")
    * if(getCheckBoxes.length != 100) karate.fail("There are not 100 items displayed on the page")