@PPReferralCreation @ProviderPortal
Feature: Cardiology: Submit New Referral Request

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
       
@PPCardiologistReferralApproved
Scenario: Cardiology: Submit New Approved Referral Request By Cardiologist User
    
    # Supply Data to the created scenario
    * def getrefcreationdata = db.readRow(PPSQLData.get_pp_cardiology_approved_ref_creation_data_by_cardiologist)

    # Define after sceanrio for deleting referral in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidRefReqByID',{ReferralRequestName : refNumber})})

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.ProviderUserName1), password: #(VAR.ProviderPassword1)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getrefcreationdata.RequestAction)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getrefcreationdata.SpecialtyName)
    * selectOption(select.partName,'requestActionSubSpecialtyDropList',"{}"+getrefcreationdata.Subspeciality)
    * Ele(input.id,'referralProviderSelect').input(getrefcreationdata.ProviderNPI)
    * Ele(li.partTxt,getrefcreationdata.ProviderName).click().delay(5000)
    * selectOption(select.partName,'refNetworkSelect',"{}"+getrefcreationdata.NetworkName)
    * delay(5000)
    * selectOption(select.partName,'refPracticeSelect',"{}"+getrefcreationdata.PracticeName)
   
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
    * delay(2000)
    * Ele(a.partTxt,'Submit Referral').waitFor().click().delay(25000)

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * def refNumber = text(referralAuthTxt)
    * print "PP Cardiologist Submit Approved Referral Generated: "+ refNumber

    # Verify Approved Cardiology Referral request status
    * match text(tag.strong).trim() == "APPROVED"