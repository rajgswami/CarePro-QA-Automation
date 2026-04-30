@develop @PPCardiology @parallel=false @PPAuthCreation
Feature: Cardiology: Submit New Requests with different Status

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPCardiologyAutoApprovedValidation
Scenario: Cardiology: Submit New Request with Approved Status with regimen selection
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_approved_auth_creation_data)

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
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)
    * delay(3000)

    # call Servicing provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPServicingProviderPracticePhoneFaxDetails',{ ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch,ServicingProviderName : getauthcreationdata.ServicingProviderName, NetworkName: getauthcreationdata.NetworkName , ServicingProviderPractice: getauthcreationdata.ServicingProviderPractice})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add Cardiology Primary Service CPT code 
    * Ele(input.id,'primaryServiceSearchInput').click().input(getauthcreationdata.CardiologyStaticCPT).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticCPT).waitFor().click()
    * Ele(input.id,'diagnosisCodeSearchInput').click().input(getauthcreationdata.CardiologyStaticDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click()
    * Ele(label.txt,getauthcreationdata.CardiologyStaticClinicalSceanrio).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)

    # Service Group & Recomended Procedure Selection 
    * Ele(td.txt,getauthcreationdata.CardiologyServiceGroup).waitFor().click()
    
    # Call data as per environment
    * def dataloop = 
    """
        function()
        {
            if(env =='qa')
            {  
                Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT).waitFor().click() 
            }
            if(env =='pte')
            {
                Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT).waitFor().click()
                Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT2).waitFor().click()
            }
            else if(env =='prod')
            {
                
            }    
        }
    """
    *  call dataloop

    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Validate Submit Approved Auth
    * call read('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_AuthValidateSubmit.feature@PPValidateSubmitApprovedAuthandcatchauthnumber') {SpecialtyName: getauthcreationdata.SpecialtyName}

    # search and open auth  
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_AuthValidateSubmit.feature@PPASTSearchlatestauthofprovider',{SpecialtyName: getauthcreationdata.SpecialtyName, ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult: getauthcreationdata.ProviderSearchResult})
    
    # valdiate the filled info inside auth UI
    * if(!Ele(td.txt,'33285',"isExists")) karate.fail("Requested Services not displayed right on UI")
    * if(!Ele(td.txt,'Authorization status: Service Request Finalized',"isExists")) karate.fail("Approved Auth status not displayed right on UI")
    * if(!Ele(div.txt,'Provider Office',"isExists")) karate.fail("Site of service data not displayed right on UI")
    * if(!Ele(label.txt,'03/28/2025',"isExists")) karate.fail("Date of service data not displayed right on UI")
    * if(!Ele(label.txt,'03/27/2025',"isExists")) karate.fail("Submitted to Evolent data not displayed right on UI")
   



@PPCardiologyPendingReviewValidation
Scenario: Cardiology: Submit New Request with Pending Review Status with regimen selection
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_pendingreview_auth_creation_data)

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
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPServicingProviderPracticePhoneFaxDetails',{ ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch,ServicingProviderName : getauthcreationdata.ServicingProviderName, NetworkName: getauthcreationdata.NetworkName , ServicingProviderPractice: getauthcreationdata.ServicingProviderPractice})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add Cardiology Primary Service CPT code 
    * Ele(input.id,'primaryServiceSearchInput').click().input(getauthcreationdata.CardiologyStaticCPT).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticCPT).waitFor().click()
    * Ele(input.id,'diagnosisCodeSearchInput').click().input(getauthcreationdata.CardiologyStaticDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click()
    * Ele(input.id,'NoQnACheck').waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ServiceItem)
    * Ele(input.id,'btnSearchServiceItemCardio').click()
    * Ele(span.partTxt,getauthcreationdata.ServiceItem).waitFor().click().delay(3000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Validate Submit PendingReview Auth
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_AuthValidateSubmit.feature@PPValidateSubmitPenndingReviewAuth')

    # search and open auth  
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_AuthValidateSubmit.feature@PPASTSearchlatestauthofprovider',{SpecialtyName: getauthcreationdata.SpecialtyName, ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult: getauthcreationdata.ProviderSearchResult})
    
    # valdiate the filled info inside auth UI
    * if(!Ele(td.txt,getauthcreationdata.CardiologyStaticCPT,"isExists")) karate.fail("Requested Services not displayed right on UI")
    * if(!Ele(td.txt,'Authorization status: IC Request Received',"isExists")) karate.fail("Approved Auth status not displayed right on UI")
    * if(!Ele(div.txt,'Provider Office',"isExists")) karate.fail("Site of service data not displayed right on UI")
    * if(!Ele(label.txt,'03/28/2025',"isExists")) karate.fail("Date of service data not displayed right on UI")
    * if(!Ele(label.txt,'03/27/2025',"isExists")) karate.fail("Submitted to Evolent data not displayed right on UI")
   




