@UMPortal @parallel=false @UMAuthCreation
Feature: Create New Auth Requests with with Level D Pathway Selected Medication for Oncology
Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
@UMOncologyLevelDAADSSValidation
Scenario: Create New Request with Level D Pathway Selected Medication for Oncology

   # Supply Data to the created scenario
   * def getauthcreationdata = db.readRow(UMSQLData.get_um_onco_aads_levelD_pending)
 
   # Define after sceanrio for deleting auth in case of failrue and post execution
   * def isVoid = karate.get('isVoid',1)
   * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

   # Login to UM portal application
   * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

   # call General Information common feature to validate 
   * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click()
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.RequestingNetworkName).delay(2000)
    * Ele(input.partName,'SubmittedByName').waitFor().input(getauthcreationdata.ProviderLastName).delay(2000)
    * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle).delay(2000)

   # Select Place of Service
   * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(3000) 

   # Add Patient Information
   * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }

   # Add clinical Information like Diagnosis code ECOG
   * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode).delay(3000)
   * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
   * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseClassification).delay(2000)
   * Ele(select.partName,'TreatmentMedicationType').select("{}"+getauthcreationdata.TreatmentType).delay(2000)
   * Ele(select.partName,'Ecog').select("{}"+getauthcreationdata.ECOG).delay(2000)

   # Clinical Q&A
   * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA5).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA6).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA7).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA8).waitFor().click()
   * Ele(label.partTxt,getauthcreationdata.QA9).waitFor().click()
  
   # Find Regimen
   * Ele(button.id,'findRegimensButton').waitFor().click()

   # Regimen Selection
   * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(4000)
   * Ele(select.class,'regimenMedPurchaseTypeSelect').waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
   * Ele(button.id,'btnUseThisRegimen').waitFor().click()

   # Service Item Cancer Treatment 1ST SET
   * Ele(select.partName,'DirectionsForUse').select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
   * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input(getauthcreationdata.DosageValue).delay(2000)
   * Ele(select.partName,'NumberOfCycles').waitFor().select("{}1")
   * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

   # Add additional comment
   * def additionalComment = randomAlphanumeric(100)
   * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

   # Click on Next button
   * Ele(button.txt,'Next').click()

   # wait for review submit page
   * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
   
   # Click on Submit button
   * Ele(button.txt,'Submit').waitFor().click()

   # Save reference number into variable
   * retry(100,3000).waitFor(tag.strong)
   * Ele(a.class,'authRequestLink').waitFor().delay(3000)
   * def refNumber = Ele(a.class,'authRequestLink','getText')
   * print "UM Oncology Pending Auth Generated: "+ refNumber

   # Verify Level D Pathway selected goes for pending review
   * match text(tag.strong).trim() == "PENDING REVIEW"
   * Ele(a.class,'authRequestLink').waitFor().click()
   * delay(5000)
   * switchPage('determination/request/detail')
   * delay(2000)
   * if(!Ele(td.txt,'Level D Pathway selected',"isExists")) karate.fail("Level D Pathway not selected")
   * if(!Ele(span.txt,'Level D Pathway',"isExists")) karate.fail("LevelD Pathway is not selected")
   
   