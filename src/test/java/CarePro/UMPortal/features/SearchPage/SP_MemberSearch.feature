@develop @MemberSearch
Feature: Search: Member Search scenarios

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
        
    
@develop @MemberSearch
Scenario: Search: Member Search scenarios
    
     
    # * def getauthcreationdata = db.readRow(get_surgoncpendreview_auth_creation_data)
 
    # Login to provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser1), password: #(VAR.intakeUMPassword1)}

    # Click on Search
    * Ele(a.txt,'Search').waitFor().click()

    # 1. Verify that member search consists of 'Search By' fields such as Last name, First name, Date of Birth, Member ID and  Evolent number
    * if(!Ele(input.id,'lastName',"isExists")) karate.fail("Last Name field is not displayed")
    * if(!Ele(input.id,'firstName',"isExists")) karate.fail("First Name field is not displayed")
    * if(!Ele(input.id,'dtDob',"isExists")) karate.fail("Date Of Birth field is not available")
    * if(!Ele(input.id,'memberId',"isExists")) karate.fail("Member Id field is not displayed")
    * if(!Ele(input.id,'nchNumber',"isExists")) karate.fail("Evolent Number field is not displayed")
    
    # 2. Verify that member search consists of 'Filter By' fields such as Specialty, Network and Location
    * if(!Ele(select.id,'Specialties',"isExists")) karate.fail("Specialty drop down not displayed")
    * if(!Ele(select.id,'Networks',"isExists")) karate.fail("Netwotk drop down is not displayed")
    * if(!Ele(select.id,'Locations',"isExists")) karate.fail("Location drop down is not displayed")

    # 6. Verify member search using first name and last name without DOB
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'lastName').input("Two")
    * Ele(input.id,'firstName').input("Prashant Countycare")
    * Ele(button.txt,'SEARCH').click()
    * Ele(button.id,'btnEligibility').waitFor().click()
    * Ele(div.txt,'Prashant Countycare Two').click()

    # 10. Verify that Eligibility and Authorization button should be displayed in action column for all searched result
    * if(!Ele(button.id,'btnEligibility',"isExists")) karate.fail("Eligibility Button is not displayed")
    * if(!Ele(button.id,'btnPatientAuth',"isExists")) karate.fail("Auth Button is not displayed")

    # 5. Click on clear button and clear the results
    * Ele(button.txt,'CLEAR').waitFor().click()

    # 7. Verify member search using first name and last name with DOB
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'lastName').input("Two")
    * Ele(input.id,'firstName').input("Prashant Countycare")
    * Ele(input.id,'dtDob').input("7/2/1977")
    * Ele(button.txt,'SEARCH').click()
    * Ele(button.id,'btnEligibility').waitFor().click()
    * Ele(div.txt,'Prashant Countycare Two').click()

    # Click on clear button and clear the results
    * Ele(button.txt,'CLEAR').waitFor().click()

    # 8. Verify member search using Member ID
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'memberId').input("PC123402")
    * Ele(button.txt,'SEARCH').click()
    * Ele(button.id,'btnEligibility').waitFor().click()
    * Ele(div.txt,'Prashant Countycare Two').click()

    # Click on clear button and clear the results
    * Ele(button.txt,'CLEAR').waitFor().click()
    
    # 11. Verify the member eligibility section when member is  eligible
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'memberId').input("PC123402")
    * Ele(button.txt,'SEARCH').click()
    * Ele(button.id,'btnEligibility').waitFor().click()
    * Ele(div.txt,'Prashant Countycare Two').click()
    * if(!Ele(label.txt,'Active',"isExists")) karate.fail("Active tab is not displayed for active member")
    * if(!Ele(label.txt,'All',"isExists")) karate.fail("All tab is not displayed for active member")  
    * if(!Ele(h2.txt,'Member Notes History',"isExists")) karate.fail("Member Notes History section not displayed")
    * if(!Ele(h2.txt,'Create New Note',"isExists")) karate.fail("Create New Note section not displayed")
    * if(!Ele(h2.txt,'Member Faxes',"isExists")) karate.fail("Member Faxes section not displayed")
    * if(!Ele(h2.txt,'Member Emails',"isExists")) karate.fail("Member Emails section not displayed")

    # 15/13. Verify that user can create a member notes using comment option
    * Ele(input.value,'Comment').waitFor().click()
    * Ele(input.id,'txtNoteSubject').input("This is comment subject line - Automation "+dateTime.subtractDayCurrentDate(0))
    * Ele(input.id,'txtNoteDescription').input("This is comment description line - Automation "+dateTime.subtractDayCurrentDate(0))
    * Ele(button.id,'btnSaveNote').click()
    * delay(2000)
    
    
    # 16/17. Verify that user can create a member notes using phone option
    * Ele(input.value,'Phone').waitFor().click()
    * Ele(input.id,'txtNoteSubject').input("This is phone subject line - Automation "+dateTime.subtractDayCurrentDate(0))
    * Ele(input.id,'txtNoteDescription').input("This is phone description line - Automation "+dateTime.subtractDayCurrentDate(0))
    * Ele(button.id,'btnSaveNote').click()