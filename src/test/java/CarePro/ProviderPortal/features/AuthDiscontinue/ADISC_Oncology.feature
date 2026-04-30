 @PPOncology @parallel=false
Feature: Oncology: Discontinue auth requests


@PPOncologyDiscontinueYes @ProviderPortal
Scenario: Oncology: Discontinue Approved Auth Treatment Given YES via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # Go to home page and Search via auth number  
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
    * Ele(span.txt,'ChangedMedication').waitFor().click()
    * Ele(input.name,'dtpicker').waitFor().scroll().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    * Ele(button.partData,'submitDiscontinue').waitFor().click()
    * dialog(true)

    # Go to home page and In Process tab Validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Other').scroll().waitFor().click()
    
    # Open discontinued auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Discontinue Treatment'
    * print "PP Oncology Approved Auth Treatment Given Yes Discontinued: "+ refNumber

  

@PPOncologyDiscontinueNoCancel @ProviderPortal
Scenario: Oncology: Discontinue Approved Auth Treatment Given no cancel via Home Page Approved Verified tab


    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # Go to home page and Search via auth number  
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
    * Ele(span.txt,'Intolerable Side Effects').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoid').waitFor().click()
    * dialog(true)

    # Go to home page and In Process tab Validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Other').scroll().waitFor().click()
    
    # Open discontinued auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Cancel'
    * print "PP Oncology Approved Auth Treatment Given No Cancel Discontinued: "+ refNumber


    
@PPOncologyDiscontinueNoVoid @ProviderPortal
Scenario: Oncology: Discontinue Approved Auth Treatment Given no void via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # Go to home page and Search via auth number  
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
    * Ele(span.txt,'Incorrect J-code entered').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoid').waitFor().click()
    * dialog(true)

    # Go to home page and In Process tab Validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Other').scroll().waitFor().click()
    
    # Open discontinued auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Void'
    * print "PP Oncology Approved Auth Treatment Given No Void Discontinued: "+ refNumber


    
   
@PPOncologyDiscontinueYesResubmit @ProviderPortal
Scenario: Oncology: Discontinue & Resubmit Approved Auth - Treatment Given YES
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # Go to home page and Search via auth number  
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
    * Ele(span.txt,'ChangedMedication').waitFor().click()
    * Ele(input.name,'dtpicker').waitFor().scroll().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    * Ele(button.partData,'submitDiscontinueWithSubmit').waitFor().click()
    * dialog(true)
    * print "PP Oncology Auth Sucessfully Discontinued and sent for resubmit: "+ refNumber
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    
    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * delay(3000)
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(15000)
    
    # Supportive Medication

    * Ele(input.partName,'DirectionsForUse.Id_input').click().input(getauthcreationdata.DirectionForUse).delay(2000)
    * Ele(input.partName,'ServiceItem.Dosage.Value').input('100')
    * selectOption(select.partName,'NumberOfCycles',"{}1")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.txt,'Next').waitFor().click().delay(10000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.txt,'Validate Request').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(20000)

   # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Oncology Auth Generated by Discontinue ReSubmit: "+ newauthgenerated
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted approved Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Oncology Auth Generated By ReSubmit Voided via API "+ newauthgenerated



@PPOncologyDiscontinueNoCancel @ProviderPortal
Scenario: Oncology: Discontinue & Resubmit Approved Auth - Treatment Given no cancel

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyApproved')  {isVoid: 0}
    * delay(90000)

    # Go to home page and Search via auth number  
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
    * Ele(span.txt,'Intolerable Side Effects').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoidWithSubmit').waitFor().click()
    * dialog(true)
    * print "PP Oncology Auth Sucessfully Discontinued and sent for resubmit: "+ refNumber
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    
    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RegimenName).waitFor().scroll().click().delay(15000)
    * selectOption(select.class,'regimenMedPurchaseTypeSelect',"{}"+getauthcreationdata.PurchaseType)
    * delay(3000)
    * Ele(label.partTxt,getauthcreationdata.RequiredMedication).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(15000)
    
    # Supportive Medication
    * Ele(input.partName,'DirectionsForUse.Id_input').click().input(getauthcreationdata.DirectionForUse).delay(2000)
    * Ele(input.partName,'ServiceItem.Dosage.Value').input('100')
    * selectOption(select.partName,'NumberOfCycles',"{}1")
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.txt,'Next').waitFor().click().delay(10000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.txt,'Validate Request').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(20000)

    # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Oncology Auth Generated by Discontinue ReSubmit: "+ newauthgenerated
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted Approved Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Oncology Auth Generated By ReSubmit Voided via API "+ newauthgenerated
