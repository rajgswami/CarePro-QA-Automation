@Oncology @parallel=false @UMAuthCreation
Feature: Oncology: Submit New Request with different status at scenario level

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@UMPortal @OncologyPendingReview @ptesmoke @ImplDataMedOnc
Scenario: Oncology: Create New Request with custom Selection Supportive Medication Skip Q&A Pending Review Status 
  
    # By default(isDataSet=0), the scenario will execute with sql query defined in this scenario.
    # If isDataSet is 1, you can pass different SQL query from caller scenario to this scenario to execute this on different dataset. This will help to reuse the scenario for multiple dataset without creating multiple scenarios.
    * def isDataSet = karate.get('isDataSet',0)
    * def getauthcreationdata = isDataSet == 1 ? db.readRow(sqlQuery) : db.readRow(UMSQLData.get_um_oncology_pendreview_auth_creation)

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
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Select diagnosis code, disease classification, treatment medication type and ECOG
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMDiagnosisDiseaseclassificationTreatement')
    
    # skip Q&A
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMSkipQA')
    
    # add custom supportive medication 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMOncologyCustomSelectionSupportiveMedication')
    
    # add custom treatment medication
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMCustomTreatmentMedication')
    
    # fill additional comments
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMTreatmentStartDateValidation')
    
    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')
   
    # validate phone fax details on review and submit page 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateRequestPageAssertion')

    # Submit pending review auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}

    


@UMPortal @OncologyApproved @ptesmoke @ImplDataMedOnc
Scenario: Oncology: Submit New Request with clinical Q&A regimen selection approved status 

    # By default(isDataSet=0), the scenario will pick the SQL query from SQL json file mentioned in background and execute.
    # If isDataSet is 1, you can pass different SQL query from caller scenario to this scenario to execute this on different dataset. This will help to reuse the scenario for multiple dataset without creating multiple scenarios.
    * def isDataSet = karate.get('isDataSet',0)
    * def getauthcreationdata = isDataSet == 1 ? db.readRow(sqlQuery) : db.readRow(UMSQLData.get_um_oncology_approved_auth_wellcarebyallwell_creation)

 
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


    # Select diagnosis code, disease classification, treatment medication type and ECOG
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMDiagnosisDiseaseclassificationTreatement')
    

    # Select Q&A answer which is driving to regimen selection
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMOncologyQ&A')
    
    # Select regimen & purchase type & use the regimen
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMOncologyFindSelectUseRegimen')
      
    # Fill directions for use, dosage, number of cycles and treatment start date
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_Auth_QA_Regimen_Steps.feature@UMOncologyFilldirectionsCyclesDosagetreatmentstartdate')
     
    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAddAdditionalComment')
   
    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')
   
    # validate phone fax details on review and submit page  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthValidateRequestPageAssertion')

    # Submit approved auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitApproved' ){ Specialty: #(getauthcreationdata.Specialty)}


 
