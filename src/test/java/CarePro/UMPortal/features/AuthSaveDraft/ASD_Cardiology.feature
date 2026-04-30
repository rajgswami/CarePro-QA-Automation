@develop
Feature: Cardiology: UM Portal cardiology Save Draft

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
@develop
Scenario: Cardiology: UM Portal cardiology Save Draft
    
    # Supply Data to the created scenario
    * def getCardioApprovedData = db.readRow(UMSQLData.get_um_cardiology_approved_auth_creation)
 
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
    
    # Create New cardiology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getCardioApprovedData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getCardioApprovedData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getCardioApprovedData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getCardioApprovedData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getCardioApprovedData.RequestPriority)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getCardioApprovedData.ProviderName).delay(5000)
    * Ele(li.partTxt,getCardioApprovedData.ProviderName +" @ "+getCardioApprovedData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SubmittedByName').input(getCardioApprovedData.ProviderLastName)
    * Ele(li.partTxt,getCardioApprovedData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getCardioApprovedData.PrimaryContactTitle)
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)
   
    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getCardioApprovedData.SiteOfService).delay(3000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getCardioApprovedData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getCardioApprovedData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getCardioApprovedData.Feet)
    * Ele(input.placeholder,'Inches').input(getCardioApprovedData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getCardioApprovedData.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.95"

    # Add clinical Information like primary service and Dx Code
    * Ele(input.partName,'PrimaryServiceCodeDesc').scroll().input(getCardioApprovedData.PrimaryService)
    * Ele(li.partTxt,getCardioApprovedData.PrimaryService).waitFor().click()
    * Ele(input.partName,'DiagnosisCodeDesc').input(getCardioApprovedData.DiagnosisCode)
    * Ele(li.partTxt,getCardioApprovedData.DiagnosisCode).waitFor().click()
    * Ele(label.id,'b5d98275-b150-ed11-a2f5-00505685e721').waitFor().click()

    # Add clinical Information
    * Ele(button.id,'findRegimensButton').waitFor().click()
    * Ele(tblCell.partTxt,getCardioApprovedData.RegimenName).waitFor().click().delay(3000)
    * Ele(input.value,'4e5ebe18-9382-eb11-a2e3-005056859d98').waitFor().scroll().click()
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(8000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    
    # Click on Next button
    * Ele(button.txt,'Next').click()

    # Click on save draft button
    * Ele(button.id,'btnSaveDraft').waitFor().click().delay(3000)
    * print "UM Portal draft saved for " +getCardioApprovedData.Specialty
    * if(!Ele(div.id,'draftQueueGridDiv','isExists')) karate.fail("Draft not saved and not redirected to Draft dashboard")