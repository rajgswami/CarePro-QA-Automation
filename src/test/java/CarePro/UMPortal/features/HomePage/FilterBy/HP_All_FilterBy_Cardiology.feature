@develop  @parallel=false @UMFilterByFunctionality
Feature: UM Home Page - Filter By Functionality

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@ignore @FilterBy
Scenario: Filter By functionality validation
     # Go to Home Page > All > Filter By
    * Ele(li.partClass + " a","umportalhome").waitFor().click()
    * Ele(label.txt,"ALL").waitFor().click()
    * Ele(label.id,"filterByLabel").waitFor().click()
    # Select Cardiology from Filter By specialty drop Down and verify
    * Ele(input.name,'Cardiology').waitFor().click().delay(2000)
    * if(!Ele(span.id,'Cardiology-dropdown-specialty','isExists')) karate.fail("Filter By Specialty Drop Down value label 'Cardiology' Not Displayed")
    * Ele(button.txt,'Filter').waitFor().click().delay(3000)
    # Sort the Entered Time on descending
    * def tblColEnteredTime = Ele(a.partTxt,'ENTERED',"locateAll")
    * def tblHeaderEnteredTimeDir = locateAll("th[data-title *='ENTERED']")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('asc')")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('desc')")
    * delay(3000)
    # Get filter data from created cardiology auth
    * doubleClick("{^td}"+cardioAuthData.getauthcreationdata.NetworkName)
    * switchPage(appUrl +'determination/request/detail')
    # verify auth request number is correct which is created above
    * match Ele(span.partId,'authRequestId').getText().trim() == cardioAuthData.refNumber
    * def patientLob = text("//span[contains(text(),'LOB')]/following-sibling::span").trim()
    * def providerTin = text("//span[contains(text(),'TIN')]/../following-sibling::td/following-sibling::td/span").trim()
    * def hvaAlert = text("//td[contains(text(),'HVA:')]").split(': ')[1].trim()
    * switchPage(appUrl)
    # Verify filters dropdown values
    * if(!Ele(div.id,'Intake-Coordinator-dropdown-role','isExists')) karate.fail("Filter By User Role Drop Down value 'Intake Coordinator' Not Displayed")
    * if(!Ele(input.name,'Cardiac Catheterization and Interventional Cardiology','isExists')) karate.fail("Filter By Disease/Category Drop Down value 'Cardiac Catheterization and Interventional Cardiology' Not Displayed")
    * if(!Ele(input.name,'FL','isExists')) karate.fail("Filter By State Drop Down value 'FL' Not Displayed")
    * if(!Ele(input.name,cardioAuthData.getauthcreationdata.PayerName,'isExists')) karate.fail("Filter By Payer Drop Down value '" + cardioAuthData.getauthcreationdata.PayerName + "' Not Displayed")
    * Ele(input.placeholder,'Search Network').waitFor().input(cardioAuthData.getauthcreationdata.NetworkName + Key.TAB)
    * delay(5000)
    * if(!Ele(input.name,cardioAuthData.getauthcreationdata.NetworkName,'isExists')) karate.fail("Filter By Network Drop Down value '" + cardioAuthData.getauthcreationdata.NetworkName + "' Not Displayed")
    * if(!Ele(input.name,patientLob,'isExists')) karate.fail("Filter By HVA Alerts Drop Down value '" + patientLob + "' Not Displayed")
    * Ele(input.placeholder,'Search TIN').waitFor().input(providerTin + Key.TAB).delay(3000)
    * if(!Ele(span.id,'search-tin-input-label','isExists')) karate.fail("Filter By TIN input value '" + cardioAuthData.getauthcreationdata.NetworkName + "' Not Displayed")
    * if(!Ele(input.name,hvaAlert,'isExists')) karate.fail("Filter By HVA Alerts Drop Down value '" + hvaAlert + "' Not Displayed")

@UMHomePageFilterBy @FilterByCardio
Scenario: UM Home Page - Filter By Functionality for each user Role - Cardiology
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(cardioAuthData.refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : cardioAuthData.refNumber})})
    # Create Cardiology auth to verify Filter By functionality
    * def cardioAuthData = call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}
    # After auth creation, verify Filter By functionality on Home Page
    * call read('classpath:CarePro/UMPortal/features/HomePage/FilterBy/HP_All_FilterBy_Cardiology.feature@FilterBy')
    * print "UM Home Page - Filter By Functionality verified successfully for Intake Coordinator User Role"

    # Send auth to FLR user role and verify Filter By functionality
    * Ele(input.partClass,'allViewCheckBox').waitFor().click()
    * Ele(select.name,'HomeAllViewAssignTo').select('{}Send to FLR')
    * Ele(button.txt,'CONFIRM ASSIGNMENT').waitFor().click().delay(3000)
    # Login to UM Portal with FLR user
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.FLRUMUser), password: #(VAR.FLRUMPassword)}
    # verify Filter By functionality on Home Page
    * call read('classpath:CarePro/UMPortal/features/HomePage/FilterBy/HP_All_FilterBy_Cardiology.feature@FilterBy')
    * print "UM Home Page - Filter By Functionality verified successfully for FLR User Role"

    # Send auth to CR(Clinical Reviewer) user role and verify Filter By functionality
    * Ele(input.partClass,'allViewCheckBox').waitFor().click()
    * Ele(select.name,'HomeAllViewAssignTo').select('{}Send to CR')
    * Ele(button.txt,'CONFIRM ASSIGNMENT').waitFor().click().delay(3000)
    # Login to UM Portal with CR user
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    # verify Filter By functionality on Home Page
    * call read('classpath:CarePro/UMPortal/features/HomePage/FilterBy/HP_All_FilterBy_Cardiology.feature@FilterBy')
    * print "UM Home Page - Filter By Functionality verified successfully for CR User Role"

    

