@Cardiology 
Feature: Cardiology: Auth Adverse Determination workflow

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@CardiologyAD @UMPortal
Scenario Outline: Create New Request with Custom Procedures Skip Q&A and Pending Review Status CR fills Peer to Peer Documentation and marks Adverse Determination Status - <Payer>

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SqlData>)
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
   
    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

    # # Fill Servicing Provider Details and validate Practice Phone Fax 
    # * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMNewrequestServicingProviderValidation',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMFillServicingAsRequestingProvider',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Add clinical Information like primary service and Dx Code
    * Ele(input.partName,'PrimaryServiceCodeDesc').scroll().input(getauthcreationdata.PrimaryService)
    * Ele(li.partTxt,getauthcreationdata.PrimaryService).waitFor().click()
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(3000)

    # Enter Service Start date
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').input(dateTime.subtractDayCurrentDate(6) + Key.ENTER).delay(5000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.AdditionalServiceItem)
    * Ele(input.value,'ADD ANOTHER SERVICE').scroll().click()
    * Ele(span.txt,getauthcreationdata.AdditionalServiceItem).click()
    * match Ele(tr.serviceitemtype,'Custom Procedure','title') == getauthcreationdata.AdditionalServiceItem

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    # * match Ele(span.id,'remainCharactersServiceRequestAdditionalComments','text') == 4000-100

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
    * Ele(button.id,'authdetailWorkOnButton').waitFor().click()

    # Perform AD over the auth via action
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'ad').waitFor().click().delay(15000)
    * switchPage(appUrl +'Determination/Action/RAD')
    * Ele(a.txt,'Proceed').waitFor().click().delay(10000)

    # Add CLINICAL REVIEWER RATIONALE, Member Language Documentation Comment and submit AD
    * def additionalComment = randomAlphanumeric(5000)
    * Ele(textarea.id,'clinicalReviewerRationale').scroll().waitFor().input(additionalComment)
    * Ele(textarea.id,'clinicalReviewerMemeberLanguageDocumentation').scroll().waitFor().input(additionalComment).delay(3000)
    * Ele(input.partValue + "[type='button']",'AD').waitFor().click().delay(5000)    
    * Ele(label.txt,'Does Not Meet ACC Guidelines [American College of Cardiology]').waitFor().click().delay(5000)
    * Ele(input.id,'radSubmit').waitFor().click().delay(20000)
    * Ele(button.partClass,'message-okay-button').waitFor().click().delay(2000)
    * switchPage(appUrl +'determination/request/detail')
    * match Ele(span.id,'authRequestId_GUID').waitFor().getText() == refNumber
    * match text("h2") contains "Adverse Determination"
    * print "UM Cardiology Auth Sucessfully Adverse Determined "+ refNumber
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
    Examples:
    |Payer            |SqlData                                            |
    # |CarePlus Risk    |UMSQLData.get_um_cardiology_pendreview_auth_creation |
    # |CountyCare       |UMSQLData.get_um_cardiology_pendreview_countycare_auth_creation|
    # |Molina HealthCare|UMSQLData.get_um_cardiology_pendreview_molinahealthcare_auth_creation |
    |Florida Blue     |UMSQLData.get_um_cardiology_pendreview_floridablue_auth_creation |
    # |Avmed            |UMSQLData.get_um_cardiology_pendreview_molinahealthcare_auth_creation |
    # |wellcare         |UMSQLData.get_um_cardiology_pendreview_molinahealthcare_auth_creation |

    

