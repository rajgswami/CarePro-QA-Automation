 @PPOncology @PPAuthCreation
Feature: Oncology: Submit New Requests with different Status

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@ProviderPortal @PPOncologyApproved @CenteneOH @HumanaNational @TestRail-C6439373
Scenario: Oncology: Submit New Request with Regimen Selection Clinical Info and Approved Status
    # Test Case: Verify new Oncology request submission with regimen selection, clinical information for APPROVED status.
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_approved_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})
    
    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(5000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Clinical Information
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA5).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * delay(3000)
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(5000)
 
    # Supportive Medication
    * Ele(input.partName,'DirectionsForUse').click()
    * Ele(li.txt,getauthcreationdata.DirectionForUse).waitFor().click()
    * selectOption(select.partName,'NumberOfCycles',"{}2")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click()

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(15000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(25000)

    # Save reference number into variable
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Oncology Approved Auth Generated: "+ refNumber
    * match text(tag.strong).trim() == "APPROVED"
    * print "*** APPROVED Oncology Auth Creation Scenario with regimen selection and clinical information executed successfully ***"




@ProviderPortal @PPOncologyPendingReview @CenteneOH @HumanaNational @TestRail-C6440114
Scenario: Oncology: Submit New Request with Pending Review Status
    # Test Case: Verify new Oncology request submission with clinical information, for Pending Clinical Review status
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_pendingreview_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(5000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Clinical Information
    * Ele(label.txt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA5).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA6).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA7).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # # Tell system  No Thanks - I will select my own treatment
    # * Ele(input.value,' No Thanks - I will select my own treatment').waitFor().click().delay(3000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.AnotherMedication)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.AnotherMedication).waitFor().click().delay(9000)

    # Supportive Medication
    * selectOption(select.id,'ServiceItemViewModels_0__ServiceItem_TypeOfMedication',"{}"+getauthcreationdata.PurchaseType)
    * Ele(input.partName,'DirectionsForUse').click()
    * Ele(li.txt,getauthcreationdata.DirectionForUse).waitFor().click().delay(3000)
    * Ele(input.partId,'CustomDosageValues').click().input("121.09")
    * selectOption(select.partName,'NumberOfCycles',"{}2")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(180)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(9000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.txt,'Validate Request').click().delay(15000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Validate Expedited Attestation message and add Peer Contact Details
    * Ele(input.id,'expeditedPriority').click()
    * def attestation = Ele(div.partTxt,'seriously jeopardize the life or health','getText')
    * match Ele(div.partTxt,'subject the member to severe pain that can be managed adequately only with the requested treatment','getText') == attestation
    * delay(3000)
    * Ele(input.id,'peerContactName').input("Test Name")
    * Ele(input.id,'peerPhoneNumber').input("1231231234")
    * Ele(input.id,'peerPhoneExtension').input("123")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(25000)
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
    * print "PP Oncology Pending Clinical Review Auth Generated: "+ refNumber
    * print "*** Pending Clinical Review Oncology Auth Creation Scenario with clinical information executed successfully ***"




@PPOncologyNCHAcknowledgement @ignore
Scenario: Oncology: Submit New Request with Regimen Selection Clinical Info to NCH Acknowledgement status 
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_nchacknowledged_auth_creation_data)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})
   
    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(5000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    # * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    # * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * delay(3000)
    * selectOption(select.partData,'SelectedDiagnosis',"{}"+getauthcreationdata.DiagnosisCode)
    * delay(3000)
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    
    # Add Allergies comment
    * def AllergiesComment = randomAlphanumeric(10)
    * Ele(textarea.partName,'OtherAllergy').scroll().input(AllergiesComment).delay(2000)

    # Add Comorbidities  comment
    * def ComorbiditiesComment = randomAlphanumeric(22)
    * Ele(textarea.partName,'OtherComorbidities').scroll().input(ComorbiditiesComment).delay(2000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Clinical Information
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    # * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * delay(3000)
    # * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(5000)
 
    # Supportive Medication
    # * Ele(input.partName,'DirectionsForUse').click()
    # * Ele(li.txt,getauthcreationdata.DirectionForUse).waitFor().click()
    # * selectOption(select.partName,'NumberOfCycles',"{}3")
    # * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(5000)

    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse2).delay(2000)
    # * allDosageValue[0].waitFor().input("1")
    # * match allDosageValue[0].waitFor().getText() ==  "2084.06"
    * allNumberOfCycles[0].waitFor().select("{}3")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(2000)
    * dialog(false)
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    # * match allDosageValue[1].waitFor().getText() ==  "25.26"
    # * allDosageValue[1].waitFor().input("2")
    * allNumberOfCycles[1].waitFor().select("{}3")
    * allserviceItemDatePicker[1].waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(2000)
    * dialog(false)
    * delay(3000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(15000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(15000)

    # Save reference number into variable
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Oncology Approved Auth Generated for generating acknowledgement auth: "+ refNumber
    * match text(tag.strong).trim() == "APPROVED"


    # Create New request with same data to get acknowledged auth
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})
   
    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})
    
    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(5000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    # * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    # * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * delay(3000)
    * selectOption(select.partData,'SelectedDiagnosis',"{}"+getauthcreationdata.DiagnosisCode)
    * delay(3000)
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    
    # Add Allergies comment
    * def AllergiesComment = randomAlphanumeric(10)
    * Ele(textarea.partName,'OtherAllergy').scroll().input(AllergiesComment).delay(2000)

    # Add Comorbidities  comment
    * def ComorbiditiesComment = randomAlphanumeric(22)
    * Ele(textarea.partName,'OtherComorbidities').scroll().input(ComorbiditiesComment).delay(2000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Clinical Information
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    # * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * delay(3000)
    # * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(5000)
 
    # # Supportive Medication
    # * Ele(input.partName,'DirectionsForUse').click()
    # * Ele(li.txt,getauthcreationdata.DirectionForUse).waitFor().click()
    # * selectOption(select.partName,'NumberOfCycles',"{}3")
    # * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(100) + Key.ENTER).delay(5000)
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse2).delay(2000)
    # * allDosageValue[0].waitFor().input("1")
    # * match allDosageValue[0].waitFor().getText() ==  "2084.06"
    * allNumberOfCycles[0].waitFor().select("{}3")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.addDaysCurrentDate(100) + Key.ENTER).delay(5000)
    * dialog(false)
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    # * match allDosageValue[1].waitFor().getText() ==  "25.26"
    # * allDosageValue[1].waitFor().input("2")
    * allNumberOfCycles[1].waitFor().select("{}3")
    * allserviceItemDatePicker[1].waitFor().input(dateTime.addDaysCurrentDate(100) + Key.ENTER).delay(5000)
    * dialog(false)
    * delay(3000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(15000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(25000)
    * delay(90000)

    # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Oncology Request Acknowledged Auth generated: "+ newauthgenerated

    # Verify auth request pending review and get Reference number
    # Feature - CheckRoccuringMedCCICommercial is disabled , below Acknowledged status will be replaced with Approved status
    # Hence changing the print statements with Approved status
    # match text(tag.strong).trim() == "Request Acknowledged" 
    * match text(tag.strong).trim() == "APPROVED" 
    
    # Clean the NchAknwledged Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Oncology Approved Auth Request Generated Voided via API "+ newauthgenerated