@OncologyEmblemPendReview @ignore
Scenario: Oncology: Submit New Request with customer medication pendreview status 

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})
    * Ele(input.partId,'IsPatientInOffice').click()

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getOncoEmblemData.SiteOfService).delay(3000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    # * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"

    # Assertion Pending here
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getOncoEmblemData.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getOncoEmblemData.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getOncoEmblemData.DiseaseClassification)
    * Ele(select.partName,'TreatmentMedicationType').select("{}"+getOncoEmblemData.TreatmentTypeype)
    * Ele(select.partName,'Ecog').select("{}"+getOncoEmblemData.Ecog)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTerm').input(getOncoEmblemData.ProcedureCode)
    * Ele(input.id,'btnSearchServiceItem').scroll().click()
    * Ele(span.txt,getOncoEmblemData.ProcedureDescription).click().delay(9000)
    
    # Supportive Medications
    * def allPurchaseTyp = Ele(select.partName,'TypeOfMedication','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getOncoEmblemData.PurchaseType).delay(3000)
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')
    * allDirectionsForUse[0].waitFor().select("{}"+getOncoEmblemData.DirectionForUse).delay(2000)
    * allDosageValue[0].waitFor().input(getOncoEmblemData.DosageValue)
    * allNumberOfCycles[0].waitFor().select("{}"+getOncoEmblemData.NumberOfCycles)
    * allserviceItemDatePicker[0].waitFor().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    
    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(5000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # Click on Submit button
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "Auth request id generated is "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")




@UMOncologyNCHAcknowledged @ignore 
Scenario: Oncology: Submit New Request with approved status and recreate the same to get nch acknowledged status

    # Addign ignore tag as thsi feature has been turned of in live for this specific payer combo and the auths dont go anymore into acknoeldged status - and 
    # throwing a duplicate error as dup req feature comes in picture hence ignoring this scenario for now
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_nchacknowledged_auth_creation_data)
 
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

    # Add Allergies comment
    * def AllergiesComment = randomAlphanumeric(12)
    * Ele(textarea.partName,'OtherAllergy').scroll().input(AllergiesComment).delay(2000)

    # Add Comorbidities  comment
    * def ComorbiditiesComment = randomAlphanumeric(33)
    * Ele(textarea.partName,'OtherComorbidities').scroll().input(ComorbiditiesComment).delay(2000)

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

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
    
    # validate submitted by phone fax details 
    * if(!Ele(span.txt,'0000000000' ,"isExists")) karate.fail("SubmittedByPhone not displayed on review and submit page")
    * if(!Ele(span.txt,'0101010101' ,"isExists")) karate.fail("SubmittedByFax not displayed on review and submit page")
   
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click()
    * delay(90000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM Oncology Approved Auth Generated for creating new acknowledged auth: "+ refNumber

    # Verify auth status on ui 
    * match text(tag.strong).trim() == "APPROVED"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName, RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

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

    # Add Allergies comment
    * def AllergiesComment = randomAlphanumeric(14)
    * Ele(textarea.partName,'OtherAllergy').scroll().input(AllergiesComment).delay(2000)

    # Add Comorbidities  comment
    * def ComorbiditiesComment = randomAlphanumeric(21)
    * Ele(textarea.partName,'OtherComorbidities').scroll().input(ComorbiditiesComment).delay(2000)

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
    * allserviceItemDatePicker[0].waitFor().input(dateTime.addDaysCurrentDate(100)  + Key.ENTER).delay(2000)
    * allserviceItemDatePicker[1].waitFor().input(dateTime.addDaysCurrentDate(100)  + Key.ENTER).delay(2000)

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
    * def newauthgenerated = Ele(a.class,'authRequestLink','getText')
    * print "UM Oncology Request Acknowledged Auth Generated: "+ newauthgenerated

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "Request Acknowledged"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")
    * delay(90000)
    # Clean the NchAknwledged Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "UM Oncology Request Acknowledged Auth Generated Voided via API "+ newauthgenerated



    
@develop @Oncology @Genomic
Scenario: Verify that Medication Type Change message does not appear for Oncology cases when Clinical Q&A is checked : C91.01
  
    # Supply Data to the created scenario
     * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_genomic_medicationtypechange_countycare_auth_creation) 
    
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
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG with No Clinical QnA
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode1).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode1).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory1)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType1)
    * selectOption(select.partName,'Ecog',"{}"+getauthcreationdata.ECOG)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

    # Supportive Medication
    # Service Item Cancer Treatment 1ST SET
    * def allPurchaseType = Ele(select.partName,'TypeOfMedication','locateAll')
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allPurchaseType[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse)
    * allDosageValue[0].waitFor().input("150")
    * allNumberOfCycles[0].waitFor().select("{}2")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)


    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep'){ Specialty: #(getauthcreationdata.Specialty)}    

    # Submit the auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}    
   
    
    # To verify the Type
    * Ele(a.class,'authRequestLink').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType1).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType1, "isExists")) karate.fail("Auth Link :Auth Request Type is not Cancer Treatment")
    * delay(2000)

    # To search Auth on Search page
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)} 
    * delay(2000)
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType1).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType1, "isExists")) karate.fail("Search Page : Auth Request Type is not Cancer Treatment")
    



 @develop @Oncology @Genomic   
Scenario: Confirm no Medication Type Change message for Bone type with Cancer/Hormone meds and No Clinical Q&A :C25.2

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_genomic_medicationtypechange_countycare_auth_creation) 
    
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
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG with No Clinical QnA
    * def Diagnosis = 'C25.2 - MALIGNANT NEOPLASM TAIL OF PANCREAS for Pancreas of Bone Agents'
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode2).delay(3000)
    * Ele(li.partTxt,Diagnosis).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory2)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType2)
    * selectOption(select.partName,'Ecog',"{}"+getauthcreationdata.ECOG)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

    # Supportive Medication
    # Service Item Cancer Treatment 1ST SET
    * def allPurchaseType = Ele(select.partName,'TypeOfMedication','locateAll')
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allPurchaseType[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse)
    * allDosageValue[0].waitFor().input("150")
    * allNumberOfCycles[0].waitFor().select("{}2")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    
    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click()
    
    # wait for review submit page
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")

    # Submit the auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}    

    #To verify the Type
    * Ele(a.class,'authRequestLink').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType2).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType2, "isExists")) karate.fail("Auth Link :Auth Request Type is not Bone Agents")
    * delay(5000)

    # To search Auth on Search page
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)} 
    * delay(5000)
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.DiseaseCategory2).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.DiseaseCategory2, "isExists")) karate.fail("Auth Link :Auth Request Type is not Bone Agents")
    



    @develop  @Oncology @Genomic
    Scenario: Verify Auth request with Genomic/Genetic testing code- C91.01 is submitted successfully when Q&A are answered
  
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_genomic_countycare_auth_creation) 
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.RequestingNetworkName)
    * Ele(input.partName,'SubmittedByName').scroll().input(getauthcreationdata.ProviderLastName)
    * Ele(li.txt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG with No Clinical QnA 
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.GenomicDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.GenomicCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType)
    * selectOption(select.partName,'Ecog',"{}"+getauthcreationdata.ECOG)
    
    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()

    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(td.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(4000)
    * Ele(select.id,'testMedPerformingLaboratory').select("{}Independent Laboratory").script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * Ele(button.id,'btnUseThisRegimen').waitFor().click()
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)


    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep'){ Specialty: #(getauthcreationdata.Specialty)}    

    # Submit the auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}    
    
    # To verify the Type
    * Ele(a.class,'authRequestLink').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType, "isExists")) karate.fail("Auth Link :Auth Request Type is not Genomic/Genetic Treatment")
    * delay(2000)

    # To search Auth on Search page
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)} 
    * delay(2000)
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType, "isExists")) karate.fail("Search Page : Auth Request Type is not Genomic/Genetic Treatment")
    



