@Oncology 
Feature: Oncology: Auth Split 

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMPortal @UMAuthSplit
Scenario: Auth Split workflow with Bone Agents and Cancer Hormone Treatment

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(UMSQLData.get_um_oncology_genomic_medicationtypechange_countycare_auth_creation) 
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG with No Clinical QnA
    * def Diagnosis = 'C25.2 - MALIGNANT NEOPLASM TAIL OF PANCREAS for Pancreas of Bone Agents'
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode2).delay(3000)
    * Ele(li.partTxt,Diagnosis).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory2)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType2)
    * selectOption(select.partName,'Ecog',"{}"+getauthcreationdata.ECOG)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(2000)
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.MgfMedication)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click().delay(1000)
    * Ele(span.partTxt,getauthcreationdata.ServiceItemText2).waitFor().click().delay(2000)

    # # Add Directions for Use, Dosage Value, Number of Cycles and service Item Date for the medications
    * def allPurchaseType = Ele(select.partName,'TypeOfMedication','locateAll')
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allDosageValue2 = Ele(select.partId,'ServiceItem_Dosage_Id','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')
    * allPurchaseType[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse)
    * allDosageValue[0].waitFor().input("150")
    * allNumberOfCycles[0].waitFor().select("{}2")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * allPurchaseType[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).script("_.dispatchEvent(new Event('change', { bubbles: true}))")
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse)
    * allDosageValue2[0].waitFor().select("{}480.00")
    * allNumberOfCycles[1].waitFor().select("{}2")
    * allserviceItemDatePicker[1].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # Validate request is split into 2 requests in review and submit page
    * Ele(h3.txt,'Request 1 of 2').scroll().waitFor()
    * if(!Ele(h3.txt,'Request 1 of 2' ,"isExists")) karate.fail("Request 1 of 2 not displayed on review and submit page")
    * if(!Ele(h3.txt,'Request 2 of 2' ,"isExists")) karate.fail("Request 2 of 2 not displayed on review and submit page")

    # Submit the auth
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSplitAuthPendingReview' )  

    # To verify Authorization Split
    * Ele(a.class,'authRequestLink').waitFor().scroll().click().delay(6000)
    * switchPage(appUrl +'determination/request/detail')
    * if(!Ele(td.txt,'Authorization Split' ,"isExists")) karate.fail("Authorization Split not displayed in the request details page")
    * if(!Ele(td.txt,'This request contains another split request .' ,"isExists")) karate.fail("This request contains another split request not displayed in the request details page")
    * if(!Ele(a.txt,'Related Auths:' ,"isExists")) karate.fail("Related Auths: not displayed in the request details page")
    
    # Clean the realated Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(refNumber2)}



    

    



