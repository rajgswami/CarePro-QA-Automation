 @PPCardiology @parallel=false @PPAuthCreation
Feature: Cardiology: Submit New Requests with different Status

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPCardiologyAutoApproved @develop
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




@PPCardiologyPendingReview @develop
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
    * Ele(li.partTxt,getauthcreationdata.CardiologyStaticDiagnosisCode).waitFor().click().delay(3000)
    * Ele(input.id,'NoQnACheck').waitFor().click().delay(3000)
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

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Validate Expedited Attestation message and add Peer Contact Details
    * Ele(input.id,'expeditedPriority').waitFor().click()
    * delay(3000)
    * def attestation = Ele(div.partTxt,'seriously jeopardize the life or health','getText')
    * match Ele(div.partTxt,'subject the member to severe pain that can be managed adequately only with the requested treatment','getText') == attestation
    * Ele(input.id,'peerContactName').input("Test Name")
    * Ele(input.id,'peerPhoneNumber').input("1231231234")
    * Ele(input.id,'peerPhoneExtension').input("123")

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(9000)
    * Ele(label.txt,'This documentation is not available for patient').waitFor().click()
    * Ele(savepopup,'Save').waitFor().click().delay(15000)

    # Save reference number into variable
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
    * print "PP Cardiology Pending Clinical Review Auth Generated: "+ refNumber

