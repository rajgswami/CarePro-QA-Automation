@devlop @parallel=false @UMAADSSAuthCreation
Feature: Create New AADSS Approved Auth Requests for Oncology

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
@UMOncologyAADSSValidation
Scenario: Create New Approved Auth Request for Oncology

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_aadss_auth_creation)

    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.ProviderName + " @ " + getauthcreationdata.PracticeName).waitFor().click()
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
    * Ele(select.partName,'Ecog').select("{}"+getauthcreationdata.ECOG)

    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA5).waitFor().click()
   # * Ele(label.partTxt,getauthcreationdata.QA6).waitFor().click()
   # * Ele(label.partTxt,getauthcreationdata.QA7).waitFor().click()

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
    * allDosageValue[0].waitFor().input("100000")
    * allDosageValue[1].waitFor().input("2")
    * allNumberOfCycles[0].waitFor().select("{}18")
    * allNumberOfCycles[1].waitFor().select("{}18")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * allserviceItemDatePicker[1].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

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
    * def authStatus = text(tag.strong).trim()
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM Oncology AADSS Auth Generated: "+ refNumber

    # Verify Level D Pathway selected goes for pending review
    * Ele(a.class,'authRequestLink').waitFor().click()
    * delay(5000)
    * switchPage('determination/request/detail')
    * if(authStatus == "APPROVED") karate.log("Activity type 'Approve' subject message is displayed as expected like: " + Ele(td.partTxt,'Approval by AADSS',"getText"))
    # Validate AADSS Auth Status Message from DB
    # Validate AADSS Auth Status for Approved or Pending Review. Failed tests if error message is displayed
    * replace get_AADSS_auth_status_message.AUTHNUM = refNumber
    * def getAuthStatusMsg = db.readRows(get_AADSS_auth_status_message)
    # If error message by AADSS, fail the test
    * def isError = karate.match('getAuthStatusMsg[*].carepro_Message contains any "There was an error while calling AADSS"').pass
    * if(isError) karate.fail("Error in AADSS Auth Status Message: " + getAuthStatusMsg[0].carepro_Message)
    # If AADSS Auth Status is Approved, log the message
    * def isApproved = karate.match('getAuthStatusMsg[*].carepro_Message contains any "MedicationRequestFinalized : AADSS Auto Approved"').pass
    * if(isApproved) karate.log("AADSS Auth Status Message is displayed as expected: " + getAuthStatusMsg[0].carepro_Message)
    # If AADSS Auth Status is Pending Review, log the message
    * def isPendingReview = karate.match('getAuthStatusMsg[*].carepro_Message contains any "AADSS was unable to approve this Auth"').pass
    * if(isPendingReview) karate.log("AADSS Auth Status Message is displayed as expected: " + getAuthStatusMsg[0].carepro_Message)
    * print "UM Oncology AADSS Auth Status Message: " + getAuthStatusMsg[0].carepro_Message


    