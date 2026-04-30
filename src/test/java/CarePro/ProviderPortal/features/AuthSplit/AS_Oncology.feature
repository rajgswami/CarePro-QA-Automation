@PPOncology
Feature: Oncology: Submit New split auth Requests 

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
    
@ProviderPortal @PPAuthSplit 
Scenario: Oncology: Submit New Request with Regimen Selection for split auth workflow
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_split_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Call Requestingprovider common feature to validate 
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
    * Ele(label.partTxt,getauthcreationdata.QA6).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA7).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA8).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)

    # Add Regimen Medications and Purchase Type
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.MgfMedication).waitFor().click()
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[2].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[3].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(5000)

    # ADD Directions for Use, Dosage Value, Number of Cycles and service Item Date for the regimen medications
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')
    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allNumberOfCycles[0].waitFor().select("{}3")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(2000)
    * dialog(false)
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allNumberOfCycles[1].waitFor().select("{}3")
    * allserviceItemDatePicker[1].waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(2000)
    * dialog(false)
    * allDirectionsForUse[2].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allNumberOfCycles[2].waitFor().select("{}3")
    * allserviceItemDatePicker[2].waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(2000)
    * dialog(false)
    * def doseSelects = Ele(select.partName,'ServiceItemViewModels','locateAll')
    * doseSelects[16].scroll().waitFor().select("{}480.00").delay(2000)
    * allNumberOfCycles[3].waitFor().select("{}3")
    * allserviceItemDatePicker[3].waitFor().input(dateTime.addDaysCurrentDate(5) + Key.ENTER).delay(2000)
    * dialog(false)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(50)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(15000)
    
    # Validate request is split into 2 requests in review and submit page
    * Ele(h3.txt,'Request 1 of 2').scroll().waitFor()
    * if(!Ele(h3.txt,'Request 1 of 2' ,"isExists")) karate.fail("Request 1 of 2 not displayed on review and submit page")
    * if(!Ele(h3.txt,'Request 2 of 2' ,"isExists")) karate.fail("Request 2 of 2 not displayed on review and submit page")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(15000)
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)

    # Add requesting provider details
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()

    # Validate split auth request 
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * def refNumber = Ele(td.class,'displayAuthClick','getText')
    * Ele(td.class,'displayAuthClick').click().delay(3000)
    * if(!Ele(a.partTxt,'Related Auths:' ,"isExists")) karate.fail("Related Auths not displayed on review and submit page")
    * def newauthgenerated = Ele(a.class,'relatedAuthLink','getText')
    * print "PP Oncology Split Auth Generated: "+ refNumber + " and " + newauthgenerated

    # Clean the realated Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Oncology Related Auth Generated voided via API "+ newauthgenerated






