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
    # Select Oncology from Filter By specialty drop Down and verify
    * Ele(input.name,'Oncology').waitFor().click().delay(2000)
    * if(!Ele(span.id,'Oncology-dropdown-specialty','isExists')) karate.fail("Filter By Specialty Drop Down value label 'Oncology' Not Displayed")
    * Ele(button.txt,'Filter').waitFor().click().delay(3000)
    # Sort the Entered Time on descending
    * def tblColEnteredTime = Ele(a.partTxt,'ENTERED',"locateAll")
    * def tblHeaderEnteredTimeDir = locateAll("th[data-title *='ENTERED']")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('asc')")
    * tblColEnteredTime[1].click().delay(2000)
    * tblHeaderEnteredTimeDir[1].waitUntil("_.getAttribute('data-dir').includes('desc')")
    * delay(3000)
    # Get filter data from created oncology auth
    * doubleClick("{^td}"+oncologyAuthData.getauthcreationdata.NetworkName)
    * switchPage(appUrl +'determination/request/detail')
    # verify auth request number is correct which is created above
    * match Ele(span.partId,'authRequestId').getText().trim() == oncologyAuthData.refNumber
    * def patientLob = text("//span[contains(text(),'LOB')]/following-sibling::span").trim()
    * def providerTin = text("//span[contains(text(),'TIN')]/../following-sibling::td/following-sibling::td/span").trim()
    * def medicationTyp = text("//a[contains(text(),'Medications:')]").split(':')[1].trim() 
    * switchPage(appUrl)
    # Verify filters dropdown values
    * if(!Ele(div.id,'Intake-Coordinator-dropdown-role','isExists')) karate.fail("Filter By User Role Drop Down value 'Intake Coordinator' Not Displayed")
    * if(!Ele(input.name,medicationTyp,'isExists')) karate.fail("Filter By Medication Type Drop Down value "+ medicationTyp + " Not Displayed")
    * Ele(input.name,medicationTyp).waitFor().click().delay(2000)
    * if(!Ele(span.partId,'medication-type-Oncology','isExists')) karate.fail("Medication Type '" + medicationTyp + "' not selected")
    * if(!Ele(input.name,'FL','isExists')) karate.fail("Filter By State Drop Down value 'FL' Not Displayed")
    * if(!Ele(input.name,oncologyAuthData.getauthcreationdata.PayerName,'isExists')) karate.fail("Filter By Payer Drop Down value '" + oncologyAuthData.getauthcreationdata.PayerName + "' Not Displayed")
    * Ele(input.placeholder,'Search Network').waitFor().input(oncologyAuthData.getauthcreationdata.NetworkName + Key.TAB)
    * delay(5000)
    * if(!Ele(input.name,oncologyAuthData.getauthcreationdata.NetworkName,'isExists')) karate.fail("Filter By Network Drop Down value '" + oncologyAuthData.getauthcreationdata.NetworkName + "' Not Displayed")
    * if(!Ele(input.name,patientLob,'isExists')) karate.fail("Filter By LOB Drop Down value '" + patientLob + "' Not Displayed")
    * Ele(input.placeholder,'Search TIN').waitFor().input(providerTin + Key.TAB).delay(3000)
    * if(!Ele(span.id,'search-tin-input-label','isExists')) karate.fail("Filter By TIN input value '" + oncologyAuthData.getauthcreationdata.NetworkName + "' Not Displayed")
    

@UMHomePageFilterBy @FilterByOnco
Scenario: UM Home Page - Filter By Functionality for each user Role- Oncology
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(oncologyAuthData.refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : oncologyAuthData.refNumber})})

    # Create Oncology auth to verify Filter By functionality
    * def oncologyAuthData = call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}

    # After auth creation, verify Filter By functionality on Home Page
    * call read('classpath:CarePro/UMPortal/features/HomePage/FilterBy/HP_All_FilterBy_Oncology.feature@FilterBy')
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
    * call read('classpath:CarePro/UMPortal/features/HomePage/FilterBy/HP_All_FilterBy_Oncology.feature@FilterBy')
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
    * call read('classpath:CarePro/UMPortal/features/HomePage/FilterBy/HP_All_FilterBy_Oncology.feature@FilterBy')
    * print "UM Home Page - Filter By Functionality verified successfully for CR User Role"