@develop @PPOncology @PPAuthCreation
Feature: Oncology HVA Authorization

  Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

  @PPOncologyHVA
  Scenario: Oncology HVA: Submit New HVA Authorization Request for Risk Payers
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_hva_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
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
    * Ele(label.partTxt,getauthcreationdata.QA9).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[2].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * Ele(label.partTxt,'J9305-INJECTION PEMETREXED 10 MG (ALIMTA)').waitFor().click().delay(3000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click()

   # Service Item Cancer Treatment 1ST SET
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allDosageId = Ele(select.partId,'ServiceItem_Dosage_Id','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse1).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * delay(2000)
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse2).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * delay(2000)
    * allDirectionsForUse[2].waitFor().select("{}"+getauthcreationdata.DirectionForUse3).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * delay(2000)
    * allDosageValue[0].waitFor().input("736.99")
    * selectOption(select.partId,'ServiceItem_Dosage_Id',"{^}300.00")
    * Ele(input.partName, 'ServiceItemViewModels[2].CustomDosageValues').clear().input("1000" + Key.TAB).delay(2000)
    # * allDosageValue[2].waitFor().input("1000")
    * allNumberOfCycles[0].waitFor().select("{}1").script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * delay(2000)
    * allNumberOfCycles[1].waitFor().select("{}5").script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * delay(2000)
    * allNumberOfCycles[2].waitFor().select("{}1").script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * delay(2000)
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * allserviceItemDatePicker[1].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * allserviceItemDatePicker[2].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * waitFor("body").input(Key.ENTER)
 
    # Add additional comment
    * def additionalComment = randomAlphanumeric(10)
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
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(15000)
    * retry(100,3000).waitFor(tag.strong)
    #* match text(tag.strong).trim() == "RECEIVED"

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

    # Validate AADSS Auth Status Message from DB
    # Validate AADSS Auth Status for Approved or Pending Review. Failed tests if error message is displayed
    * replace get_AADSS_auth_status_message.AUTHNUM = refNumber
    * def getAuthStatusMsg = db.readRows(get_AADSS_auth_status_message)
    # If error message by AADSS, fail the test
    * def isError = karate.match('getAuthStatusMsg[*].carepro_Message contains any "%HVA%"').pass
    * if(isError) karate.fail("Error in AADSS Auth Status Message: " + getAuthStatusMsg[0].carepro_Message)
    # If AADSS Auth Status is Approved, log the message
   # * def isApproved = karate.match('getAuthStatusMsg[*].carepro_Message contains any "MedicationRequestFinalized : AADSS Auto Approved"').pass
    #* if(isApproved) karate.log("AADSS Auth Status Message is displayed as expected: " + getAuthStatusMsg[0].carepro_Message)
    # If AADSS Auth Status is Pending Review, log the message
    * def isPendingReview = karate.match('getAuthStatusMsg[*].carepro_Message contains any "AADSS was unable to approve this Auth as it is flagged as HVA : BRE Decision Overturned"').pass
    * if(isPendingReview) karate.log("AADSS Auth Status Message is displayed as expected: " + getAuthStatusMsg[0].carepro_Message)
    * print "UM Oncology AADSS Auth Status Message: " + getAuthStatusMsg[0].carepro_Message
    * print "PP Oncology HVA Pending Clinical Review Auth Generated: "+ refNumber