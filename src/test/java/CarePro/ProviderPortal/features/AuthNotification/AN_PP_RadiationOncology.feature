@develop @parallel=false @PPAuthNotificationValidation
Feature: Radiation Oncology: Verify different auth request notification letters for Radiation Oncology specialty in Provider Portal.

 
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPRadOncAutoApprovedNotification
Scenario: Radiation Oncology: Create New auth Request in approved status and verify the auth request notifications letters.
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}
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
    * Ele(td.txt,refNumber).waitFor().click().delay(3000)
    * waitForResultCount(loader,0)
    
    # Validate notification documents on UI
    * def memberNotificationDocName = text("div[id = 'documents'] tbody tr[onclick *= 'Approval_English'] td").trim()
    * match memberNotificationDocName contains "Humana MER HMO Approval_English"
    * def providerNotificationDocName = text("div[id = 'documents'] tbody tr[onclick *= 'Approval_Provider'] td").trim()
    * match providerNotificationDocName contains "Humana MER_Approval_Provider_English"

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName

@PPRadOncPendingNotification
Scenario: Radiation Oncology: Create New auth Request in Received status, approved from UM portal and verify notification in Provider portal.
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyPendingReview')  {isVoid: 0}
    

    # LogOff Office manager user from PP Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by Office manager user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

     # Proceed to action and approve auth 
    * switchPage(appUrl +'determination/request/detail')
    
    # Proceed to action and approve auth 
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'approve').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Action/Approve')
    
    # Select approval Reason
    * Ele(input.partClass,'reasoneCodeCheck').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Service Request Finalized"
    * print "Radiation Oncology Auth Sucessfully Approved "+ refNumber

    # Validate auth request notifications letters
    * delay(120000)
    * switchPage(appUrl)
    # LogOff UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to PP Portal again with Office manager
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * delay(60000)
    * Ele(td.txt,refNumber).waitFor().click().delay(3000)
    * waitForResultCount(loader,0)
    
    # Validate notification documents on UI
    * def memberNotificationDocName = text("div[id = 'documents'] tbody tr[onclick *= 'Approval_English'] td").trim()
    * match memberNotificationDocName contains "Humana MER HMO Approval_English"
    * def providerNotificationDocName = text("div[id = 'documents'] tbody tr[onclick *= 'Approval_Provider'] td").trim()
    * match providerNotificationDocName contains "Humana MER_Approval_Provider_English"

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName