@ReferralCreation 
Feature: Oncology: Submit New Referral Request
 
Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
 


@UMOncologyApprovedReferral @UMPortal
Scenario: Oncology: Submit New Approved Referral Request By IC User

    # Supply Data to the created scenario
    * def getRefOncoData = db.readRow(UMSQLData.get_um_oncology_ref_creation)
 
    # Define after sceanrio for deleting referral in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
 
    # Create new oncology referral request
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRefOncoData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRefOncoData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRefOncoData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getRefOncoData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRefOncoData.RequestPriority)  
    * Ele(input.partName,'StartDate').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)

    # Add referring provider details
    * Ele(txtField.providerTxtField,'fromProviderH2').input(getRefOncoData.ProviderName)
    * Ele(li.partTxt,getRefOncoData.ProviderName +" @ "+getRefOncoData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SelectedSubmittedByName').input(getRefOncoData.ProviderLastName)
    * Ele(li.partTxt,getRefOncoData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefOncoData.PrimaryContactTitle)
 
    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getRefOncoData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRefOncoData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * delay(10000)
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getRefOncoData.Feet)
    * Ele(input.placeholder,'Inches').input(getRefOncoData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRefOncoData.Lbs + Key.TAB)
 
    # Add Referred to Specialist
    * Ele(txtField.providerTxtField,'toProviderH2').input(getRefOncoData.referredSpecialist)
    * Ele(li.partTxt,getRefOncoData.Specialistname +" @ "+getRefOncoData.SpecialistPracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefOncoData.PrimaryContactTitle)
 
    # Add Diagnosis Code
    * Ele(input.partName,'DiagnosisCodeDesc').input(getRefOncoData.DiagnosisCode)
    * Ele(li.partTxt,getRefOncoData.DiagnosisCode).waitFor().click().delay(5000)
 
    # Click on Submit button
    * Ele(button.txt,'Submit').click().delay(25000)
 
    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text(referralAuthTxt)
    * print "UM Oncology Approved Referral Generated: "+ refNumber

    # Verify Approved UM Oncology Referral request status
    * match text(tag.strong).trim() == "APPROVED"
    