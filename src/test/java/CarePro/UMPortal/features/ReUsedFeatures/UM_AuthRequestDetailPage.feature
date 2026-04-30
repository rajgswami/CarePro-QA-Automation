@parallel=false
Feature: UM Portal Auth Request Details Page steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'



@ignore @UMAuthRequestDetailRetroStandardValidation
Scenario: calculate & Validate standard Retro stamp in auth db & UI

    # calculate & Validate standard Retro stamp in auth db & UI  
    * replace get_common_validate_retro_standard.AUTHID = refNumber
    * def getauthretrostandardprioritydata = db.readRow(get_common_validate_retro_standard)
    * match  getauthretrostandardprioritydata.RequestPriorityCalcualtedValue == getauthretrostandardprioritydata.AuthRequestPriorityDBValue
    * switchPage(appUrl +'determination/request/detail')
    * delay(10000)
    * if(!Ele(span.partTxt,'request priority',"isExists")) karate.fail("Request Priority Label not available over auth request detail page")
    * if(!Ele(span.txt,getauthretrostandardprioritydata.AuthRequestPriorityDBValue,"isExists")) karate.fail("Request Priority DB value not maching with UI")
    
@ignore @NotificationDocumentsValidationForPendingReviewAuth
Scenario: Validate notification documents for pending review auth
    * def i = 0
    * def verifyNotificationDocsForPendAuth = 
    """
        function(){
            Ele(a.class,'doc-refresh').scroll().waitFor().click()
            delay(2000)
            if(Ele(td.partTxt,'Member Notification',"isExists") && Ele(td.partTxt,'Approval Provider Notification',"isExists")){
                karate.fail("Member Notification should not be present for Pend Review Auth")
            }
            if(i == 11){
                return true;
            }
            i++;    
            return null;
        }
    """
    * retry(12,10000).waitUntil(verifyNotificationDocsForPendAuth)

@ignore @NotificationDocumentsValidationForApprovedAuth
Scenario: Validate notification documents for approved auth
    * def i = 0
    * def verifyNotificationDocsForApprovedAuth = 
    """
        function(){
            Ele(a.class,'doc-refresh').scroll().waitFor().click()
            delay(2000)
            if(Ele(td.partTxt,'Member Notification',"isExists") && Ele(td.partTxt,'Approval Provider Notification',"isExists")){
                let isMemNotification = karate.match("text(td.partTxt.replaceAll('<replace>','Member Notification')).trim() contains 'Member Notification'").pass
                if(!isMemNotification) karate.fail("Member Notification not found")
                let isProvNotification = karate.match("text(td.partTxt.replaceAll('<replace>','Approval Provider Notification')).trim() contains 'Approval Provider Notification'")
                if(!isProvNotification) karate.fail("Approval Provider Notification not found")
                return true;
            }
            if(i == 39){
                karate.fail("Notification documents not found after 40 attempts")
            }
            i++;
            return null;
        }
    """
    * retry(40,10000).waitUntil(verifyNotificationDocsForApprovedAuth)

@ignore @NotificationDocumentsValidationForADAuth
Scenario: Validate notification documents for AD auth
    * def i = 0
    * def verifyNotificationDocsForApprovedAuth = 
    """
        function(){
            Ele(a.class,'doc-refresh').scroll().waitFor().click()
            delay(2000)
            if(Ele(td.partTxt,'AD Patient Notification',"isExists") && Ele(td.partTxt,'AD Provider Notification',"isExists")){
                let isMemNotification = karate.match("text(td.partTxt.replaceAll('<replace>','AD Patient Notification')).trim() contains 'AD Patient Notification'").pass
                if(!isMemNotification) karate.fail("Member Notification not found")
                let isProvNotification = karate.match("text(td.partTxt.replaceAll('<replace>','AD Provider Notification')).trim() contains 'AD Provider Notification'")
                if(!isProvNotification) karate.fail("Approval Provider Notification not found")
                return true;
            }
            if(i == 39){
                karate.fail("Notification documents not found after 40 attempts")
            }
            i++;
            return null;
        }
    """
    * retry(40,10000).waitUntil(verifyNotificationDocsForApprovedAuth)

@ignore @WorkOnAuthRequest
Scenario: Work on Auth request in notification tab
    # Search for auth request id created by IC user in Notifiction
    * Ele(label.txt,'Notification').waitFor().click().delay(5000)
    * Ele(select.id,'dropListNotificationStatus').select("{}Not Generated")
    # Sort the Created On date in ascending order
    * Ele(th.data_field,'CreatedOn',"locateAll")[1].waitFor().click().delay(2000)
    # Sort the Created On date in descending order
    * Ele(th.data_field,'CreatedOn',"locateAll")[1].waitFor().click().delay(2000)
    # Click on Work On button to generate notification letters
    * Ele(workOnBtn,refNumber).waitFor().click()

