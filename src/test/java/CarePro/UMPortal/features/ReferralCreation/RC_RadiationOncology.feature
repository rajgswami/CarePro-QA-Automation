@ReferralCreation 
Feature: Radiation Oncology: Submit New Referral Request
 
Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
 


@UMRadiationOncologyApprovedReferral @UMPortal
Scenario: Radiation Oncology: Submit New Referral Request
   
    # Supply Data to the created scenario
    * def getRefRadiationOncoData = db.readRow(UMSQLData.get_um_radiation_oncology_ref_creation)
 
    # Define after sceanrio for deleting referral in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
 
    # Create new radiation oncology referral request
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRefRadiationOncoData.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRefRadiationOncoData.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRefRadiationOncoData.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getRefRadiationOncoData.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRefRadiationOncoData.RequestPriority)  
    * Ele(input.partName,'StartDate').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
   
    # Add referring provider details
    * Ele(input.id,'EditFromProviderInfoViewModel_ProviderName').input(getRefRadiationOncoData.ProviderName)
    * Ele(li.partTxt,getRefRadiationOncoData.ProviderName +" @ "+getRefRadiationOncoData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.id,'EditFromProviderInfoViewModel_SelectedSubmittedByName').input(getRefRadiationOncoData.ProviderLastName).delay(5000)
    * Ele(li.partTxt,getRefRadiationOncoData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefRadiationOncoData.PrimaryContactTitle)
 
    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getRefRadiationOncoData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRefRadiationOncoData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * delay(10000)
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getRefRadiationOncoData.Feet)
    * Ele(input.placeholder,'Inches').input(getRefRadiationOncoData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRefRadiationOncoData.Lbs + Key.TAB)
 
    # Add Referred to Specialist
    * Ele(txtField.providerTxtField,'toProviderH2').input(getRefRadiationOncoData.referredSpecialist)
    * def allspecialist = Ele(referredSpecialist,'ui-id-7',"locateAll")
    * allspecialist[0].waitFor().click().delay(5000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefRadiationOncoData.PrimaryContactTitle)
 
    # Add Diagnosis Code
    * Ele(input.partName,'DiagnosisCodeDesc').input(getRefRadiationOncoData.DiagnosisCode)
    * Ele(li.partTxt,getRefRadiationOncoData.DiagnosisCode).waitFor().click().delay(5000)
 
    # Click on Submit button
    * Ele(button.txt,'Submit').click().delay(25000)
 
    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text(referralAuthTxt)
    * print "UM Radiation Oncology Approved Referral Generated: "+ refNumber
 
    # Verify approved referral request status
    * match text(tag.strong).trim() == "APPROVED"