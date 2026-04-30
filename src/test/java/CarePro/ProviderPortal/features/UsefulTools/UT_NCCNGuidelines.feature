@ProviderPortal @PPNCCNGuidelines
Feature: NCCN Gudelines: Validate NCCN Guidelines tab contents 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@PPNCCNGuidelines @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: NCCNGuidelines: UI Content Validation as per - <UserType>
   
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # Go to useful tools and NCCN guideliens tab 
    * Ele(a.txt,'Useful Tools').waitFor().click()
    * Ele(a.txt,'NCCN Guidelines').waitFor().click().delay(3000)
    * if(!Ele(td.txt,'NCCN Information')) karate.fail("NCCN GUidelines Info Tab Not Displayed")
    * if(!Ele(span.txt,'For your convenience, free access to the NCCN Guidelines®, the most comprehensive and most frequently updated clinical practice guidelines for cancer care, is available by')) karate.fail("For Your Convinience Info Not Displayed")

    # Go to NCCN Guidelines website 
    * Ele(a.txt,'clicking here.').waitFor().click()
    * switchPage('https://www.nccn.org/guidelines/category_1')
    * if(!Ele(a.txt,'Home')) karate.fail("NCCN Website Not Working")
    * if(!Ele(li.txt,'Treatment by Cancer Type')) karate.fail("NCCN Website Not Working")
    
    # Go to NCCN Product Subscription Catalog page
    * switchPage(appUrl +'Help/GetNccnInfo')
    * Ele(a.txt,'Click here to purchase a subscription.').waitFor().click()
    * switchPage('https://www.nccn.org/home/store/Products/Catalog.aspx')
    * if(!Ele(a.txt,'Login')) karate.fail("NCCN Subscription Page Login Label Not Available")
    # * if(!Ele(a.txt,'usersupport@nccn.org')) karate.fail("NCCN Subscription Page Not Working")
    * print "PP Useful Tools NCCN Guidelines Information Validation Done for " + <UserType>

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                    |PassWord                    |UserType               |
    |VAR.OfficeManagerUserName   |VAR.OfficeManagerPassword   |"Office Manager User"  |
    |VAR.ProviderUserName        |VAR.ProviderPassword        |"Provider User"        |
    |VAR.PCPProviderUserName     |VAR.PCPProviderPassword     |"PCP Provider User"    |
   