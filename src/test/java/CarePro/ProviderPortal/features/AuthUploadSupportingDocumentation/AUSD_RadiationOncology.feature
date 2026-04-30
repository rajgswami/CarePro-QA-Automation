@PPRadiationOncology
Feature: Radiation Oncology: Upload supporting document on auth requests 
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPRadiationOncology @Develop
Scenario: Radiation Oncology: Upload supporting document on pending review auth to get sent to Clinical review status


    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_radonc_pendingreview_auth_creation_data)
   
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New RadiationOncology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)

    # Same Servicing Provider
    * Ele(label.partTxt,'requesting provider is performing').click().delay(3000)
    
    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getauthcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(2000)
    * Ele(a.id,'Next').scroll().waitFor().click()

    # Add clinical Information like Diagnosis code ECOG
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.RadOncStaticDiseaseCategoryName)
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.RadOncStaticDiagnosisCode).delay(3000)
    * Ele(div.partTxt,getauthcreationdata.RadOncStaticDiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticStage).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click().delay(8000)

    # Tell system  No Thanks - I will select my own treatment
    * Ele(input.value,' No Thanks - I will select my own treatment').waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.RadOncAdditionalModality)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.RadOncAdditionalModality).waitFor().click().delay(3000)
    * Ele(input.partId,'ServiceItem_Quantity').waitFor().input(getauthcreationdata.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(180)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Standard').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(5000)

    # Click on Submit button
    * Ele(a.txt,'Submit Treatment Request').scroll().waitFor().click().delay(9000)
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Upload supporting document 
    * def filePath = Java.type('support.ReadFile').getFullFilePath('src/test/java/CarePro/Files/TestDocument.pdf')
    * Ele(input.name,'file').waitFor.input(filePath).delay(2000)
    * Ele(select.txt,'APPEAL LETTER').click()
    * Ele(input.id,'documentUploads').click()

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
    * print "PP RadOnc Pending Clinical Review Auth Generated: "+ refNumber

    # Go to home page and Validate auth status is First level review
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'In Process').scroll().waitFor().click()
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'First Level Review'
    * print "PP Radiation Oncology Auth is in First Level Review status: "+ refNumber