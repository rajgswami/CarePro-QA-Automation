@develop 
Feature: Radiation Oncology: UM Portal Radiation Oncology Save Draft

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@develop
Scenario: Radiation Oncology: UM Portal Radiation Oncology Save Draft


    # Supply Data to the created scenario
    * def getRadOncApprovedData = db.readRow(UMSQLData.get_um_radonc_approved_auth_creation)
 
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Radiation Oncology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRadOncApprovedData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRadOncApprovedData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRadOncApprovedData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getRadOncApprovedData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRadOncApprovedData.RequestPriority)
    * Ele(input.partId,'IsPatientInOffice').click()

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getRadOncApprovedData.ProviderName)
    * Ele(li.partTxt, getRadOncApprovedData.ProviderName +" @ "+getRadOncApprovedData.PracticeName).waitFor().click()
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getRadOncApprovedData.NetworkName)
    * Ele(input.partName,'SubmittedByName').input(getRadOncApprovedData.ProviderLastName)
    * Ele(li.partTxt,getRadOncApprovedData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRadOncApprovedData.PrimaryContactTitle)
    * Ele(input.partId,'IsPerformingProcedure').click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().select("{}"+getRadOncApprovedData.SiteOfService).delay(3000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getRadOncApprovedData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRadOncApprovedData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getRadOncApprovedData.Feet)
    * Ele(input.placeholder,'Inches').input(getRadOncApprovedData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRadOncApprovedData.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.85"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getRadOncApprovedData.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getRadOncApprovedData.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getRadOncApprovedData.DiseaseClassification)

    # Clinical Q&A
    * Ele(label.partTxt,getRadOncApprovedData.QA1).waitFor().click()
    * Ele(label.partTxt,getRadOncApprovedData.QA2).waitFor().click()
    * Ele(label.partTxt,getRadOncApprovedData.QA3).waitFor().click()
    
    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getRadOncApprovedData.RegimenName).waitFor().click().delay(6000)
    * Ele(label.partTxt,getRadOncApprovedData.TreatmentModality).waitFor().click()
    * Ele(label.partTxt,getRadOncApprovedData.TreatmentModality2).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Treatment Start Date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(140)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(5000)

    # Click on Next button
    * Ele(button.txt,'Next').click().delay(3000)

    # Click on save draft button
    * Ele(button.id,'btnSaveDraft').waitFor().click().delay(3000)
    * print "UM Portal draft saved for " +getRadOncApprovedData.Specialty
    * if(!Ele(div.id,'draftQueueGridDiv','isExists')) karate.fail("Draft not saved and not redirected to Draft dashboard")