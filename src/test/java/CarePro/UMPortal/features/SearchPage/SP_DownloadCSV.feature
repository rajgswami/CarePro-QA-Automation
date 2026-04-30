@UMDownloadCSV
Feature: Download CSV: Validate download CSV on Search Page. 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@UMPortal @NoTouch @UMDownloadCSV 
Scenario Outline: Validate Download CSV on UM Portal for Intake Coordinator/Clinical Reviewer /First Level Reviewer - <UserType>
   
    # Supply Data to the created scenario
    * def getactiveauthmemeberdata = db.readRow(get_common_active_auth_member_data)
 
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # Go to Search Page
    * Ele(a.txt,'Search').waitFor().click().scroll()

    # Enter Member ID and search for the member clear it and then enter auth to search
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'memberId').input(getactiveauthmemeberdata.MemberID)
    * Ele(button.txt,'SEARCH').click().delay(3000)
    * Ele(button.id,'btnPatientAuth').waitFor().click().delay(8000)
    * Ele(button.txt,'CLEAR').click()
    * Ele(input.id,'nchNumber').input(getactiveauthmemeberdata.AuthId)
    * Ele(button.txt,'SEARCH').click().delay(3000)
    * Ele(button.id,'btnPatientAuth').waitFor().click().delay(8000)
   
    # Validate Download section label and help text. 
    * if(!Ele(h2.txt,'Download',"isExists")) karate.fail("Download header is not displayed")
    * if(!Ele(p.txt,'For the most recent information, please refer to the data in the Evolent Portal',"isExists")) karate.fail("Download CSV help text is not displayed.")
    
    # Download the CSV file.
    * Ele(button.id,'btnDownload').waitFor().click().delay(2000)
    * waitUntil("div[id='divDownloadWait']","_.getAttribute('style').includes('display: none;')")
    * print "UM Search Page Download CSV file Validated for " + <UserType>
   
    # Logout and check it redirects to login page
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * Ele(li.txt,'Log Off').waitFor().click().delay(5000)
    * if(!Ele(label.txt,'User name',"isExists")) karate.fail("User is not loggedout")

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                 |PassWord                   |UserType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
    |VAR.PharmacyUser         |VAR.PharmacyPassword       |"Pharmacy Reviewer user"   |
   