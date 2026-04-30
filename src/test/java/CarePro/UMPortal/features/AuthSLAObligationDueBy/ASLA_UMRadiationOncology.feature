 @RadOnc @parallel=false @UMAuthCreation
Feature: RadiationOncology: Submit New Requests with different Status

Background: Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@RadOncPendreview @ImplDataRadOnc @develop
Scenario: RadiationOncology: Submit New Request with custom procedures + skip Q&A PENDING REVIEW

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_radonc_pendreview_auth_creation)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.SiteOfService).delay(3000)

    # Fill Servicing Provider Details and validate Practice Phone Fax 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMNewrequestServicingProviderValidation',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Assertion Pending here
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).click().delay(5000)
    * Ele(input.partId,'ServiceItem_Quantity').input(getauthcreationdata.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page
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
    * print "UM RadOnc Pending Review Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")
    
    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)}  
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth SLA Validation Completed "+ refNumber

 



@RadOncApproved @ImplDataRadOnc @develop
Scenario: Radiation Oncology: Submit New Request with custom procedures approved status 

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_radonc_approved_auth_creation)
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})
    * Ele(input.partId,'IsPatientInOffice').click()

    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(3000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.85"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseClassification)

    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    
    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(6000)
    * Ele(label.partTxt,getauthcreationdata.TreatmentModality).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.TreatmentModality2).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Treatment Start Date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(140)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(5000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page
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
    * print "UM RadOnc Approved Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)}  
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth SLA Validation Completed "+ refNumber

 


    
@RadOncPendreviewRAD @develop
Scenario: RadiationOncology: Submit New Request with custom procedures + skip Q&A PENDING REVIEW

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_radonc_pendreview_ambetter_tennensee_auth_creation)
 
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
    * Ele(select.partName,'SiteOf').select("{}Provider Office").delay(3000)

    # # Fill Servicing Provider Details and validate Practice Phone Fax 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMFillServicingAsRequestingProvider',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Assertion Pending here
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').click().delay(5000)
    * Ele(span.txt,getauthcreationdata.ServiceItemText).click().delay(5000)
    * Ele(input.partId,'ServiceItem_Quantity').input(getauthcreationdata.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page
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
    * print "UM RadOnc Pending Review Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")
   
    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)}   
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth SLA Validation Completed "+ refNumber

 

