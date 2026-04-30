@PPUsefulInfo
Feature: Useful Information: Validate Useful information tab contents 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    



@PPUsefulInfo @ProviderPortal @NoTouch @ProdSmoke @PTESmoke
Scenario Outline: Useful Information Page Content Validation as per - <UserType>
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}

    # go to useful tools and useful info page 
    * Ele(a.txt,'Useful Tools').waitFor().click()
    * Ele(a.txt,'Useful Info').waitFor().click().delay(3000)
    * match Ele(div.class,'nchPortalTitleContainer1bold','getText') contains "Information"
    * match Ele(div.class,'nchPortalTitleContainer1bold','getText') contains "Useful"

    # Select Network 
    * selectOption(select.id,'networkSelect',"{}"+<Network>)
    * delay(5000)

    # environment wise data is different handling via below 
    * def validateusefulinfo = 
    """
       function()
       { 
          if(env == 'qa')
           {
            Ele(tr.class,'searchSelectRow').waitFor().click().delay(5000)            
            Ele(a.txt,'DEMO').waitFor().click().delay(15000)   
            switchPage('https://player.vimeo.com/video/289134085')
            delay(5000)
            // if(!Ele(span.txt,'AST Demo',"isExists")) karate.fail("AST Demo Video Not Displayed")
            switchPage(appUrl +'UsefulTools/UsefulInfo')
           
           }
          else  if(env == 'prod' || env == 'pte')
           {
            Ele(tr.class,'searchSelectRow').waitFor().click().delay(10000)            
            if(!Ele(li.txt,'NCCN',"isExists")) karate.fail("NCCN Label Not Displayed")
            Ele(a.txt,'www.nccn.org').waitFor().click().delay(10000) 
            switchPage('https://www.nccn.org/')
            if(!Ele(a.txt,'Login',"isExists")) karate.fail("nccn.org portal login option not displayed")
            switchPage(appUrl +'UsefulTools/UsefulInfo')
            Ele(a.txt,'www.goldstandard.com').waitFor().click().delay(10000) 
            switchPage('https://www.elsevier.com/solutions/drug-information')
            switchPage(appUrl +'UsefulTools/UsefulInfo')
            Ele(a.txt,'www.ahfsdruginformation.com').waitFor().click().delay(10000) 
            switchPage('https://www.ahfsdruginformation.com/')
            switchPage(appUrl +'UsefulTools/UsefulInfo')

            
           }

       }
    """
   *  call validateusefulinfo
     

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                  |PassWord                  |UserType            | Network                 |
    |VAR.OfficeManagerUserName |VAR.OfficeManagerPassword |"OfficeManager User"| "HUMANA RHODE ISLAND"   |
    |VAR.ProviderUserName      |VAR.ProviderPassword      |"Provider User"     | "HUMANA TENNESSEE"      |
    |VAR.PCPProviderUserName   |VAR.PCPProviderPassword   |"PCPProvider User"  |  "AETNA RISK FLORIDA"|   

   