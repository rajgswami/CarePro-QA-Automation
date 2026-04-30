@ProviderPortal @PPCardiology @parallel=false @PPAuthCreation @ProcedureMaxUnit 
Feature: Cardiology: Procedure Max Unit Dropdown Selection While Adding New Auth

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')



@PPCardiologyPendingReview @CenteneKY @TestRail:C6439388 @TestRail:C6439390
Scenario: Cardiology: Procedure Max Unit Dropdown Selection While Adding New Auth in Provider Portal
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_pendingreview_wellcare_procedure_max_unit_data)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Cardiology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}ProviderOffice")
    * delay(5000)

    # call Servicing provider common feature to validate 
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPServicingAsSameRequestingProviderPhoneFaxDetails',{ ProviderFullName: getauthcreationdata.ProviderFullName,ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add Cardiology Primary Service CPT code 
    * Ele(input.id,'primaryServiceSearchInput').click().clear().input(getauthcreationdata.CardiologyStaticCPT2).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticCPT2).waitFor().click()
    * Ele(input.id,'diagnosisCodeSearchInput').click().input(getauthcreationdata.CardiologyStaticDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click().delay(3000)
    * Ele(label.partTxt,getauthcreationdata.CardiologyStaticClinicalSceanrio).waitFor().click().delay(3000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)

    # Regimen selection test
    * Ele(td.txt,getauthcreationdata.RegimenName).scroll().waitFor().click().delay(8000)
    * Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT).scroll().waitFor().click().delay(8000)
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(8000)

    # Select Max unit from dropdown
    * Ele(select.partId,'ServiceItem_Quantity').waitFor()
    * selectOption(select.partId,'ServiceItem_Quantity',"{}2")
    * delay(2000)
    
    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ServiceItem)
    * Ele(input.id,'btnSearchServiceItemCardio').click()
    * Ele(span.partTxt,getauthcreationdata.ServiceItem).waitFor().click().delay(3000)
    # Select Max unit from dropdown
    * Ele(select.partId,'ServiceItem_Quantity').waitFor()
    * selectOption(select.partId,'ServiceItem_Quantity',"{}2")
    * delay(2000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(1000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(10)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)
    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(10000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = Ele(tag.strong).getText().trim()
    * print 'Auth Reference number is: ' + refNumber

    # Verify auth request Pending Review and get Reference number
    * call read('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_AuthStatusTracker.feature@searchtheauthjustaftercreation')
    * print "***Working fine***"
