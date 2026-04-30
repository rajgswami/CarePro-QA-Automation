@ProviderPortal @Cardiology
Feature: Cardiology: Validate Duplicate Referral Request submitted by Cardiologist.

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
       
@DRCPPReferralCreationCardiologyCardiologist
Scenario: Cardiology: Cardiologist submitting a duplicate Approved Referral Request and validate the duplicate message.
    
    # Define after scenario for deleting referral in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # create Cardiology referral
    * call read('classpath:CarePro/ProviderPortal/features/ReferralCreation/RC_Cardiology_CardiologistSubmit.feature@PPCardiologistReferralApproved')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.ProviderUserName1), password: #(VAR.ProviderPassword1)}
   
    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getrefcreationdata.RequestAction)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getrefcreationdata.SpecialtyName)
    * selectOption(select.partName,'requestActionSubSpecialtyDropList',"{}"+getrefcreationdata.Subspeciality)
    * Ele(input.id,'referralProviderSelect').input(getrefcreationdata.ProviderLastName)
    * Ele(li.partTxt,getrefcreationdata.ProviderName).click().delay(5000)
    * selectOption(select.partName,'refNetworkSelect',"{}"+getrefcreationdata.NetworkName)
    * delay(5000)  
    * selectOption(select.partName,'refPracticeSelect',"{}"+getrefcreationdata.PracticeName)
    * delay(5000)
   
    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getrefcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,getrefcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(5000)

    # Validate Patient Information display
    * if(!Ele(h2.txt,'Patient Information',"isExists")) karate.fail("Patient Information not displayed")
    
    # Enter Diagnosis Code
    * Ele(input.id,'primaryDiagnosisSearchTerm').waitFor().click()
    * Ele(input.id,'primaryDiagnosisSearchTerm').input(getrefcreationdata.DiagnosisCode)
    * Ele(input.value,'SEARCH').click().delay(5000)
    * Ele(div.partTxt,getrefcreationdata.DiagnosisCode).waitFor().click()
    * Ele(input.value,'Select Diagnosis').click().delay(5000)

    # Add Referring to Specialist
    * selectOption(select.partName,'refToProviderSelect',"{}"+getrefcreationdata.ReftoSpecialist)
    * selectOption(select.partName,'refToPracticeSelect',"{}"+getrefcreationdata.ReferredPractice)
    * delay(1000)
    * Ele(a.partTxt,'Next').waitFor().click()
    * delay(6000)
    
    # Validate Attention pop-up Information display- referral
    * if (!Ele(span.txt,'Attention',"isExists")) karate.fail("Referral Duplicate pop-up Attention header not displayed")
    * if (!Ele(div.id,'duplicateReferralMesg',"isExists")) karate.fail("Referral Duplicate pop-up message is not displayed")

    # Verify and close the referral Duplicate Pop Up 
    * match Ele(div.id,'duplicateReferralMesg','getText') contains refNumber
    * Ele(button.txt,'No').waitFor().click().delay(3000)
    * print "PP Cardiology Duplicate Approved Referral submitted by Cardiologist validation completed for : "+ refNumber