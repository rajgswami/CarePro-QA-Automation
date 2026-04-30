@develop @PPOncology @parallel=false
Feature: Oncology: ReOrder auth requests Exit Workflow

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPOncologyReOrderExitWorkflow
Scenario: Oncology: ReOrder Approved Expiring Auth Treatment via Home Page Expiring auths tab

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_approved_auth_creation_data)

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
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})
    
    # Provide Feet Inches and LBS
    * Ele(input.partId,'HeightFeet').scroll().waitFor().input(getauthcreationdata.Feet)
    * Ele(input.partId,'HeightInches').input(getauthcreationdata.Inches)
    * Ele(input.partId,'Weight').input(getauthcreationdata.Lbs)

    # Validate User will not see cancel button while add new request from step 1
    * if(Ele(a.txt,'Cancel','isExists')) karate.fail("cancel button is visible at step 1")   
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)

    # Add Disease Category and Diagnosis Code 
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.DiseaseCategoryName)
    * Ele(input.id,'diagnosisSearchInput').click().input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.txt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * selectOption(select.partData,'SelectedTreatmentType',"{}"+getauthcreationdata.SelectedTreatmentType)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)

    # Clinical Information
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()

    # Validate User will not see cancel button while add new request from step 2
    * if(Ele(a.txt,'Cancel','isExists')) karate.fail("cancel button is visible at step 2")  
    * Ele(a.id,'Next').scroll().waitFor().click().delay(9000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * delay(3000)
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(5000)
 
    # Supportive Medication
    * Ele(input.partName,'DirectionsForUse').click()
    * Ele(li.txt,'+ More DFUs').waitFor().click()
    * Ele(li.txt,'3 TIMES A WEEK').waitFor().click()
    * Ele(input.partName,'ServiceItem.Dosage.Value').input('100')
    * selectOption(select.partName,'NumberOfCycles',"{}1")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Validate User will not see cancel button while add new request from step 3
    * if(Ele(a.txt,'Cancel','isExists')) karate.fail("cancel button is visible at step 3")
    * Ele(a.id,'Next').click().delay(10000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click().delay(10000)

    # Validate User will not see cancel button while add new request from step 5
    * if(Ele(a.txt,'Cancel','isExists')) karate.fail("cancel button is visible at step 5")
    * Ele(a.partTxt,'Validate Request').click().delay(15000)

    # Validate User will not see cancel button while add new request from step 6
    * if(Ele(a.txt,'Cancel','isExists')) karate.fail("cancel button is visible at step 6")
    * print "User will not see cancel button while add new request from step 1 to step 6"     
 
    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(20000)

    # Save reference number into variable
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Oncology Approved Auth Generated: "+ refNumber
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click().delay(10000)
 
    # Go to Expiring Auths Tab and Perform ReOrder on our auth
    * Ele(span.txt,'Expiring Auths').scroll().waitFor().click().delay(10000)
    * Ele(button.txt,'Reorder').waitFor().click().delay(10000)

    # Reorder Auth request & Validate the Cancel button at step 1
    * Ele(input.id,'ServiceRequest_ClinicalInfo_Weight').input('300' + Key.ENTER)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(5000)
    * Ele(a.id,'validateRequest').scroll().click().delay(3000)
    * Ele(a.txt,'Cancel').scroll().click().delay(3000)

    # Validate User will be navigated to the home page from step 1
    * if(!Ele(a.txt,'Home','isExists')) karate.fail("User is not navigated to the home page")

    # Validate the Cancel button at step 2
    * Ele(span.txt,'Expiring Auths').scroll().waitFor().click().delay(1000)
    * Ele(button.txt,'Reorder').waitFor().click().delay(1000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_Weight').input('300' + Key.ENTER)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(5000)
    * Ele(a.id,'validateRequest').scroll().click().delay(3000)
    * Ele(button.txt,'Continue').scroll().click().delay(3000)
    * Ele(label.txt,'More than 60 days ago').scroll().click().delay(3000)    
    * Ele(a.txt,'Cancel').scroll().click().delay(3000)

    # Validate User will be navigated to the home page from step 2
    * if(!Ele(a.txt,'Home','isExists')) karate.fail("User is not navigated to the home page")

    # Validate the Cancel button at step 3
    * Ele(span.txt,'Expiring Auths').scroll().waitFor().click().delay(1000)
    * Ele(button.txt,'Reorder').waitFor().click().delay(1000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_Weight').input('300' + Key.ENTER)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(5000)
    * Ele(a.id,'validateRequest').scroll().click().delay(3000)
    * Ele(button.txt,'Continue').scroll().click().delay(3000)
    * Ele(label.txt,'More than 60 days ago').scroll().click().delay(3000)
    * Ele(a.txt,'Next').scroll().click().delay(3000)
    * Ele(a.txt,'Cancel').scroll().click().delay(3000)

    # Validate User will be navigated to the home page from step 3
    * if(!Ele(a.txt,'Home','isExists')) karate.fail("User is not navigated to the home page")
    * print "PP Oncology Approved Auth Reorder Cancelled at step 1,2,3"

    # Clean the Reordered Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus') {authReqName : #(refNumber)}
    * print "PP Oncology New Reordered Approved Auth Voided via API "+ refNumber