
Feature: Cardiology: Validate Duplicate request submission

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@CardiologyAutoApprovedDupCheck
Scenario: Cardiology: Submit duplicate Request with approved status and validate duplicate request message

    # create auto approve auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyAutoApproved')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_approved_auth_creation_data)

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
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click().delay(3000)
    * Ele(label.txt,getauthcreationdata.CardiologyStaticClinicalSceanrio).waitFor().click().delay(3000)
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
    
        }
    """
    *  call dataloop

     # Add Regimen
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
     # Add Treatment StartDate
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(7000)

   # Validate Duplicate Pop Up 
    * match Ele(div.id,'validationErrorModalWindow','getText') contains refNumber
    * print "PP Cardiology PendReview Duplicate Auth Validated: "+ refNumber
   


   
@CardiologyPendReviewDupCheck
Scenario: Cardiology: Submit duplicate Request with pending review status and validate duplicate request message

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyPendingReview')  {isVoid: 0}
 
     # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_approved_auth_creation_data)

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
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click().delay(3000)
    * Ele(input.id,'NoQnACheck').waitFor().click().delay(3000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
   
    # Validate Duplicate Pop Up 
    * match Ele(div.id,'validationErrorModalWindow','getText') contains refNumber
    * print "PP Cardiology PendReview Duplicate Auth Validated: "+ refNumber