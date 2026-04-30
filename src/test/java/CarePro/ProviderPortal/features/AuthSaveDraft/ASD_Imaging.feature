@Imaging
Feature: Imaging: Create New Requests and Start Over and save drafts

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@ImagingSaveDraft @Develop
Scenario: Imaging: New Request Save Draft Validation

     
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_imaging_pendingreview_auth_creation_data)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Imaging request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click().delay(5000)
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * delay(5000)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)
   
    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.StaticSiteOfService)
    * delay(5000)

    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getauthcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(8000)
    * Ele(a.id,'Next').scroll().waitFor().click()

    # Add Diagnosis Code 
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.StaticDiagnosisCode)
    * Ele(input.id,'searchPrimaryDiagnosis_button').click().delay(3000)
    * Ele(div.partTxt,getauthcreationdata.StaticDiagnosisCode).waitFor().click()
    * Ele(input.id,'btnSelectPrimary').waitFor().click().delay(5000)

    # Clinical Information
    * Ele(label.txt,getauthcreationdata.ImagingIntent).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RequestedService).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Acknowledge).scroll().waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ProcedureCode)
    * Ele(input.id,'btnSearchServiceItemCardio').click()
    * Ele(span.partTxt,getauthcreationdata.ProcedureCode).waitFor().click().delay(3000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(15)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Start Over button on Review and Submit page
    * Ele(input.id,'startOverButton').waitFor().click().delay(5000)
   
    # Start request creation again from Demographics Page
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
    * delay(3000)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click().delay(5000)
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * delay(5000)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)
   
    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.StaticSiteOfService)
    * delay(5000)

    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getauthcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(8000)
    * Ele(a.id,'Next').scroll().waitFor().click()

    # Add Diagnosis Code
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.StaticDiagnosisCode)
    * Ele(input.id,'searchPrimaryDiagnosis_button').click().delay(3000)
    * Ele(div.partTxt,getauthcreationdata.StaticDiagnosisCode).waitFor().click()
    * Ele(input.id,'btnSelectPrimary').waitFor().click().delay(5000)

    # Clinical Information
    * Ele(label.txt,getauthcreationdata.ImagingIntent).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RequestedService).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Acknowledge).scroll().waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ProcedureCode)
    * Ele(input.id,'btnSearchServiceItemCardio').click()
    * Ele(span.partTxt,getauthcreationdata.ProcedureCode).waitFor().click().delay(3000)

    # Add additional comment and click Next button
    * def additionalComment = randomAlphanumeric(15)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Save Draft button
    * Ele(input.id,'saveDraft').waitFor().click().delay(5000)
    * dialog(true)
    * delay(3000)

    # Click on Home Icon to open Home Page
    * Ele(a.txt,'Home').waitFor().scroll().click()
    * delay(300)

    # Authorization Advance search with Filter option for Oncology
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName) 
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)    
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdata.NetworkName)
    
    # Add Patient Information and search Draft
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdata.PatientMemberID)
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click().delay(2000)
    * Ele(span.partTxt,'Saved Drafts').scroll().click()
    * delay(2000)
    * if(!Ele(td.txt,getauthcreationdata.PatientMemberID,"isExists")) karate.fail("Draft Not Found for Member ID")
    * print "PP Draft saved successfully for " +getauthcreationdata.SpecialtyName