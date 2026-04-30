@ReferralCreation 
Feature: Referral Auth Creation for Urology

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')




@UMUrologyApprovedReferral @UMPortal
Scenario: Create new Urology Referral auth request
    
    # Supply Data to the created scenario
    * def getRefUrologyData = db.readRow(UMSQLData.get_um_Urology_ref_creation)

    # Define after sceanrio for deleting referral in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # Login to Carepro application with IC user
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create new referral auth request General information    
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRefUrologyData.RequestActionType)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRefUrologyData.Specialty).delay(3000)
    * Ele(select.partName,'PayerId').select("{}"+getRefUrologyData.PayerName)
    * Ele(input.partName,'StartDate').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).waitFor()
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRefUrologyData.IntakeChannel)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRefUrologyData.RequestPriority)
    * delay(6000)

    # Add Referring Provider Details
    * Ele(txtField.providerTxtField,'fromProviderH2').input(getRefUrologyData.FromProviderName)
    * Ele(li.partTxt,getRefUrologyData.FromProviderName +" @ "+getRefUrologyData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SelectedSubmittedByName').input(getRefUrologyData.ProviderLastName)
    * Ele(li.partTxt,getRefUrologyData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefUrologyData.PrimaryContactTitle)

    # Add Patient Info data
    * Ele(input.partName,'ExternalId').input(getRefUrologyData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRefUrologyData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click().waitFor()
    * delay(10000)
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * delay(1000)

    # Add Patient Height and Weight data
    * Ele(input.placeholder,'Feet').scroll().input(getRefUrologyData.Feet)
    * Ele(input.placeholder,'Inches').input(getRefUrologyData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRefUrologyData.Lbs + Key.TAB)

    # Add Referred to Specialist Data
    * Ele(txtField.providerTxtField,'toProviderH2').scroll().input(getRefUrologyData.ToProviderName)
    * Ele(li.partTxt,getRefUrologyData.Specialistname +" @ "+getRefUrologyData.SpecialistPracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefUrologyData.PrimaryContactTitle)
   
    # Add Clinical Information
    * Ele(input.partName,'DiagnosisCodeDesc').scroll().input(getRefUrologyData.DiagnosisCode).delay(2000)
    * Ele(li.partTxt,getRefUrologyData.DiagnosisCode).waitFor().click().delay(5000)
  
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click().delay(25000)
    * if(Ele(span.partTxt,'Attention',"isExists")) (Ele(button.txt,'Yes')).waitFor().click().delay(25000)
       
    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text(referralAuthTxt)
    * print "UM Urology Approved Referral Generated: "+ refNumber

    # Verify Approved UM Urology Referral request status
    * match text(tag.strong).trim() == "APPROVED"