@develop  @Oncology @Genomic
     Scenario: Verify Auth request with Genomic/Genetic testing code- C91.01 is submitted successfully when Q&A are answered for Customized regimen 
  
     # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_genomic_countycare_auth_creation) 
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.RequestingNetworkName)
    * Ele(input.partName,'SubmittedByName').scroll().input(getauthcreationdata.ProviderLastName)
    * Ele(li.txt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG with No Clinical QnA 
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.GenomicDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.GenomicCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType)
    * selectOption(select.partName,'Ecog',"{}"+getauthcreationdata.ECOG)
  
    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.partTxt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

    # Customised Service Item Selection
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * Ele(input.id,'FacilityManualInputInfo_PlaceOfServiceName').input(getauthcreationdata.OtherSite)
    * Ele(input.id,'FacilityManualInputInfo_Tin').input(getauthcreationdata.FacilityTaxId)
    * Ele(input.id,'FacilityManualInputInfo_Npi').input(getauthcreationdata.FacilityNPI)


    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep'){ Specialty: #(getauthcreationdata.Specialty)}    

    # Submit the auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}    
    
    # To verify the Type
    * Ele(a.class,'authRequestLink').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType, "isExists")) karate.fail("Auth Link :Auth Request Type is not Genomic/Genetic Treatment")
    * delay(2000)

    # To search Auth on Search page
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)} 
    * delay(2000)
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType, "isExists")) karate.fail("Search Page : Auth Request Type is not Genomic/Genetic Treatment")




@ignore @GlobalRestrictionAuthMultiplePlanEligibilityOneTermedYes
    Scenario: Verify Auth request with Member with Multiple plan eligibility and the 'Is US Access Restricted' flag set as Yes on termed eligibility 
       
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_LP_GlobalRestriction_Set_LimitedAccess)

    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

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
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode).delay(2000)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click().delay(2000)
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
    * print "UM Oncology Pend Review Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")




@ignore @GlobalRestrictionAuthMultiplePlanEligibilityOneActiveNo
Scenario: multiple plan eligibility (one active and one termed) and the Is US Access Restricted flag set as No on the active eligibility
       
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_LP_GlobalRestriction_Set_GlobalAccess)

    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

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
    * print "UM Oncology Pend Review Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    @UMPortal @OncologyPendingReview @BSCMembereligibility
    Scenario: Oncology: Create New Request with custom Selection Supportive Medication Skip Q&A Pending Review Status 
  
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_pendreview_auth_bsc_creation)  
 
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
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetailsMolina') {MemberId : #(getauthcreationdata.MemberId), LastName : #(getauthcreationdata.LastName), FirstName : #(getauthcreationdata.FirstName), DateOfBirth : #(getauthcreationdata.DateOfBirth), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseClassification)
    * Ele(select.partName,'TreatmentMedicationType').select("{}"+getauthcreationdata.TreatmentType)
    * Ele(select.partName,'Ecog').select("{}"+getauthcreationdata.ECOG)

    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

    # Supportive Medication
    # Service Item Cancer Treatment 1ST SET
    * def allPurchaseType = Ele(select.partName,'TypeOfMedication','locateAll')
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allPurchaseType[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse)
    * allDosageValue[0].waitFor().input("150")
    * allNumberOfCycles[0].waitFor().select("{}2")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)


    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep'){ Specialty: #(getauthcreationdata.Specialty)}    

    # Submit the auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}    
   
     # To verify the Type
    * Ele(a.class,'authRequestLink').waitFor().click()
    * switchPage(appUrl +'determination/request/detail')
    * Ele(span.partTxt,getauthcreationdata.TreatmentType).waitFor()
    * if(!Ele(span.partTxt,getauthcreationdata.TreatmentType, "isExists")) karate.fail("Auth Link :Auth Request Type is not Genomic/Genetic Treatment")
    * delay(2000)

