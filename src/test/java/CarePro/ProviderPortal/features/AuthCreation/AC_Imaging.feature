@ProviderPortal @PPImaging @PPAuthCreation
Feature: Imaging: Submit New Requests with different Status

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPImagingPendingReview @TestRail-C6440117
Scenario: Imaging: Submit New Request with Pending Review Status with clinical info and no regimen
    # Test Case: Verify new Imaging request submission with clinical information and no regimen selection for Pending Clinical Review status.
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_imaging_pendingreview_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Imaging request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.StaticSiteOfService)
    * delay(5000)

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add Cardiology Primary Service CPT code 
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
    * def additionalComment = randomAlphanumeric(4000)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Validate Expedited Attestation message and add Peer Contact Details
    * Ele(input.id,'expeditedPriority').waitFor().click()
    * delay(3000)
    * def attestation = Ele(div.partTxt,'seriously jeopardize the life or health','getText')
    * match Ele(div.partTxt,'subject the member to severe pain that can be managed adequately only with the requested treatment','getText') == attestation
    * Ele(input.id,'peerContactName').input("Test Name")
    * Ele(input.id,'peerPhoneNumber').input("1231231234")
    * Ele(input.id,'peerPhoneExtension').input("123")

    # Click on Submit button
    * Ele(a.txt,'Submit Request').scroll().waitFor().click().delay(15000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * def refNumber = Ele(td.class,'displayAuthClick','getText')
    * print "PP Imaging Pending Clinical Review Auth Generated: "+ refNumber
    * print "***** Pending Clinical Review Imaging Auth Creation Scenario without regimen selection executed successfully *****"




@PPImagingApproved @TestRail-C6439758
Scenario: Imaging: Submit New Request with Clinical Info , Regimen Selection and Approved Status 
    # Test Case: Verify new Imaging request submission with regimen selection, clinical information for APPROVED status.
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_imaging_approved_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Imaging request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.StaticSiteOfService)
    * delay(5000)

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add Cardiology Primary Service CPT code 
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.StaticDiagnosisCode)
    * Ele(input.id,'searchPrimaryDiagnosis_button').click().delay(3000)
    * Ele(div.partTxt,getauthcreationdata.StaticDiagnosisCode).waitFor().click()
    * Ele(input.id,'btnSelectPrimary').waitFor().click().delay(5000)

    # Clinical Information
    * Ele(label.txt,getauthcreationdata.QA1).scroll().waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA2).scroll().waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA3).scroll().waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA4).scroll().waitFor().click()
    * Ele(label.checkboxitemvalue,'6e315c50-00ee-ea11-a2ee-00505685f608').waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)
    
    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
    
    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(4000)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Request').scroll().waitFor().click().delay(15000)

    # Save reference number into variables
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Imaging Approved Auth Generated: "+ refNumber
    * match text(tag.strong).trim() == "APPROVED"
    * print "***** APPROVED Imaging Auth Creation Scenario with regimen selection and clinical information executed successfully *****"