@ignore @GenerateNotificationDocumentsForADAuth
Scenario: Generate notification documents for AD auth
    # Generate notification letters
    * switchPage(appUrl +'determination/patientnotification/AdverseActionDetailPage')
    # Add additional comment
    * def additionalComment = randomAlphanumeric(5000)
    * delay(3000)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().input(additionalComment).delay(2000)
    * delay(5000)
    # Generate notification letters
    * Ele(input.id,'generateNotification').waitFor().click().delay(5000)
    * delay(10000)
    # Send notification letters via phone 
    * Ele(input.id,'phoneCallSave_Btn').waitFor().click()
    * Ele(input.id,'memberPhoneNumber').waitFor().input("6376362861")
    * Ele(input.id,'memberPhoneNumber_Provider').waitFor().input("3376362861")
    * Ele(input.id,'saveNotification').waitFor().click().delay(5000)
    * Ele(h2.txt,'Notification History').waitFor()
    * if(!Ele(td.partTxt, 'Phone',"isExists")) karate.fail("Phone notification not generated")
    # Send notification via letter
    # Patient letter generation
    * Ele(input.id,'letterSave_Btn').waitFor().click()
    * Ele(input.id,'trackingInfo').waitFor().clear().input(refNumber+"-PatientTracking")
    * Ele(input.id,'memberAddress').waitFor().clear().input("1234 Test Street, Test City, FL 12345")
    * Ele(select.id,'letterSubject').select("{^}Notification Letter")
    * Ele(input.id,'expectedDeliveryDate').input(dateTime.subtractDayCurrentDate(0) + Key.TAB)
    * Ele(input.id,'expectedDeliverytimePicker').input("12:01" + Key.TAB)
    # Provider letter generation
    * Ele(input.id,'trackingInfo_Provider').waitFor().clear().input(refNumber+"-PatientTracking")
     * Ele(input.id,'memberAddress_Provider').waitFor().clear().input("1234 Test Street, Test City, FL 12345")
    * Ele(select.id,'letterSubject_Provider').select("{^}Notification Letter")
    * Ele(input.id,'expectedDeliveryDate_Provider').input(dateTime.subtractDayCurrentDate(0) + Key.TAB)
    * Ele(input.id,'expectedDeliverytimePicker_Provider').input("12:01" + Key.TAB)
    * Ele(input.id,'saveNotification').waitFor().click().delay(5000)
    * if(!Ele(td.partTxt,'Letter',"isExists")) karate.fail("Phone notification not generated")

@ignore @OverturnAuthRequestToICUser
Scenario: Overturn auth request to IC user
    # Overturn the AD auth request
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'overturn').waitFor().click().delay(5000)
    * switchPage(appUrl +'Determination/Request/CreateOverturnRequest')
    * Ele(input.id,'SubmitOverturnAppeal').waitFor().click().delay(5000)
    * Ele(span.txt,'Overturn appeal is created').waitFor()
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(5000)
    

@ignore @validatepurchasetypejcodeDFU
Scenario: validate purchase type J code & DFU in auth requestdetails medication section

    * if(!Ele(td.txt,getauthcreationdata.PurchaseType ,"isExists")) karate.fail("Service Item Purchase Type not displayed on Service Item grid")
    * if(!Ele(td.partTxt, ServiceItemCode ,"isExists")) karate.fail("Service Item Code not displayed on Service Item grid")
    * if(!Ele(td.partTxt, PreferrenceType ,"isExists")) karate.fail("Service Item Preference Type not displayed on Service Item grid")
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[1]") == getauthcreationdata.PurchaseType
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[2]") contains ServiceItemCode
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[2]") contains PreferrenceType
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[3]") == getauthcreationdata.DirectionForUse
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[4]") contains '1.00 '
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[5]") == '2'
    * match text("//*[@id='OncoServiceItems']/tbody/tr[2]/td[7]") == '60'
    * print "UM Oncology Auth Request Details Page Medication Section Validation Completed: "+ refNumber



@ignore @UMAuthRequestDetailPageDueBySLAValidation
Scenario: calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  

    * replace get_common_auth_status_sla_dueby.AUTHNUM = refNumber
    * def getAuthslaDuebywithstatus = db.readRow(get_common_auth_status_sla_dueby)
    * switchPage(appUrl +'determination/request/detail')
    * delay(10000)
    * match text("//*[@id='main']/div[1]/div[2]/div[1]/table/tbody/tr[2]/td[1]/span[2]") == getAuthslaDuebywithstatus.DueBy_PST_12hrConvertedUIValue
    * match text("//*[@id='main']/div[1]/div[2]/div[1]/table/tbody/tr[1]/td[1]/span[2]") == getAuthslaDuebywithstatus.TSD_Date_UIValue
    * match text("//*[@id='main']/div[1]/div[2]/div[1]/table/tbody/tr[3]/td[1]/span[2]") == getAuthslaDuebywithstatus.RED_Date_UIValue
    * match text("//*[@id='main']/div[1]/div[2]/div[1]/table/tbody/tr[2]/td[3]/span[2]") == getAuthslaDuebywithstatus.Submittedto_Evolent_UIValue
    * print "UM Auth Request Details Page DueBy Date , TSD , RED, Submited to evolent Validation Completed: "+ refNumber

