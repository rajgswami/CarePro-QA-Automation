@Oncology
Feature: Oncology: Auth Adverse Determination workflow

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@OncologyAD @UMPortal
Scenario: Oncology: CR fills Peer to Peer documentation and marks Adverse Determination Status and IC generates notification 
     
    
 # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_pendreview_auth_flb_creation)  

    # Define after sceanrio for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
   
    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

    # Add Patient Information
    # * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetailsMolina') {MemberId : #(getauthcreationdata.MemberId), FirstName : #(getauthcreationdata.FirstName), LastName : #(getauthcreationdata.LastName), DateOfBirth : #(getauthcreationdata.DateOfBirth), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').waitFor().input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType)
    * Ele(select.partName,'Ecog').waitFor().select("{}"+getauthcreationdata.ECOG)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

    # Supportive Medication
    * Ele(select.partName,'TypeOfMedication').waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(2000)
    * Ele(select.partName,'DirectionsForUse').select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input("1")
    * Ele(select.partName,'NumberOfCycles').waitFor().select("{}2")

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')

    # Submit pending review auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}
  
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')
    
    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
        
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
            
    # Enter Peer to Peer Call details
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthActivity_Steps.feature@UMAuthActivitySelectDocumentationPeerToPeer')    
    
    # Click on Work On to move status to Clinical Review
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.id,'authdetailWorkOnButton').waitFor().click().delay(3000)

    # Perform AD over the auth via action
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'ad').waitFor().click().delay(2000)
    * switchPage(appUrl +'Determination/Action/RAD')
    * Ele(a.txt,'Proceed').waitFor().click().delay(10000)

    # Add CLINICAL REVIEWER RATIONALE Comment and submit AD
    * def additionalComment = randomAlphanumeric(5000)
    * Ele(textarea.id,'clinicalReviewerRationale').scroll().waitFor().input(additionalComment)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().waitFor().input(additionalComment).delay(2000)
    * Ele(input.partValue + "[type='button']",'AD').waitFor().click().delay(5000)
    * Ele(label.txt,'Does Not Meet Health Plan Policy').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click().delay(5000)
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(2000)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Adverse Determination"
    * print "UM Imaging Auth Sucessfully Adverse Determined "+ refNumber
    * switchPage(appUrl +'determination/request/detail')
    * driver.close()

    # LogOff CR User from UM Portal
    * switchPage(appUrl +'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with IC User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Search for auth request id created by IC user in Notifiction and work on auth request
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@WorkOnAuthRequest')

    # Generate notification letters for AD auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@GenerateNotificationDocumentsForADAuth')


    
    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    # Examples:
    # |Payer            |SqlData                                            |
    # |Florida Blue     |UMSQLData.get_um_oncology_pendreview_auth_flb_creation |
    
    

    

@Oncologyemblemad @ignore
Scenario Outline: Oncology: CR fills Needs Attention and marks Adverese Determination Status and IC generates notificaiton - <NotificationType>
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyEmblemPendReview') {isVoid: 0, memberid:<Memberid>}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
        
    # # Proceed to action and fill needs attention details as CR
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'9d1cdc54-8113-e911-80e6-005056855f9a').waitFor().click().delay(20000)
    
    # # Select PEER to PEER Needs Attention Reason
    # * switchPage(appUrl +'Determination/Activity/NeedsAttention')
    # * Ele(label.txt,'Requested dose does not meet dosing guidelines').waitFor().click()
    # * Ele(input.partValue,'SUBMIT').waitFor().click()
    # * Ele(button.partClass,'message-okay-button').waitFor().click()
    # * print "Auth Needs Attention Added Successfully "+ refNumber

    # Click on Work On to move status to Clinical Review
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.id,'authdetailWorkOnButton').waitFor().click().delay(5000)

    # Enter Peer to Peer Documentation and submit
    * switchPage(appUrl +'Determination/Activity/Documentation')
    * Ele(input.id,'CTRChk').click()
    * Ele(select.class,'nchSelect').select("{}"+'Peer to Peer Call Returned by Clinician')
    * Ele(textarea.id,'documentNote').waitFor().input('First peer to per documentation')
    * Ele(button.id,'btnSubmit').click()
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(2000)
    * print "Peer to Peer Comment Added Successfully "+ refNumber

    # # Perform AD over the auth via action
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'ad').waitFor().click()
    * switchPage(appUrl +'Determination/Action/RAD')
    * Ele(a.txt,'Proceed').waitFor().click()

    # Add CLINICAL REVIEWER RATIONALE Comment and submit AD
    * def additionalComment = randomAlphanumeric(5000)
    * Ele(textarea.id,'clinicalReviewerRationale').scroll().waitFor().input(additionalComment)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().waitFor().input(additionalComment).delay(2000)
    * if(!Ele(label.txt,'0 characters remaining', "isExists")) karate.fail("5000 characters not accepted")
    * Ele(input.partValue + "[type='button']",'AD').waitFor().click().delay(5000)
    * Ele(label.txt,'Level D Pathway Selected').waitFor().click()
    * Ele(input.id,'radSubmit').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Adverse Determination"
    * print "Auth Sucessfully Adverse Determined "+ refNumber

    # LogOff CR User from UM Portal
    * switchPage(appUrl +'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with IC User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # go to notificaiton tab
    * Ele(label.partClass,'homePatientNotificationView').waitFor().click()
    * Ele(input.id,'txtDashboardSearch').waitFor().input(refNumber)
    * Ele(img.id,'imgSearchDashboard').waitFor().click()
    * Ele(button.partTxt,'Work On').waitFor().click()

    # Fill Notificaiton comments 
    * switchPage(appUrl +'determination/patientnotification/AdverseActionDetailPage')
    * def additionalComment = randomAlphanumeric(40)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().input(additionalComment)
    * Ele(textarea.id,'txtPolicyDetails').scroll().input(additionalComment)
    * Ele(textarea.id,'txtApprovalCriteria').scroll().input(additionalComment)
    * Ele(input.partValue + "[type='button']",'GENERATE NOTIFICATION').click().delay(2000)

    # In case of two language 
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().input(additionalComment)
    * Ele(textarea.id,'txtPolicyDetails').scroll().input(additionalComment)
    * Ele(textarea.id,'txtApprovalCriteria').scroll().input(additionalComment).delay(2000)
    * Ele(input.partValue + "[type='button']",'GENERATE NOTIFICATION').click().delay(8000)
    #* match Ele(a.class,'documentLink').waitFor().getText() contains refNumber
    * print "AD Notification Sucessfully Generated "+ refNumber

    # Time taken for out bound file creation
    * delay(240000)
    * print "OutBound File Generated for auth"+ refNumber



    # Data Sets Supplied for different notification
    Examples:
    |Memberid      |NotificationType       |

    # Automation Test MemberId's
    # |K4053833701   |ElectronicVerbalSpanishIBDual|
    # |K3777917901   |MailVerbalEnglish      |
    # |W8055514705   |MailElectronicSpanish  |
    # |W8050888406   |BothElectronicChinese  |

    # Emblem QA Integration Test MemberId's
    # |KX000610702   |ElectronicVerbal|
    # |K8056118202   |ElectronicElectronic|
    # |AGH00518J01   |MailVerbal|
   

