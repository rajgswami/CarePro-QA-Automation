@ProviderPortal @PPUsefulDocuments
Feature: Useful Documents: Validate Useful Documents tab contents 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@PPUsefulDocuments @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: Useful Documents Page Content Validation as per - <UserType>
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # go to useful tools and useful documents page 
    * Ele(a.txt,'Useful Tools').waitFor().click()
    * Ele(a.txt,'Useful Documents').waitFor().click().delay(3000)
    * match Ele(div.class,'nchPortalTitleContainer1bold','getText') contains "Documents"
    * match Ele(div.class,'nchPortalTitleContainer1bold','getText') contains "Useful"

    # Select Network 
    * selectOption(select.id,'networkSelect',"{}"+<Network>)
     
    # Go to the Demo link 
    * Ele(div.partTxt,'Clinical Data Elements').waitFor().click()    
    * delay(15000)
    * if(!Ele(div.id,'main',"isExists")) karate.fail("Document Not Downloaded Crash Error Displayed")
    * print "PP Useful Documents Page Auth Status Tracker Quick Reference Guide Document Downloaded for User " + <UserType>

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                  |PassWord                  |UserType            | Network                    |
    |VAR.OfficeManagerUserName |VAR.OfficeManagerPassword |"OfficeManager User"| "AMBETTER OF ILLINOIS"     |
    |VAR.ProviderUserName      |VAR.ProviderPassword      |"Provider User"     | "AETNA RISK FLORIDA"       |
    |VAR.PCPProviderUserName   |VAR.PCPProviderPassword   |"PCPProvider User"  |  "HUMANA FLORIDA"          |
   