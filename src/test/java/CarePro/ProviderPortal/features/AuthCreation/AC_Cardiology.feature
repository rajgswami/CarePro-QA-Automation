@ProviderPortal @PPCardiology @parallel=false @PPAuthCreation
Feature: Cardiology: Submit New Requests with different Status

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPCardiologyAutoApproved @CenteneKY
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

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(15000)
    #* Ele(label.txt,'This documentation is not available for patient').waitFor().click()
    #* Ele(savepopup,'Save').waitFor().click().delay(15000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Cardiology Approved Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "APPROVED"




@PPCardiologyMolinaApproved @TestRail-C6439729
Scenario: Cardiology: Submit New Request with approved Status with regimen selection
    # Test Case: Verify new Cardiology request submission with regimen selection and clinical information for APPROVED status.
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_approved_molinahealthcare_auth_creation_data)

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New Cardiology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requesting Provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}ProviderOffice")
    * delay(5000)

    # call Servicing provider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPServicingProviderPracticePhoneFaxDetails',{ ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch,ServicingProviderName : getauthcreationdata.ServicingProviderName, NetworkName: getauthcreationdata.NetworkName , ServicingProviderPractice: getauthcreationdata.ServicingProviderPractice})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectRealtimeMember',{ PatientMemberID: getauthcreationdata.PatientMemberID,FirstName: getauthcreationdata.FirstName, LastName: getauthcreationdata.LastName, DD: getauthcreationdata.DD, MM: getauthcreationdata.MM, YYYY: getauthcreationdata.YYYY})

    # Add Cardiology Primary Service CPT code 
    * Ele(input.id,'primaryServiceSearchInput').click().input(getauthcreationdata.CardiologyStaticCPT).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticCPT).waitFor().click().delay(3000)
    * Ele(input.id,'diagnosisCodeSearchInput').click().input(getauthcreationdata.CardiologyStaticDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click().delay(3000)
    * Ele(label.partTxt,getauthcreationdata.CardiologyStaticClinicalSceanrio).waitFor().click().delay(3000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)
    * Ele(td.txt,getauthcreationdata.RegimenName).scroll().waitFor().click().delay(8000)
    * Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT).scroll().waitFor().click().delay(8000)
    * Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT2).scroll().waitFor().click().delay(8000)
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(8000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(20000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP Cardiology Approved Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * print "***** APPROVED Cardiology Auth Creation Scenario with regimen selection and clinical information executed successfully *****"




@PPCardiologyPendingReview @CenteneKY @TestRail-C6440115
Scenario: Cardiology: Submit New Request with Pending Review Status with regimen selection
    # Test Case: Verify new Cardiology request submission with regimen selection and clinical information for Pending Clinical Review status.
    
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_cardiology_pendingreview_simplyhealthcare_auth_creation_data)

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
    * Ele(input.id,'primaryServiceSearchInput').click().input(getauthcreationdata.CardiologyStaticCPT).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticCPT).waitFor().click().delay(3000)
    * match text("//*[@id='lblMessage']/text()") == 'This code does not require prior authorization.  If procedure is being performed inpatient, kindly submit your request via fax to Simply 866.811.0143.'

    # Now enter a eligible primary service code 
    * Ele(input.id,'primaryServiceSearchInput').click().clear().input(getauthcreationdata.CardiologyStaticCPT2).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticCPT2).waitFor().click()
    * Ele(input.id,'diagnosisCodeSearchInput').click().input(getauthcreationdata.CardiologyStaticDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click().delay(3000)
    * Ele(label.partTxt,getauthcreationdata.CardiologyStaticClinicalSceanrio).waitFor().click().delay(3000)
    # * Ele(input.id,'NoQnACheck').waitFor().click().delay(3000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)
    # * Ele(td.txt,getauthcreationdata.RegimenName).scroll().waitFor().click().delay(8000)
    # * Ele(label.partTxt,getauthcreationdata.CardiologyStaticCPT).scroll().waitFor().click().delay(8000)
    # * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(8000)

    # Fill Service StartDate 
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ServiceItem)
    * Ele(input.id,'btnSearchServiceItemCardio').click()
    * Ele(span.partTxt,getauthcreationdata.ServiceItem).waitFor().click().delay(3000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(10000)
    * Ele(label.txt,'This documentation is not available for patient').waitFor().click()
    * Ele(savepopup,'Save').waitFor().click().delay(20000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Verify auth request Pending Review and get Reference number
    * call read('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_AuthStatusTracker.feature@searchtheauthjustaftercreation')
    * print "***** PENDING REVIEW Cardiology Auth Creation Scenario with regimen selection and clinical information executed successfully *****"