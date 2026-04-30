@UMPortal @parallel=false @UMAuthNotificationValidation
Feature: Oncology: Create and validate oncology auth requests notifications

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@UMOncoPendingAuthNotificationValidation
Scenario: Oncology: Create New auth Request in pending review and approve it with CR user and verify the auth request notifications letters.

    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Proceed to action and approve auth 
    * switchPage(appUrl +'determination/request/detail')
    # Validate notification documents for pending review auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForPendingReviewAuth')
    
    # Approve the auth request by using CR user
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'approve').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Action/Approve')
    
    # Select approval Reason
    * Ele(label.txt,'Meets Peer-Reviewed Literature Support').waitFor().click()
    * Ele(label.partTxt,'Continuation of non-preferred drug').waitFor().click()
    
    # Add Additional Comment
    * def additionalComment = randomAlphanumeric(150)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment).delay(2000)

    # Submit approval Reason
    * Ele(input.id,'SubmitApprove').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * delay(15000)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').getText() == refNumber
    * match text("h2") contains "Medication Request Finalized"
    * print "Oncology Auth Sucessfully Approved "+ refNumber
    
    # Validate auth request notifications letters
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForApprovedAuth')
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationName).trim()
    * def providerNotificationDocName = text(providerNotificationName).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName

@UMOncoApprovedAuthNotificationValidation
Scenario: Oncology: Create New auth Request in approved status and verify the auth request notifications letters. 

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_approved_auth_creation_Humana)
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseClassification)
    * Ele(select.partName,'TreatmentMedicationType').select("{}"+getauthcreationdata.TreatmentType)
    * Ele(select.partName,'Ecog').select("{}"+getauthcreationdata.ECOG)

    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
   
    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(4000)
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click()

    # Service Item Cancer Treatment 1ST SET
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allDosageValue[0].waitFor().input("1")
    * allDosageValue[1].waitFor().input("2")
    * allNumberOfCycles[0].waitFor().select("{}2")
    * allNumberOfCycles[1].waitFor().select("{}4")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * allserviceItemDatePicker[1].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # validate um retro standard functionality 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrowithinlimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})
   
    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')

    # Submit approved auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitApproved' ){ Specialty: #(getauthcreationdata.Specialty)}
 
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Proceed auth details page 
    * switchPage(appUrl +'determination/request/detail')

    # Validate auth request notifications letters
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForApprovedAuth')
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationName).trim()
    * def providerNotificationDocName = text(providerNotificationName).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName

@OncoADAuthNotificationValidation
Scenario: Oncology: Create New auth Request in adverse determination status and verify the auth request notifications letters.

    # Defining after sceanrio for voiding auth post execution and failures
    * def isPending = karate.get('isPending',0)
    * def isAuthAD = karate.get('isAuthAD',0)
    * def afterExecution = 
    """
        function(){
            if(isPending == 1){
                karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})
            }
            if(isAuthAD == 1){
                karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@OverturnAuthRequestToICUser')
            }
        }
    """
    * karate.configure('afterScenario', afterExecution)

    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthAdverseDetermination/AD_Oncology.feature@OncologyAD')
    * karate.set("isPending", 1)
    
     # Search for auth request id created by IC user 
    * switchPage(appUrl +'Determination/Home')
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    
    # Proceed auth details page 
    * switchPage(appUrl +'determination/request/detail')
    
    # Validate auth request notifications letters
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@NotificationDocumentsValidationForADAuth')
    
    # Get document name from UI
    * def memberNotificationDocName = text(memberNotificationForADAuth).trim()
    * def providerNotificationDocName = text(providerNotificationNameForADAuth).trim()

    # Validate notification documents in DB
    * replace get_common_auth_notification_documents.AUTHNUM = refNumber
    * def getAuthNotificationData = db.readRows(get_common_auth_notification_documents)
    * match getAuthNotificationData[*].carepro_name contains any memberNotificationDocName
    * match getAuthNotificationData[*].carepro_name contains any providerNotificationDocName
    * print "Auth notification documents validated successfully for AD auth "+ refNumber

   
