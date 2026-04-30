@ProviderPortal @PPOncology @parallel=false
Feature: Oncology: Validate Duplicate request submission
     
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

    
@ProviderPortal @OncologyApprovedDupCheck
Scenario: Oncology: Submit New Request with Regimen Selection Clinical Info and Approved Status
    
    # Submit New Request with Regimen Selection Clinical Info for Auto Approved Status and do same to get duplicate alert or error or warning
    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyApproved')  {isVoid: 0}

    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Add Patient Information
    * def PatientMemberID = getauthcreationdata.PatientMemberID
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

    # Validate Duplicate Pop Up 
    * match Ele(div.id,'MedCatDuplicateValidationErrMsg','getText') contains refNumber
    * print "PP Oncology AutoApprove Duplicate Auth Validated: "+ refNumber



@ProviderPortal @OncologyPendingReviewDupCheck
Scenario: Oncology: Submit New Request with Pending Review Status

    # Submit New Request with Regimen Selection Clinical Info for Pending Review Status and do same to get duplicate alert or error or warning
     * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyPendingReview')  {isVoid: 0}
  
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Add Patient Information
    * def PatientMemberID = getauthcreationdata.PatientMemberID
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

    # Validate Duplicate Pop Up 
    * match Ele(div.id,'MedCatDuplicateValidationErrMsg','getText') contains refNumber
    * print "PP Oncology PendingReview Duplicate Auth Validated: "+ refNumber
