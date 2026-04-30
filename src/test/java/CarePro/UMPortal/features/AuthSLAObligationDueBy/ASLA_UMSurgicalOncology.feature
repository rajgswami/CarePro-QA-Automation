@UMSurgicalOncology @parallel=false @UMAuthCreation
Feature: SurgicalOncology: Submit New Requests with different Status
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@UMSurgicalOncologyApproved @ImplDataSurgOnc @develop
Scenario: SurgicalOncology: Submit New Request with Regimen and Approved Status
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_surgoncapproved_auth_creation_data)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})
    * Ele(input.partId,'IsPatientInOffice').click()

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').scroll().waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Tin').input("12-3456789")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address1').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_City').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Zipcode').input("12343")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_PlaceOfServiceName').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Npi').input("2323232345")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address2').input("42342").delay(3000)
    * Ele(select.id,'PlaceOfServiceBaseViewModel_State').select("{}FL")

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.PatientMemberID), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').scroll().input(getauthcreationdata.SurgOncDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)

    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.SurgOncIndication).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.SurgOncTumourType).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Stagingwithimagingperformed).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Ispatienteligibleforsurgery).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Indicationforprocedure).waitFor().click()

    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.SurgOncApprovedRegimen).waitFor().click().delay(6000)
    # * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Treatment Start Date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(5000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review adn submit button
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
    * print "UM Surgical Oncology Approved Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)} 
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth SLA Validation Completed "+ refNumber

 


@UMSurgicalOncologyPendReview @ImplDataSurgOnc @develop
Scenario: SurgicalOncology: Submit New Request with out clinical Q&A and Pending Review Status
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_surgoncpendreview_auth_creation_data)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})
    * Ele(input.partId,'IsPatientInOffice').click()
  
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)

    # Fill Servicing Provider Details and validate Practice Phone Fax 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMNewrequestServicingProviderValidation',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.PatientMemberID), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.SurgOncDiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.SurgOncServiceItem)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.SurgOncServiceItem).click().delay(5000)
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
    * print "UM SurgicalOncology Pending Review Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")
   
    # calculate & Validate DueBy Date , TSD , RED, Submited to evolent stamp of auth over db & UI  
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthRequestDetailPage.feature@UMAuthRequestDetailPageDueBySLAValidation') {refNumber : #(refNumber)}   
    * print "UM "+ getauthcreationdata.Specialty + " Pending Review Auth SLA Validation Completed "+ refNumber

 



@UMSurgicalOncologyPendReviewRAD @ignore @develop
Scenario: SurgicalOncology: Submit New Request with out clinical Q&A and Pending Review Status
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_surgoncpendreview_humanarisk_auth_creation_data)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})
    * Ele(input.partId,'IsPatientInOffice').click()
  
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)

    # Fill Servicing Provider Details and validate Practice Phone Fax 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMFillServicingAsRequestingProvider',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.PatientMemberID), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.SurgOncDiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.SurgOncServiceItem)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.SurgOncServiceItem).click().delay(5000)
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
    * print "UM SurgicalOncology Pending Review Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")
