

@DuplicateReferralCreation  
Feature: Referral Auth Creation for Cardiology

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@UMCardiologyApprovedDupReferralCheck @UMPortal @develop @ignore
Scenario: Cardiology: Cardiologist submitting a duplicate Approved Referral Request and validate the duplicate message.

    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # create Cardiology referral
    * call read('classpath:CarePro/UMPortal/features/ReferralCreation/RC_Cardiology.feature@UMCardiologyApprovedReferral')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Carepro application with IC user
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
   
    # Create new referral auth request Fill General information    
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRefCardioData.RequestActionType)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRefCardioData.Specialty).delay(3000)
    * Ele(select.partName,'PayerId').select("{}"+getRefCardioData.PayerName)
    * Ele(input.partName,'StartDate').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).waitFor()
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRefCardioData.IntakeChannel)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'SubSpecialtyId').select("{}"+getRefCardioData.SubSpecialty).delay(3000)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRefCardioData.RequestPriority)
    * delay(600)
    
    # Fill Referring Provider Details
    * Ele(txtField.providerTxtField,'fromProviderH2').input(getRefCardioData.FromProviderName)
    * Ele(li.partTxt,getRefCardioData.FromProviderName +" @ "+getRefCardioData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SelectedSubmittedByName').input(getRefCardioData.ProviderLastName)
    * Ele(li.partTxt,getRefCardioData.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefCardioData.PrimaryContactTitle)

    # Add Patient Info
    * Ele(input.partName,'ExternalId').input(getRefCardioData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRefCardioData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click().waitFor()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * delay(10000)
    
    # Add Weight and Height data
    * Ele(input.placeholder,'Feet').scroll().input(getRefCardioData.Feet)
    * Ele(input.placeholder,'Inches').input(getRefCardioData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRefCardioData.Lbs + Key.TAB)

    # Add Referred to Specialist
    * Ele(txtField.providerTxtField,'toProviderH2').scroll().input(getRefCardioData.ToProviderName)
    * Ele(li.partTxt,getRefCardioData.Specialistname +" @ "+getRefCardioData.SpecialistPracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefCardioData.PrimaryContactTitle)
 
    # Add Clinical Information
    * Ele(input.partName,'DiagnosisCodeDesc').scroll().input(getRefCardioData.DiagnosisCode)
    * Ele(li.partTxt,getRefCardioData.DiagnosisCode).waitFor().click().delay(5000)
  
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click().delay(25000)
    # * if(Ele(span.partTxt,'Attention',"isExists")) (Ele(button.txt,'Yes')).waitFor().click().delay(25000)
       
    # Validate Attention pop-up Information display- referral
    * if (!Ele(span.txt,'Attention',"isExists")) karate.fail("Referral Duplicate pop-up Attention header not displayed")
    * if (!Ele(div.id,'duplicateReferralMesg',"isExists")) karate.fail("Referral Duplicate pop-up message is not displayed")

    # Verify and close the referral Duplicate Pop Up 
    * match Ele(div.id,'duplicateReferralMesg','getText') contains refNumber
    * Ele(button.txt,'No').waitFor().click().delay(3000)
    * print "UM Cardiology Duplicate Approved Referral submitted by Cardiologist validation completed for : "+ refNumber



@ignore
Scenario: Cardiology: Cardiologist submitting a duplicate Manual Referral Request and validate the duplicate message.

    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # create Cardiology referral
    * call read('classpath:CarePro/UMPortal/features/ReferralCreation/RC_Cardiology.feature@UMCardiologyManualReview')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Carepro application with IC user
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
   
    # Create new referral auth request Fill General information    
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getRefCardioData.RequestActionType)
    * Ele(select.partName,'SpecialtyId').select("{}"+getRefCardioData.Specialty).delay(3000)
    * Ele(select.partName,'PayerId').select("{}"+getRefCardioData.PayerName)
    * Ele(input.partName,'StartDate').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).waitFor()
    * Ele(select.partName,'IntakeChannelId').select("{}"+getRefCardioData.IntakeChannel)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'SubSpecialtyId').select("{}"+getRefCardioData.SubSpecialty).delay(3000)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getRefCardioData.RequestPriority)
    * delay(600)
    
    # Fill Referring Provider Details
    * Ele(txtField.providerTxtField,'fromProviderH2').input(getRefCardioData.FromProviderName)
    * Ele(li.partTxt,getRefCardioData.FromProviderName +" @ "+getRefCardioData.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SelectedSubmittedByName').input(getRefCardioData.ProviderLastName)
    * Ele(li.partTxt,getRefCardioData.SubmittedBy).waitFor().delay(3000)
    * def submittedByList = Ele(li.partTxt,getRefCardioData.SubmittedBy,"locateAll")[2]
    * submittedByList.waitFor().click().delay(1000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefCardioData.PrimaryContactTitle)

    # Add Patient Info
    * Ele(input.partName,'ExternalId').input(getRefCardioData.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getRefCardioData.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click().waitFor()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * delay(10000)
    
    # Add Weight and Height data
    * Ele(input.placeholder,'Feet').scroll().input(getRefCardioData.Feet)
    * Ele(input.placeholder,'Inches').input(getRefCardioData.Inches)
    * Ele(input.placeholder,'In lbs.').input(getRefCardioData.Lbs + Key.TAB)

    # Add Referred to Specialist
    * Ele(txtField.providerTxtField,'toProviderH2').scroll().input(getRefCardioData.ToProviderName)
    * Ele(li.partTxt,getRefCardioData.Specialistname +" @ "+getRefCardioData.SpecialistPracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getRefCardioData.PrimaryContactTitle)
 
    # Add Clinical Information
    * Ele(input.partName,'DiagnosisCodeDesc').scroll().input(getRefCardioData.DiagnosisCode)
    * Ele(li.partTxt,getRefCardioData.DiagnosisCode).waitFor().click().delay(5000)
  
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click().delay(25000)
    # * if(Ele(span.partTxt,'Attention',"isExists")) (Ele(button.txt,'Yes')).waitFor().click().delay(25000)
       
    # Validate Attention pop-up Information display- referral
    * if (!Ele(span.txt,'Attention',"isExists")) karate.fail("Referral Duplicate pop-up Attention header not displayed")
    * if (!Ele(div.id,'duplicateReferralMesg',"isExists")) karate.fail("Referral Duplicate pop-up message is not displayed")

    # Verify and close the referral Duplicate Pop Up 
    * match Ele(div.id,'duplicateReferralMesg','getText') contains refNumber
    * Ele(button.txt,'No').waitFor().click().delay(3000)
    * print "UM Cardiology Duplicate Manual Referral submitted by Cardiologist validation completed for : "+ refNumber