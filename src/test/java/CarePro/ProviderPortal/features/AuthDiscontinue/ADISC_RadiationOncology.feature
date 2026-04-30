 @PPRadiationOncology @parallel=false
Feature: Radiation Oncology: Discontinue auth requests


@PPRadiationOncologyDiscontinueYes @ProviderPortal
Scenario: Radiation Oncology: Discontinue Approved Auth Treatment Given YES via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Progression of Disease').waitFor().click()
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
    * print "PP Radiation Oncology Approved Auth Treatment Given Yes Discontinued: "+ refNumber


    
@PPRadiationOncologyDiscontinueNoCancel @ProviderPortal
Scenario: Radiation Oncology: Discontinue Approved Auth Treatment Given No Cancel via Home Page Approved Verified tab


    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Patient has declined further treatment').waitFor().click()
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
    * print "PP Radiation Oncology Approved Auth Treatment Given No Cancel Discontinued: "+ refNumber
   


@PPRadiationOncologyDiscontinueNoVoid @ProviderPortal
Scenario: Radiation Oncology: Discontinue Approved Auth Treatment Given No Void via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Incorrect Diagnosis entered').waitFor().click()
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
    * print "Radiation Oncology Approved Auth Treatment Given No Void Discontinued: "+ refNumber

    


@PPRadiationOncologyDiscontinueResubmitYes @ProviderPortal
Scenario: Radiation Oncology: Discontinue & Resubmit Approved Auth - Treatment Given YES
   
    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Progression of Disease').waitFor().click()
    * Ele(input.name,'dtpicker').waitFor().scroll().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    * Ele(button.partData,'submitDiscontinueWithSubmit').waitFor().click()
    * dialog(true)
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(label.txt,getauthcreationdata.RadOncStaticIndication).waitFor().click()
    * Ele(label.txt,getauthcreationdata.RadOncStaticStage).waitFor().click()
    * Ele(a.id,'Next').scroll().waitFor().click()

    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RadOncStaticRegimen).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality2).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)

    * Ele(input.id,'ServiceRequest_TreatmentStartDate').waitFor().clear()
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').input(dateTime.addDaysCurrentDate(90) + Key.ENTER)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(4000)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(9000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    # * Ele(div.txt,'Standard').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(8000)
    
    # Click on Submit button
    * Ele(a.partTxt,'Submit Treatment Request').scroll().waitFor().click().delay(15000)

    # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Radiation Oncology Auth Generated by Discontinue ReSubmit: "+ newauthgenerated
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted approved Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Radiation Oncology Auth Generated By Discontinue ReSubmit Voided via API "+ newauthgenerated


    
    
@PPRadiationOncologyDiscontinueResubmitNoCancel @ProviderPortal
Scenario: Radiation Oncology: Discontinue & Resubmit Approved Auth - Treatment Given no

    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_RadiationOncology.feature@PPRadiationOncologyApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Patient has declined further treatment').waitFor().click()
    * Ele(button.partData,'submitDiscontinueCancelVoidWithSubmit').waitFor().click()
    * dialog(true)
    * delay(10000)
    
    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    
    # Select Treatment Modality Regimen
    * Ele(td.txt,getauthcreationdata.RadOncStaticRegimen).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.RadOncAdditionalModality2).waitFor().click()
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)

    * Ele(input.id,'ServiceRequest_TreatmentStartDate').waitFor().clear()
    * Ele(input.id,'ServiceRequest_TreatmentStartDate').input(dateTime.addDaysCurrentDate(90) + Key.ENTER)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(4000)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    # * Ele(div.txt,'Standard').waitFor().click()
    * Ele(a.partTxt,'Validate Request').click().delay(8000)

    # Click on Submit button
    * Ele(a.partTxt,'Submit Treatment Request').scroll().waitFor().click().delay(9000)

    # Save reference number into variable
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Radiation Oncology Auth Generated by Discontinue ReSubmit: "+ newauthgenerated
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted approved Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Radiation Oncology Auth Generated By Discontinue ReSubmit Voided via API "+ newauthgenerated