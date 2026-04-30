@Oncology 
Feature: Oncology: Upload supporting document on auth requests 

Background: Common Initial set up before executing each scenario

    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

    
@AUSDOncology @Develop
Scenario: Oncology: Upload supporting document on pending review auth to get sent to Clinical review status

    # Supply Data to the created scenario
    * def getOncoData = db.readRow(UMSQLData.get_um_oncology_pendreview_auth_creation)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Oncology request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getOncoData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getOncoData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getOncoData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getOncoData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getOncoData.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getOncoData.MemberRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getOncoData.ProviderName)
    * Ele(li.partTxt,getOncoData.ProviderName +" @ "+getOncoData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SubmittedByName').input(getOncoData.ProviderLastName)
    * Ele(li.partTxt,getOncoData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getOncoData.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getOncoData.PlaceOfService).delay(5000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getOncoData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getOncoData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input("6")
    * Ele(input.placeholder,'Inches').input("5")
    * Ele(input.placeholder,'In lbs.').input("250" + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.48"

    # Assertion Pending here
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').waitFor().input(getOncoData.DiagnosisCode)
    * Ele(li.partTxt,getOncoData.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getOncoData.DiseaseCategory)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getOncoData.TreatmentType)
    * Ele(select.partName,'Ecog').waitFor().select("{}"+getOncoData.ECOG)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(7000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getOncoData.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getOncoData.ServiceItemText).waitFor().click().delay(9000)
   
    # Supportive Medication
    * Ele(select.partName,'TypeOfMedication').waitFor().select("{}"+getOncoData.PurchaseType).delay(2000)
    * Ele(select.partName,'DirectionsForUse').select("{}"+getOncoData.DirectionForUse).delay(2000)
    * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input("1")
    * Ele(select.partName,'NumberOfCycles').waitFor().select("{}2")

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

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
    * print "UM Oncology Pend Review Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # Upload supporting document 
    * def filePath = Java.type('support.ReadFile').getFullFilePath('src/test/java/CarePro/Files/AutomationTestDocument.pdf')
    * Ele(input.name,'file').waitFor.input(filePath).delay(2000)
    * Ele(select.txt,'APPEAL LETTER').click()
    * Ele(input.id,'documentUploads').click().delay(5000)

    # Go to Auth detail and Validate auth status is First level review
    * Ele(a.class,'authRequestLink').click().delay(3000)
    * switchPage(appUrl +'determination/request/detail')
    * match text("h2") contains "First Level Review"
    * print "UM Oncology Auth is in First Level Review status: "+ refNumber

    