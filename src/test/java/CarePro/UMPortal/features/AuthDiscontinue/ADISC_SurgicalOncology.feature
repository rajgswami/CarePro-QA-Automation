@UMPortal @UMSurgicalOncology @parallel=false
Feature: UM SurgicalOncology: Discontinue Approved Auth Request


@UMSurgicalOncologydisconyes
Scenario: Surgical Oncology: Discontinue Yes Approved Auth

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
        
    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyApproved') {isVoid: 0}
    * delay(90000)

    # Click on auth link and go to auth detail page to discontinue
    * Ele(a.class,'authRequestLink').click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'discontinue').waitFor().click().delay(5000)
    
    # Is treatment given Yes 
    * Ele(button.txt,'Yes').waitFor().click().delay(5000)

    # Select discontinue reason code and mention future date 
    * Ele(span.partTxt,'Intolerable Side Effects').waitFor().click()
    * Ele(input.name,'dtpicker').input(dateTime.addDaysCurrentDate(3) + Key.ENTER).delay(5000)
    * Ele(button.partClass,'submit').waitFor().click().delay(2000)
    * dialog(true)
    * delay(20000)
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Discontinue Treatment"
    * print "UM Surgical Oncology Auth Sucessfully Discontinued "+ refNumber



    
@UMSurgicalOncologydisconnocancel
Scenario: Surgical Oncology: Discontinue No Cancel Approved Auth
    
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Surgical Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyApproved') {isVoid: 0}
    * delay(90000)
   
    # Click on auth link and go to auth detail page to discontinue
    * Ele(a.class,'authRequestLink').click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'discontinue').waitFor().click().delay(5000)
    
    # Is treatment given No 
    * Ele(button.txt,'No').waitFor().click().delay(5000)

    # Select discontinue cancel reason code
    * Ele(span.partTxt,'Progression of Disease').waitFor().click()
    * Ele(button.partClass,'submit').waitFor().click().delay(2000)
    * dialog(true)
    * delay(20000)
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Cancel"
    * print "UM Surgical Oncology Auth Sucessfully Discontinued No Cancelled "+ refNumber




@UMSurgicalOncologydisconnovoid
Scenario: Surgical Oncology: Discontinue No Void Approved Auth
    
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Radiation Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyApproved') {isVoid: 0}
    * delay(90000)

    # Click on auth link and go to auth detail page to discontinue
    * Ele(a.class,'authRequestLink').click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'discontinue').waitFor().click().delay(5000)
    
    # Is treatment given No 
    * Ele(button.txt,'No').waitFor().click().delay(5000)

    # Select discontinue void reason code
    * Ele(span.partTxt,'Administrative error in CPT/Medication Code entered').waitFor().click()
    * Ele(button.partClass,'submit').waitFor().click().delay(2000)
    * dialog(true)
    * delay(20000)
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Void"
    * print "UM Surgical Auth Sucessfully Discontinued No Voided "+ refNumber


