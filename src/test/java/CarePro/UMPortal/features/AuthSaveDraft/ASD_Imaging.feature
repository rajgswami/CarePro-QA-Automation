@develop
Feature: Imaging: UM Portal Imaging Save Draft

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@develop
Scenario: Imaging: UM Portal Imaging Save Draft 


    # Supply Data to the created scenario
    * def getImagingApprovedData = db.readRow(UMSQLData.get_um_imaging_approved_auth_creation)

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Imaging request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getImagingApprovedData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getImagingApprovedData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getImagingApprovedData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getImagingApprovedData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getImagingApprovedData.RequestPriority)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getImagingApprovedData.ProviderName)
    * Ele(li.partTxt,getImagingApprovedData.ProviderName +" @ "+getImagingApprovedData.PracticeName).waitFor().click()
    * Ele(input.partName,'SubmittedByName').input(getImagingApprovedData.ProviderLastName)
    * Ele(li.partTxt,getImagingApprovedData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getImagingApprovedData.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getImagingApprovedData.SiteOfService)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getImagingApprovedData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getImagingApprovedData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getImagingApprovedData.Feet)
    * Ele(input.placeholder,'Inches').input(getImagingApprovedData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getImagingApprovedData.Lbs + Key.TAB)

    # Add clinical Information like primary service and diagnocode
    * Ele(input.partName,'DiagnosisCodeDesc').input(getImagingApprovedData.DiagnosisCode)
    * Ele(li.partTxt,getImagingApprovedData.DiagnosisCode).waitFor().click().delay(6000)
    
    # Clinical Q&A
    * Ele(label.partTxt,getImagingApprovedData.QA1).waitFor().click()
    * Ele(label.txt,getImagingApprovedData.QA2).waitFor().click()
    * Ele(label.txt,getImagingApprovedData.QA3).waitFor().click()
    * Ele(label.txt,getImagingApprovedData.QA4).waitFor().click()
    * Ele(label.checkboxitemvalue,'6e315c50-00ee-ea11-a2ee-00505685f608').waitFor().click().delay(3000)

    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click().delay(6000)

    # Regimen Selection
    * Ele(tblCell.partTxt,getImagingApprovedData.RegimenName).waitFor().click().delay(6000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click().delay(3000)

    # Click on save draft button
    * Ele(button.id,'btnSaveDraft').waitFor().click().delay(3000)
    * print "UM Portal draft saved for " +getImagingApprovedData.Specialty
    * if(!Ele(div.id,'draftQueueGridDiv','isExists')) karate.fail("Draft not saved and not redirected to Draft dashboard")