@PPHomePage
Feature: Provider Portal Home Page Message Section

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPHomePageMessageSection  @NoTouch @ProdSmoke @PTESmoke @ProviderPortal
Scenario Outline: Provider Portal Home Page Advance Search - <UserType>

    # Login to Carepro application with Portal users
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}
    
    # Click on Home Icon to open Home Page and perform collapse
    * Ele(a.txt,'Home').waitFor().scroll().click().delay(300)
    * Ele(span.partClass,'ui-accordion-header-icon ui-icon ui-icon-triangle-1-s').waitFor().click().delay(400)

    # Verify Message Section Fields by again expanding the section
    * Ele(span.partClass,'ui-accordion-header-icon ui-icon ui-icon-triangle-1-e').waitFor().click().delay(5000)

    # environment wise data is different handling via below 
    * def validatehomepagemessage = 
    """
    function()
    { 
      if(env == 'qa')
       {
         if(!Ele(h3.txt,'Message',"isExists")) karate.fail("Home Page Message Section not displayed")
         if(!Ele(h3.partClass,'ui-corner-top',"isExists")) karate.fail("Message Section Not in Default Expanded State")
         Ele(h3.txt,'Message').waitFor().click().delay(3000)
         if(!Ele(h3.partClass,'ui-corner-all',"isExists")) karate.fail("Message Section Not getting Collapsed")      
         Ele(h3.txt,'Message').waitFor().click().delay(3000) 
         if(!Ele(h3.partClass,'ui-corner-top',"isExists")) karate.fail("Message Section Not getting Expanded")
         if(!Ele(u.txt,'Weekend Submission',"isExists")) karate.fail("Weekend Submission link not displayed")
         if(!Ele(u.txt,'HOPA Statement',"isExists")) karate.fail("HOPA Statement link not displayed")
         Ele(u.txt,'Attaching Clinical Documentation recorded training video').waitFor().click()
         Ele(u.txt,'Weekend Submission').waitFor().click().delay(5000)
         switchPage(appUrl +'ExternalContent/Weekend%20Submissons-%20Provider%20Alert.pdf')
         switchPage(appUrl +'Home/ProviderHome/Home')
         Ele(u.txt,'HOPA Statement').waitFor().click().delay(5000)
         switchPage(appUrl +'ExternalContent/HOPA.pdf')
         switchPage(appUrl +'Home/ProviderHome/Home')
         Ele(a.txt,'Humana').waitFor().click().delay(5000)
         switchPage(appUrl +'ExternalContent/HumanaDeclarations.pdf')
         switchPage(appUrl +'Home/ProviderHome/Home')
         Ele(span.partClass,'ui-icon-triangle-1-s').waitFor().click()      
       }
       else  if(env == 'prod' || env == 'pte')
       {
         if(!Ele(h3.txt,'Message',"isExists")) karate.fail("Home Page Message Section not displayed")
         if(!Ele(h3.partClass,'ui-corner-top',"isExists")) karate.fail("Message Section Not in Default Expanded State")
         Ele(h3.txt,'Message').waitFor().click().delay(3000)
         if(!Ele(h3.partClass,'ui-corner-all',"isExists")) karate.fail("Message Section Not getting Collapsed")      
         Ele(h3.txt,'Message').waitFor().click().delay(3000) 
         if(!Ele(h3.partClass,'ui-corner-top',"isExists")) karate.fail("Message Section Not getting Expanded")
         
       }

    }
    """
    *  call validatehomepagemessage

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                    |PassWord                     |UserType              |
    |VAR.OfficeManagerUserName   |VAR.OfficeManagerPassword    |"Office Manager User" |
    |VAR.ProviderUserName        |VAR.ProviderPassword         |"Provider User"       |
    |VAR.PCPProviderUserName     |VAR.PCPProviderPassword      |"PCP Provider User"   |