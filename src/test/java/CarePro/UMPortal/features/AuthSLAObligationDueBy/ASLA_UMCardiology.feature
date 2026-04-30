@parallel=false @UMAuthCreation
Feature: Create New Auth Requests with different Status and validate Met Sla functionality

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
   
@UMCardiologyMetSlaPendingReviewValidation @develop
Scenario Outline: Create New Request with Custom Procedures Skip Q&A and Pending Review Status - <Payer>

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
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(6) + Key.ENTER).delay(5000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.AdditionalServiceItem)
    * Ele(input.value,'ADD ANOTHER SERVICE').scroll().click()
    * Ele(span.txt,getauthcreationdata.AdditionalServiceItem).click()
    * match Ele(tr.serviceitemtype,'Custom Procedure','title') == getauthcreationdata.AdditionalServiceItem

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    # * match Ele(span.id,'remainCharactersServiceRequestAdditionalComments','text') == 4000-100

    # validate um retro standard functionality 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrocrossinglimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateStandardRetrowithinlimit',{ Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   NetworkName: getauthcreationdata.NetworkName})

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

    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)}
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth Validation Completed "+ refNumber
   
    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |Payer            |SqlData                                            |
    # |CarePlus Risk    |UMSQLData.get_um_cardiology_pendreview_auth_creation |
    # |CountyCare       |UMSQLData.get_um_cardiology_pendreview_countycare_auth_creation|
    # |Molina HealthCare|UMSQLData.get_um_cardiology_pendreview_molinahealthcare_auth_creation |
    # |Florida Blue     |UMSQLData.get_um_cardiology_pendreview_floridablue_auth_creation |
    # |Avmed            |UMSQLData.get_um_cardiology_pendreview_molinahealthcare_auth_creation |
    # |wellcare         |UMSQLData.get_um_cardiology_pendreview_molinahealthcare_auth_creation |





@CardiologyApprovedMetSlaValidation @develop
Scenario: Cardiology: Create New Request with Clinical Info Regimen Selection And Approved Status
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_cardiology_approved_auth_creation)
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
        
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
    
    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.SiteOfService).delay(3000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.95"

    # Add clinical Information like primary service and Dx Code
    * Ele(input.partName,'PrimaryServiceCodeDesc').scroll().input(getauthcreationdata.PrimaryService)
    * Ele(li.partTxt,getauthcreationdata.PrimaryService).waitFor().click()
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(label.id,'b5d98275-b150-ed11-a2f5-00505685e721').waitFor().click()

    # Add clinical Information
    * Ele(button.id,'findRegimensButton').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(3000)
    * Ele(input.value,'4e5ebe18-9382-eb11-a2e3-005056859d98').waitFor().scroll().click()
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(8000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    
    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review and submit page
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")

    # validate submitted by phone fax details 
    * if(!Ele(span.txt,'0000000000' ,"isExists")) karate.fail("SubmittedByPhone not displayed on review and submit page")
    * if(!Ele(span.txt,'0101010101' ,"isExists")) karate.fail("SubmittedByFax not displayed on review and submit page")
   
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM Cardiology Approved Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)}  
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth SLA Validation Completed "+ refNumber

 