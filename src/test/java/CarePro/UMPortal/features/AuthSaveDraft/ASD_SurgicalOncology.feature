@develop
Feature: SurgicalOncology: UM Portal Surgical Oncology Save Draft
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    

@develop
Scenario: SurgicalOncology: UM Portal Surgical Oncology Save Draft
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_surgoncapproved_auth_creation_data)
 
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.SpecialtyName).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(input.partId,'IsPatientInOffice').click()

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').scroll().input(getauthcreationdata.ProviderFullName)
    * Ele(li.partTxt, getauthcreationdata.ProviderFullName +" @ "+getauthcreationdata.PracticeName).waitFor().click()
    * Ele(select.partName,'SelectedNetworkId').select("{}"+getauthcreationdata.NetworkName)
    * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.ContactTitle)
    * Ele(input.partId,'IsPerformingProcedure').click().delay(5000)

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
    * Ele(input.partName,'ExternalId').scroll().input(getauthcreationdata.PatientMemberID)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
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
    * Ele(button.txt,'Next').click().delay(3000)

    # Click on save draft button
    * Ele(button.id,'btnSaveDraft').waitFor().click().delay(3000)
    * print "UM Portal draft saved for " +getauthcreationdata.Specialty
    * if(!Ele(div.id,'draftQueueGridDiv','isExists')) karate.fail("Draft not saved and not redirected to Draft dashboard")
