@UMPortal @Cardiology @parallel=false
Feature: Cardiology: Discontinue Approved Auth Request

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
   
@Cardiodisconyes
Scenario: Cardiology: Discontinue Yes Approved Auth
    
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Cardiology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@UMCardiologyApprovedReUse' ) {isVoid: 0, Dataset: #(UMSQLData.get_um_cardiology_simplyhealthcare_approved_auth_creation)}
    * delay(90000)

    # Click on auth link and go to auth detail page to discontinue
    * Ele(a.class,'authRequestLink').click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'discontinue').waitFor().click().delay(5000)
    
    # Is treatment given Yes 
    * Ele(button.txt,'Yes').waitFor().click().delay(5000)


    # Select discontinue reason code and mention future date 
    * Ele(span.partTxt,'Administrative error in Network Entered').waitFor().click()
    * Ele(input.name,'dtpicker').input(dateTime.addDaysCurrentDate(3) + Key.ENTER).delay(5000)
    * Ele(button.partClass,'submit').waitFor().click().delay(2000)
    * dialog(true)
    * delay(20000)
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Discontinue Treatment"
    * print "Auth Sucessfully Discontinued "+ refNumber



    
@Cardiodisconnocancel
Scenario: Cardiology: Discontinue No Cancel Approved Auth

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    
    # Create New Cardiology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@UMCardiologyApprovedReUse' ) {isVoid: 0, Dataset: #(UMSQLData.get_um_cardiology_simplyhealthcare_approved_auth_creation)}
    * delay(90000)
   
    # Click on auth link and go to auth detail page to discontinue
    * Ele(a.class,'authRequestLink').click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'discontinue').waitFor().click().delay(5000)
    
    # Is treatment given No 
    * Ele(button.txt,'No').waitFor().click().delay(5000)

    # Select discontinue cancel reason code
    * Ele(span.partTxt,'Patient has declined further treatment').waitFor().click()
    * Ele(button.partClass,'submit').waitFor().click().delay(2000)
    * dialog(true)
    * Ele(button.txt,'submit').waitFor().click()
    * delay(20000)
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Cancel"
    * print "Auth Sucessfully Discontinued No Cancelled "+ refNumber




@Cardiodisconnovoid
Scenario: Cardiology: Discontinue No Void Approved Auth

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
   
    # Create New Cardiology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@UMCardiologyApprovedReUse' ) {isVoid: 0, Dataset: #(UMSQLData.get_um_cardiology_simplyhealthcare_approved_auth_creation)}
    * delay(90000)

    # Click on auth link and go to auth detail page to discontinue
    * Ele(a.class,'authRequestLink').click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'discontinue').waitFor().click().delay(5000)
    
    # Is treatment given No
    * Ele(button.txt,'No').waitFor().click().delay(5000)

    # Select discontinue void reason code
    * Ele(span.partTxt,'eligibility termed with plan').waitFor().click()
    * Ele(button.partClass,'submit').waitFor().click().delay(2000)
    * dialog(true)
    * delay(20000)
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Void"
    * print "Auth Sucessfully Discontinued No Voided "+ refNumber


