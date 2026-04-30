@Imaging
Feature: Imaging: Upload supporting document on auth requests 

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@ImagingPendReview
Scenario: Imaging: Upload supporting document on pending review auth to get sent to Clinical review status

    # Supply Data to the created scenario
    * def getImagingPendRevData = db.readRow(UMSQLData.get_um_imaging_pendreview_auth_creation)
    
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Imaging request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getImagingPendRevData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getImagingPendRevData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getImagingPendRevData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getImagingPendRevData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getImagingPendRevData.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getImagingPendRevData.MemberRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getImagingPendRevData.ProviderName)
    * Ele(li.partTxt,getImagingPendRevData.ProviderName +" @ "+getImagingPendRevData.PracticeName).waitFor().click()
    * Ele(input.partName,'SubmittedByName').input(getImagingPendRevData.ProviderLastName)
    * Ele(li.partTxt,getImagingPendRevData.SubmittedBy).waitFor().click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getImagingPendRevData.SiteOfService)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getImagingPendRevData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getImagingPendRevData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getImagingPendRevData.Feet)
    * Ele(input.placeholder,'Inches').input(getImagingPendRevData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getImagingPendRevData.Lbs + Key.TAB)

    # Add clinical Information like primary service and diagnocode
    * Ele(input.partName,'DiagnosisCodeDesc').input(getImagingPendRevData.DiagnosisCode)
    * Ele(li.partTxt,getImagingPendRevData.DiagnosisCode).waitFor().click()
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTermCardio').input(getImagingPendRevData.ProcedureCode)
    * Ele(input.value,'ADD ANOTHER SERVICE').scroll().click()
    * Ele(span.txt,getImagingPendRevData.ProcedureCode).click()
    * match Ele(tr.serviceitemtype,'Custom Procedure','title') == getImagingPendRevData.ProcedureCode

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
    * print "UM Imaging Pending Review Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # Upload supporting document 
    * def filePath = Java.type('support.ReadFile').getFullFilePath('src/test/java/CarePro/Files/AutomationTestDocument.pdf')
    * Ele(input.name,'file').waitFor.input(filePath).delay(2000)
    * Ele(select.txt,'CLINICAL TRIAL').click()
    * Ele(input.id,'documentUploads').click().delay(5000)

    # Go to Auth detail and Validate auth status is First level review
    * Ele(a.class,'authRequestLink').click().delay(3000)
    * switchPage(appUrl +'determination/request/detail')
    * match text("h2") contains "First Level Review"
    * print "UM Imaging Auth is in First Level Review status: "+ refNumber