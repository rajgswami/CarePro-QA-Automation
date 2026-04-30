@PPCardiology
Feature: Cardiology: Upload supporting document on auth requests 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPCardiologyAUSD @Develop
Scenario: Cardiology: Upload supporting document on pending review auth to get sent to Clinical review status
    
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
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click().delay(5000)
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * delay(5000)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)
   
    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.StaticSiteOfService)
    * delay(5000)

    # Add Servicing Provider
    * Ele(input.id,'ServiceProviderSearchInput').scroll().waitFor().input(getauthcreationdata.CardioServicingProviderSearch)
    * Ele(li.partTxt,getauthcreationdata.CardioServicingProviderName).waitFor().click()
    * selectOption(select.id,'serviceProviderNetworkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.id,'serviceProviderPracticeSelect',"{}"+getauthcreationdata.ServicingProviderPractice)
    
    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getauthcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(8000)
    * Ele(a.id,'Next').scroll().waitFor().click()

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

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Upload supporting document
    * def filePath = Java.type('support.ReadFile').getFullFilePath('src/test/java/CarePro/Files/TestDocument.pdf')
    * Ele(span.txt,'Upload documents').waitFor.input(filePath).delay(2000)
    * Ele(input,value,'4e924e93-865d-ec11-a2ef-005056859d98').click()
    * Ele(button.txt,'Save').click().delay(3000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(3000)
    * Ele(label.txt,'This documentation is not available for patient').waitFor().click()
    * Ele(savepopup,'Save').waitFor().click().delay(15000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Local the Auth request created and store the auth number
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

    # Go to home page and Validate auth status is First level review
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'In Process').scroll().waitFor().click()
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'First Level Review'
    * print "PP Cardiology Auth is in First Level Review status: "+ refNumber


