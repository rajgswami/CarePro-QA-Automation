@ProviderPortal @PPAboutNCH
Feature: About Evolent : Validate link navigation. 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@PPAboutEvolent  @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: Validate About Evolent link at footer on Provider Portal for Office Manager/ Provider / PCP Provider users - <UserType>
   
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # Go to Home Page
    * Ele(a.txt,'Home').waitFor().click().scroll()
   
    # Validate Footer section. 
    * if(!Ele(a.txt,'About Evolent',"isExists")) karate.fail("Footer About Evolent is not displayed")
    * Ele(a.txt,'About Evolent').waitFor().click().delay(6000)
    
    # Validate About NCH web page 
    * switchPage('https://www.evolent.com/')
    * if(!Ele(a.txt,'Provider Log-in','isExists')) karate.fail("Provider Login link is not available")
    * if(!Ele(a.txt,'Contact Us','isExists')) karate.fail("ContactUs link is not available")
    * if(!Ele(a.txt,'Solutions','isExists')) karate.fail("Solutions link is not available")
    * print "PP About Evolent link Validation Done for " + <UserType>

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                    |PassWord                    |UserType               |
    |VAR.OfficeManagerUserName   |VAR.OfficeManagerPassword   |"Office Manager User"  |
    |VAR.ProviderUserName        |VAR.ProviderPassword        |"Provider User"        |
    |VAR.PCPProviderUserName     |VAR.PCPProviderPassword     |"PCP Provider User"    |
   