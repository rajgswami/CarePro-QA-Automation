@develop
Feature: Oncology: UM Portal Oncology Save Draft

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@develop
Scenario: Oncology: Submit New Request with clinical Q&A regimen selection approved status 

    # Supply Data to the created scenario
    * def getOncoApprovedData = db.readRow(UMSQLData.get_um_oncology_approved_auth_creation_static)
 
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Oncology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getOncoApprovedData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getOncoApprovedData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getOncoApprovedData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getOncoApprovedData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getOncoApprovedData.RequestPriority)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getOncoApprovedData.ProviderName)
    * Ele(li.partTxt,getOncoApprovedData.ProviderName +" @ "+getOncoApprovedData.PracticeName).waitFor().click()
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getOncoApprovedData.NetworkName)
    * Ele(input.partName,'SubmittedByName').input(getOncoApprovedData.ProviderLastName)
    * Ele(li.partTxt,getOncoApprovedData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getOncoApprovedData.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getOncoApprovedData.PlaceOfService).delay(3000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getOncoApprovedData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getOncoApprovedData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getOncoApprovedData.Feet)
    * Ele(input.placeholder,'Inches').input(getOncoApprovedData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getOncoApprovedData.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 1.93"


    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getOncoApprovedData.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getOncoApprovedData.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getOncoApprovedData.DiseaseClassification)
    * Ele(select.partName,'TreatmentMedicationType').select("{}"+getOncoApprovedData.TreatmentType)
    * Ele(select.partName,'Ecog').select("{}"+getOncoApprovedData.ECOG)

    # Clinical Q&A
    * Ele(label.partTxt,getOncoApprovedData.QA1).waitFor().click()
    * Ele(label.partTxt,getOncoApprovedData.QA2).waitFor().click()
    * Ele(label.partTxt,getOncoApprovedData.QA3).waitFor().click()
    * Ele(label.partTxt,getOncoApprovedData.QA4).waitFor().click()
   
    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getOncoApprovedData.RegimenName).waitFor().click().delay(4000)
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getOncoApprovedData.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getOncoApprovedData.PurchaseType).delay(3000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click()

    # Service Item Cancer Treatment 1ST SET
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allDirectionsForUse[0].waitFor().select("{}"+getOncoApprovedData.DirectionForUse).delay(2000)
    * allDirectionsForUse[1].waitFor().select("{}"+getOncoApprovedData.DirectionForUse).delay(2000)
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
    * Ele(button.txt,'Next').click().delay(3000)

    # Click on save draft button
    * Ele(button.id,'btnSaveDraft').waitFor().click().delay(3000)
    * print "UM Portal draft saved for " +getOncoApprovedData.Specialty
    * if(!Ele(div.id,'draftQueueGridDiv','isExists')) karate.fail("Draft not saved and not redirected to Draft dashboard")