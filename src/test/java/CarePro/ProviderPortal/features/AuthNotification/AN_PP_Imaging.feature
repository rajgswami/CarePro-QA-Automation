@develop @parallel=false @PPAuthNotificationValidation
Feature: Imaging: Verify different auth request notification letters for Imaging specialty in Provider Portal.

 
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPImagingAutoApprovedNotification
Scenario: Imaging: Create New auth Request in approved status and verify the auth request notifications letters.
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Imaging.feature@PPImagingApproved')  {isVoid: 0}
    * delay(90000)

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * Ele(td.txt,refNumber).waitFor().click().delay(15000)
    * waitForResultCount(loader,0)
    * waitFor("div[id = 'documents'] tbody tr[onclick *= 'Member'] td")
    * delay(5000)
    
    # Validate notification documents on UI
    * def memberNotificationDocName = text("div[id = 'documents'] tbody tr[onclick *= 'Member'] td").trim()
    * match memberNotificationDocName contains "Member Notification - English"

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    
