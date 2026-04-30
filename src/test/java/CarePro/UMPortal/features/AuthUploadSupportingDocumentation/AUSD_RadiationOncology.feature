@RadiationOncology 
Feature: Radiation Oncology: Upload supporting document on auth requests 

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

    
@AUSDRadiationOncology @Develop
Scenario: Radiation Oncology: Upload supporting document on pending review auth to get sent to Clinical review status

    # Supply Data to the created scenario
    * def getRadOncPendRevData = db.readRow(UMSQLData.get_um_radonc_pendreview_auth_creation)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Radiation Oncology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRadOncPendRevData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRadOncPendRevData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRadOncPendRevData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getRadOncPendRevData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRadOncPendRevData.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getRadOncPendRevData.MemberRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getRadOncPendRevData.ProviderName)
    * Ele(li.partTxt,getRadOncPendRevData.ProviderName +" @ "+getRadOncPendRevData.PracticeName).waitFor().click()
    * Ele(input.partName,'SubmittedByName').input(getRadOncPendRevData.ProviderLastName)
    * Ele(li.partTxt,getRadOncPendRevData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRadOncPendRevData.PrimaryContactTitle)

    # Same Servicing Provider
    * Ele(input.partName,'IsPerformingProcedure').scroll().click()

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().scroll().select("{}"+getRadOncPendRevData.SiteOfService)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').scroll().input(getRadOncPendRevData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRadOncPendRevData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getRadOncPendRevData.Feet)
    * Ele(input.placeholder,'Inches').input(getRadOncPendRevData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRadOncPendRevData.Lbs + Key.TAB).delay(2000)

    # Assertion Pending here
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getRadOncPendRevData.DiagnosisCode)
    * Ele(li.partTxt,getRadOncPendRevData.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getRadOncPendRevData.DiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getRadOncPendRevData.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.txt,getRadOncPendRevData.ServiceItemText).click().delay(5000)
    * Ele(input.partId,'ServiceItem_Quantity').input(getRadOncPendRevData.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # Click on Submit button
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM RadOnc Pending Review Auth Generated: "+ refNumber

    # Verify auth request Request Acknowledged and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # Upload supporting document 
    * def filePath = Java.type('support.ReadFile').getFullFilePath('src/test/java/CarePro/Files/AutomationTestDocument.pdf')
    * Ele(input.name,'file').waitFor.input(filePath).delay(2000)
    * Ele(select.txt,'PROGRESS NOTES').click()
    * Ele(input.id,'documentUploads').click().delay(5000)
 
    # Go to Auth detail and Validate auth status is First level review
    * Ele(a.class,'authRequestLink').click().delay(3000)
    * switchPage(appUrl +'determination/request/detail')
    * match text("h2") contains "First Level Review"
    * print "UM Radiation Oncology Auth is in First Level Review status: "+ refNumber

