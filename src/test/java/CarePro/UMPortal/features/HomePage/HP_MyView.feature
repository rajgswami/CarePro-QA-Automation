@UMPortal
Feature: UM Home Page My View Page

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMHomePageMyView @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: UM Home Page My View Page as per - <UserType>
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_cardiology_pendreview_auth_creation)
    # Login to Carepro application with IC user
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}
    
    # Verify Select RFI Check Box & no. of records
    * Ele(input.value,'RFI').waitFor().click()
    * delay(300)

    # Verify Deselect RFI Check Box
    * Ele(input.value,'RFI').waitFor().click()  

    # Verify Coloumn Name on My View Page
    * if(!Ele(a.partTxt,'EVOLENT')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.partTxt,'PATIENT')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(span.txt,'MEMO')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.partTxt,'REQUEST/RFI')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.txt,'NETWORK')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.txt,'TSD')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.partTxt,'ENTERED')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.txt,'TIME')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.txt,'TIER /')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(a.txt,'DISEASE /')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(span.txt,'RFI')) karate.fail("My View Info Tab Not Displayed")

    # Verify buttons First page, Last page, Previous Page, Next page buttons
    * if(!Ele(span.txt,'seek-w')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(span.txt,'arrow-w')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(span.txt,'arrow-e')) karate.fail("My View Info Tab Not Displayed")
    * if(!Ele(span.txt,'seek-e')) karate.fail("My View Info Tab Not Displayed")

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # Validating no of records on My view page
    * def totalRecords = Ele(span.class,'k-pager-info k-label').getText()
    
    # UM Remove PCP County Field from Patient Eligibility Tab
    # Search for member ID on Patient Eligibility Tab
    * Ele(a.txt,'Search').waitFor().click()
    * Ele(input.id,'memberId').input(getauthcreationdata.MemberId)
    * Ele(button.txt,'SEARCH').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(button.txt,'ELIGIBILITY').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')

    # Verify County Field is not displayed on Patient Active Eligibility Tab
    * if(Ele(span.txt,'County : ','isExists')) karate.fail("County Field is displayed on Patient Eligibility Tab")

    # verify County Field is not displayed on Patient All Eligibility Tab
    * Ele(label.partClass,'eligibilityTab').waitFor().click()
    * if(Ele(span.txt,'County : ','isExists')) karate.fail("County Field is displayed on Patient Eligibility Tab")
    * print "UM Home Page My View UI Validation Completed for: "+ UserType
    
    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                 |PassWord                   |UserType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
    |VAR.PharmacyUser         |VAR.PharmacyPassword       |"Pharmacy Reviewer user"   |