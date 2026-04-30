@ProviderPortal @PPDownloadCSV
Feature: Download CSV: Validate download CSV on Home Page. 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@PPDownloadCSV  @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: Validate Download CSV on Provider Portal for Office Manager/ Provider / PCP Provider users - <UserType>
   
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # Go to Home Page
    * Ele(a.txt,'Home').waitFor().click().scroll()
   
    # Validate Download section label and help text. 
    * if(!Ele(h2.txt,'Download Data',"isExists")) karate.fail("Download data section is not displayed")
    * if(!Ele(p.txt,'Evolent is not liable for the accuracy of the downloaded information once it leaves the system. For the most recent information, please refer to the data in the Evolent Portal.',"isExists")) karate.fail("Download CSV help text is not displayed.")
    
    # Download the CSV file.
    * Ele(button.id,'btnDownload').waitFor().click().delay(5000)
    * print "PP Home Page Download CSV file Validated for " + <UserType>

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                    |PassWord                    |UserType               |
    |VAR.OfficeManagerUserName   |VAR.OfficeManagerPassword   |"Office Manager User"  |
    |VAR.ProviderUserName        |VAR.ProviderPassword        |"Provider User"        |
    |VAR.PCPProviderUserName     |VAR.PCPProviderPassword     |"PCP Provider User"    |
   