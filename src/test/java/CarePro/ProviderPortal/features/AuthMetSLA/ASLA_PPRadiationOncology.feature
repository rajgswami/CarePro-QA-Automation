 @PPRadiationOncology @parallel=false @PPAuthCreation
Feature: RadiationOncology: Submit New Requests with different Status

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPRadiationOncologyApproved @CenteneOH @develop
Scenario: RadiationOncology: Submit New Request with disease cat - diagnosis code -regimen modality to approved status

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_radonc_approved_auth_creation_data)

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New RadiationOncology request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})

    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)

    # Same Servicing Provider
    * Ele(label.partTxt,'requesting provider is performing').click().delay(3000)
    
    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

    # Add clinical Information like Diagnosis code ECOG
    * selectOption(select.partData,'SelectedDiseaseCategory',"{}"+getauthcreationdata.RadOncStaticDiseaseCategoryName)
    * Ele(input.id,'primaryDiagnosisSearchTerm').click().input(getauthcreationdata.RadOncStaticDiagnosisCode).delay(3000)
    * Ele(div.partTxt,getauthcreationdata.RadOncStaticDiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticStage).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click()

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RadOncStaticRegimen).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality2).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(180)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(8000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Standard').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(8000)

    # # validate requesting provider practice phone fax details 
    # * if(!Ele(label.txt,getphonefaxdata.PracticePhone ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    # * if(!Ele(label.txt,getphonefaxdata.PracticeFax ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")
    # * if(!Ele(label.txt,getservicingpracticephonefaxdata.UIServicingPracticePhone ,"isExists")) karate.fail("Servicing Provider PracticePhone not displayed on review and submit page")
    # * if(!Ele(label.txt,getservicingpracticephonefaxdata.UIServicingPracticeFax ,"isExists")) karate.fail("Servicing Provider PracticeFax not displayed on review and submit page")
    # * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    # * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Click on Submit button
    * Ele(a.partTxt,'Submit Treatment Request').scroll().waitFor().click().delay(9000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text("span b:nth-of-type(2)")
    * print "PP RadOnc Approved Auth Generated: "+ refNumber
    * match text(tag.strong).trim() == "APPROVED"




@PPRadiationOncologyPendingReview @CenteneOH @develop
Scenario: RadiationOncology: Submit New Request with no clinical Q&A and pending review status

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
   
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPRequestingProviderPracticePhoneFaxDetails',{ ProviderLastName: getauthcreationdata.ProviderLastName, ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName, ContactTitle: getauthcreationdata.ContactTitle})
   
    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.SiteOfService)
    * delay(5000)

    # # Same Servicing Provider
    # * Ele(label.partTxt,'requesting provider is performing').click().delay(3000)

    # call Servicing provider common feature to fill servcing provider manually 
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPServicingAsSameRequestingProviderPhoneFaxDetails',{ ProviderFullName: getauthcreationdata.ProviderFullName,ProviderSearchResult : getauthcreationdata.ProviderSearchResult, NetworkName: getauthcreationdata.NetworkName , PracticeName: getauthcreationdata.PracticeName})

    # Add Patient Information
    * karate.call('classpath:CarePro/ProviderPortal/features/ReUsedFeatures/PP_NewRequest_Steps.feature@PPSearchAndSelectMember',{ PatientMemberID: getauthcreationdata.PatientMemberID})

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

    # Administrative Information
    * Ele(div.txt,'No').waitFor().click()
    
    # Request Priority & Validate Expedited Attestation message and add Peer Contact Details
    * Ele(div.txt,'Expedited').waitFor().click()
    * delay(3000)
    * def attestation = Ele(div.partTxt,'seriously jeopardize the life or health','getText')
    * match Ele(div.partTxt,'subject the member to severe pain that can be managed adequately only with the requested treatment','getText') == attestation
    * Ele(input.id,'peerContactName').input("Test Name")
    * Ele(input.id,'peerPhoneNumber').input("1231231234")
    * Ele(input.id,'peerPhoneExtension').input("123")
    
    # Click on validate request button
    * Ele(a.partTxt,'Validate Request').click().delay(5000)

    # validate requesting provider practice phone fax details 
    * if(!Ele(label.txt,getphonefaxdata.PracticePhone ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,getphonefaxdata.PracticeFax ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")
    * if(!Ele(label.txt,getservicingpracticephonefaxdata.UIServicingPracticePhone ,"isExists")) karate.fail("Servicing Provider PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,getservicingpracticephonefaxdata.UIServicingPracticeFax ,"isExists")) karate.fail("Servicing Provider PracticeFax not displayed on review and submit page")
    * if(!Ele(label.txt,'1234567890' ,"isExists")) karate.fail("PracticePhone not displayed on review and submit page")
    * if(!Ele(label.txt,'0987654321' ,"isExists")) karate.fail("PracticeFax not displayed on review and submit page")

    # Click on Submit button
    * Ele(a.txt,'Submit Treatment Request').scroll().waitFor().click().delay(20000)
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
    * print "PP RadOnc Pending Clinical Review Auth Generated: "+ refNumber