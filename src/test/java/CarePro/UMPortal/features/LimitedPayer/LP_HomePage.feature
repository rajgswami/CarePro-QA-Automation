@UMPortal
Feature: UM  Global user restriction  to limited payers logic- Home Page

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

    
@GlobalUserRestrictionLimitedPayer_Home
Scenario: Home Page: Verify Auth request with Member with Multiple plan eligibility and the 'Is US Access Restricted' flag set as Yes on termed eligibility    

    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
  
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@GlobalRestrictionAuthMultiplePlanEligibilityOneTermedYes') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with Limited payer restricted User
    * Ele(input.value,'Log On').waitFor().click()
    * retry(20,5000).waitFor("input[id = 'UserName']").input(VAR.intakeUMUser1 )
    * waitFor("input[id = 'Password']").input(VAR.intakeUMPassword1)
    * click("input[value='Log On']").delay(5000)
    * Ele(td.txt,'Intake Coordinator - For Limited Payers').click().delay(5000)

    # Validate All Dashboard for a member with Multiple plan (one active and one termed) eligibility and the Is US Access Restricted flag set as Yes on active eligibility SHOULD NOT be able to view the member in the dashboard
    * Ele(label.txt,"ALL").waitFor().click()
    * Ele(label.id,"filterByLabel").waitFor().click()
    * Ele(input.name,'Oncology').waitFor().click().delay(2000)
    * if(!Ele(span.id,'Oncology-dropdown-specialty','isExists')) karate.fail("Filter By Specialty Drop Down value label 'Oncology' Not Displayed")
    * Ele(input.id, 'search-tin-input').waitFor().input(getauthcreationdata.TIN + Key.TAB).delay(3000)
    * Ele(button.txt,'Filter').waitFor().click().delay(3000)

    # Sort the Entered Time on descending
    * def tblColEnteredTime = Ele(a.partTxt,'ENTERED',"locateAll")
    * def tblHeaderEnteredTimeDir = locateAll("th[data-title *='ENTERED']")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('asc')")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('desc')")
    * delay(3000)

    # Verify user is not able to view the auth request in the All dashboard
    * if(Ele(div.txt,'Arteta, Juan francisco',"isExists")) karate.fail("Limited payer is able to view member, Please check Globally restricted Flag in CRM for this member")
    * print "Globally restricted user cannot view the member in the All dashboard - PASS"
     
    # User will continue to My View and verify 
    * Ele(label.txt,"My View").waitFor().click()
    * if(Ele(div.txt,'Arteta, Juan francisco',"isExists")) karate.fail("Limited payer is able to view member, Please check Globally restricted Flag in CRM for this member")
    * print "Globally restricted user cannot view the member in the My View dashboard - PASS"



@GlobalUserRestrictionLimitedPayer_Home
Scenario: Home Page: Member with single plan eligibility and the Is US Access Restricted flag set as No     

    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
  
    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@GlobalRestrictionAuthMultiplePlanEligibilityOneActiveNo') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with Limited payer restricted User
    * Ele(input.value,'Log On').waitFor().click()
    * retry(20,5000).waitFor("input[id = 'UserName']").input(VAR.intakeUMUser1 )
    * waitFor("input[id = 'Password']").input(VAR.intakeUMPassword1)
    * click("input[value='Log On']").delay(5000)
    * Ele(td.txt,'Intake Coordinator - For Limited Payers').click().delay(5000)

    # Validate All Dashboard for a member with multiple plan eligibility (both active) and the Is US Access Restricted flag set as No
    * Ele(label.txt,"ALL").waitFor().click()
    * Ele(label.id,"filterByLabel").waitFor().click()
    * Ele(input.name,'Oncology').waitFor().click().delay(2000)
    * if(!Ele(span.id,'Oncology-dropdown-specialty','isExists')) karate.fail("Filter By Specialty Drop Down value label 'Oncology' Not Displayed")
    * Ele(input.id, 'search-tin-input').waitFor().input(getauthcreationdata.TIN + Key.TAB).delay(3000)
    * Ele(button.txt,'Filter').waitFor().click().delay(3000)

    # Sort the Entered Time on descending
    * def tblColEnteredTime = Ele(a.partTxt,'ENTERED',"locateAll")
    * def tblHeaderEnteredTimeDir = locateAll("th[data-title *='ENTERED']")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('asc')")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('desc')")
    * delay(3000)

    # Verify user is not able to view the auth request in the All dashboard
    * if(!Ele(div.txt,'Fajardo villan, Vernetta',"isExists")) karate.fail("Limited payer is NOT able to view member, Please check Globally restricted Flag in CRM for this member")
    * print "Globally restricted user can view the member in the All dashboard - PASS"
     
    # User will continue to My View and verify 
    * Ele(input.partClass,'allViewCheckBox').waitFor().click()
    * Ele(button.id,'workOnButton').waitFor().click().delay(3000)
    * Ele(label.txt,"My View").waitFor().click()
    * if(!Ele(div.txt,'Fajardo villan, Vernetta',"isExists")) karate.fail("Limited payer is NOT able to view member, Please check Globally restricted Flag in CRM for this member")
    * print "Globally restricted user can view the member in the My View dashboard - PASS"


@GlobalUserRestrictionLimitedPayer_Home
Scenario: Home Page: Verify Limited Access user cannot paste the URL for member that doesn't belong to Limited Payer and cannot display the member/auth details on the auth detail page

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Open Auth request details page for a member that doesn't belong to Limited Payer by searching the auth via auth number and click on the auth request link from search result to open the auth details page
    * def refNumber = 'AR3914938'
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Save URL to try to access the auth request directly after login with limited payer restricted user
    * switchPage(appUrl +'determination/request/detail')
    * def savedUrl = driver.url
    * print "Saved the auth request details page URL to try direct access later: "+ savedUrl 
    * switchPage(appUrl +'Determination/Search/Search')

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')
  
    # Login to UM Portal again with Limited payer restricted User
    * Ele(input.value,'Log On').waitFor().click()
    * retry(20,5000).waitFor("input[id = 'UserName']").input(VAR.intakeUMUser1 )
    * waitFor("input[id = 'Password']").input(VAR.intakeUMPassword1)
    * click("input[value='Log On']").delay(5000)
    * Ele(td.txt,'Intake Coordinator - For Limited Payers').click().delay(5000)

    # Paste copied URL to access the auth request details page directly and validate the user is not able to access the page
    * driver savedUrl
    * delay(5000)
    * if(!Ele(h2.txt,'403 - Forbidden: Access is denied.',"isExists")) karate.fail("Limited payer is able to access the auth request details page directly, Please check Globally restricted Flag in CRM for this member")
    * print "Globally restricted user is NOT able to access the auth request details page directly - PASS"





 





