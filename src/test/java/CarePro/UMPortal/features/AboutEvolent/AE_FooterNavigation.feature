@UMPortal
Feature: UM Portal Footer About Evolent link validation and navigation check for all UM users

Background: Iniatial setup before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMPortalFooterNavigation @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: UM Portal Footer About Evolent link validation and navigation check as per - <UserType>

    # Login to Carepro application 
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # Click on Search Page
    * Ele(a.txt,'Search').waitFor().click().delay(3000)
    * if(!Ele(input.id,'lastName','isExists')) karate.fail("Search page not available")
    
    # Validate and click on Footer link
    * if(!Ele(a.txt,'About Evolent','isExists')) karate.fail("About Evolent Footer is not displayed")
    * Ele(a.txt,'About Evolent').waitFor().click().delay(5000)

    # Navigate to New Century Health website and validate the Provider login link and Payer Solutions is available
    * switchPage('https://www.evolent.com/')
    * if(!Ele(a.txt,'Provider Log-in','isExists')) karate.fail("Provider Login link is not available")
    * if(!Ele(a.txt,'Contact Us','isExists')) karate.fail("ContactUs link is not available")
    * if(!Ele(a.txt,'Solutions','isExists')) karate.fail("Solutions link is not available")
    * print "UM About Evolent link Validation Done for " + <UserType>

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                 |PassWord                   |UserType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
    |VAR.PharmacyUser         |VAR.PharmacyPassword       |"Pharmacy Reviewer user"   |