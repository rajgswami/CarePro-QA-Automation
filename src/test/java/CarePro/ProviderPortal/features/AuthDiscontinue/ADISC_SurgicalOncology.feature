 @PPSurgicalOncology @parallel=false
Feature: SurgicalOncology: Withdraw and resubmit surgical oncology requests
       

@PPSurgicalOncologyDiscontinueYes @ProviderPortal
Scenario: SurgicalOncology: Discontinue Approved Auth Treatment Given YES via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()

    # Go to Approved Verified Tab Perform Discontinue on our auth
    * Ele(span.txt,'Approved/Verified').scroll().waitFor().click()
    * Ele(button.txt,'Discontinue').waitFor().click()

    # Select treatment given yes 
    * Ele(button.txt,'Yes').waitFor().click().delay(8000)

    # Enter Discontinue reason and last treatment date
    * Ele(span.txt,'Intolerable Side Effects').waitFor().click()
    * Ele(input.name,'dtpicker').waitFor().scroll().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    * Ele(button.partData,'submitDiscontinue').waitFor().click()
    * dialog(true)

    # go to home page and In Process tab Validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Other').scroll().waitFor().click()
    
    # Open discontinued auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Discontinue Treatment'
    * print "PP SurgOnc Approved Auth Treatment Given Yes Discontinued: "+ refNumber




@PPSurgicalOncologyDiscontinueNoCancel @ProviderPortal
Scenario: SurgicalOncology: Discontinue Approved Auth Treatment Given No cancel via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()

    # Go to Approved Verified Tab Perform Discontinue on our auth
    * Ele(span.txt,'Approved/Verified').scroll().waitFor().click()
    * Ele(button.txt,'Discontinue').waitFor().click()

    # Select treatment given No 
    * Ele(button.txt,'No').waitFor().click().delay(8000)

    # Enter Discontinue reason and last treatment date
    * Ele(span.txt,'Patient has declined further treatment').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoid').waitFor().click()
    * dialog(true)

    # go to home page and In Process tab Validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Other').scroll().waitFor().click()
    
    # Open discontinued auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Cancel'
    * print "PP SurgOnc Approved Auth Treatment Given No Cancel Discontinued: "+ refNumber



@PPSurgicalOncologyDiscontinueNoVoid @ProviderPortal
Scenario: SurgicalOncology: Discontinue Approved Auth Treatment Given no void via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()

    # Go to Approved Verified Tab Perform Discontinue on our auth
    * Ele(span.txt,'Approved/Verified').scroll().waitFor().click()
    * Ele(button.txt,'Discontinue').waitFor().click()

    # Select treatment given No 
    * Ele(button.txt,'No').waitFor().click().delay(8000)

    # Enter Discontinue reason and last treatment date
    * Ele(span.txt,'Incorrect Diagnosis entered').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoid').waitFor().click()
    * dialog(true)

    # go to home page and In Process tab Validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Other').scroll().waitFor().click()
    
    # Open discontinued auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Void'
    * print "PP SurgOnc Approved Auth Treatment Given No Void Discontinued: "+ refNumber




@PPSurgicalOncologyDiscontinueResubmitYes @ProviderPortal
Scenario: SurgicalOncology: Discontinue & Resubmit Approved Auth - Treatment Given YES
   
 
    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()

    # Go to Approved Verified Tab Perform Discontinue on our auth
    * Ele(span.txt,'Approved/Verified').scroll().waitFor().click()
    * Ele(button.txt,'Discontinue').waitFor().click()

    # Select treatment given yes 
    * Ele(button.txt,'Yes').waitFor().click().delay(8000)

    # Enter Discontinue reason and last treatment date
    * Ele(span.txt,'Intolerable Side Effects').waitFor().click()
    * Ele(input.name,'dtpicker').waitFor().scroll().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    * Ele(button.partData,'submitDiscontinueWithSubmit').waitFor().click()
    * dialog(true)
    * delay(10000)
    
    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().scroll().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().scroll().click().delay(10000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.SurgOncApprovedRegimen).waitFor().click().delay(7000)

    # Add Treatment StartDate
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').waitFor().clear().delay(4000)
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').input(dateTime.addDaysCurrentDate(90) + Key.ENTER)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information & Request Priority & Validate Request
    # * Ele(div.txt,'No').waitFor().click()
    # * Ele(div.txt,'Standard').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(5000)
    
    # Click on Submit button
    * Ele(a.partTxt,'Submit Treatment Request').waitFor().click().delay(15000)

    # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Surgical Oncology Auth Generated by Discontinue ReSubmit: "+ newauthgenerated
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted pending review Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Surgical Oncology Auth Generated By Discontinue ReSubmit Voided via API "+ newauthgenerated




@PPSurgicalOncologyDiscontinueResubmitNoCancel @ProviderPortal
Scenario: SurgicalOncology: Discontinue & Resubmit Approved Auth - Treatment Given no
   
    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_SurgicalOncology.feature@PPSurgicalOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # go to home page and Search via auth number  
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()

    # Go to Approved Verified Tab Perform Discontinue on our auth
    * Ele(span.txt,'Approved/Verified').scroll().waitFor().click()
    * Ele(button.txt,'Discontinue').waitFor().click()

    # Select treatment given No 
    * Ele(button.txt,'No').waitFor().click().delay(8000)

    # Enter Discontinue reason and last treatment date
    * Ele(span.txt,'Patient has declined further treatment').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoidWithSubmit').waitFor().click()
    * dialog(true)
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().scroll().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().scroll().click().delay(10000)

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.SurgOncApprovedRegimen).waitFor().click().delay(7000)

    # Add Treatment StartDate
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').waitFor().clear().delay(4000)
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').input(dateTime.addDaysCurrentDate(90) + Key.ENTER)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(5000)

    # Administrative Information & Request Priority & Validate Request
    # * Ele(div.txt,'No').waitFor().click()
    # * Ele(div.txt,'Standard').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(5000)
    
    # Click on Submit button
    * Ele(a.partTxt,'Submit Treatment Request').waitFor().click().delay(15000)

    # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Surgical Oncology Auth Generated by Discontinue ReSubmit: "+ newauthgenerated
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted pending review Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Surgical Oncology Auth Generated By Discontinue ReSubmit Voided via API "+ newauthgenerated