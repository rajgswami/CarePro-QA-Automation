 @PPCardiology @parallel=false
Feature: Cardiology: Discontinue auth requests


@PPCardiologyDiscontinueYes @ProviderPortal
Scenario: Cardiology: Discontinue Approved Auth Treatment Given YES via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyAutoApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Decided against the Procedure').waitFor().click()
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
    * print "PP Cardiology Approved Auth Treatment Given Yes Discontinued: "+ refNumber



@PPCardiologyDiscontinueNoCancel @ProviderPortal
Scenario: Cardiology: Discontinue Approved Auth Treatment Given no cancel via Home Page Approved Verified tab


    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyAutoApproved')  {isVoid: 0}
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
    * print "PP Cardiology Approved Auth Treatment Given No Cancel Discontinued: "+ refNumber
   

    
@PPCardiologyDiscontinueNoVoid @ProviderPortal
Scenario: Cardiology: Discontinue Approved Auth Treatment Given novoid via Home Page Approved Verified tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyAutoApproved')  {isVoid: 0}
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
    * print "Cardiology Approved Auth Treatment Given No Void Discontinued: "+ refNumber

  

@PPCardiologyDiscontinueResubmitYes @ProviderPortal
Scenario: Cardiology: Discontinue & Resubmit Approved Auth - Treatment Given YES
   
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyAutoApproved')  {isVoid: 0}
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
    * Ele(span.txt,'Decided against the Procedure').waitFor().click()
    * Ele(input.name,'dtpicker').waitFor().scroll().input(dateTime.addDaysCurrentDate(2) + Key.ENTER).delay(2000)
    * Ele(button.partData,'submitDiscontinueWithSubmit').waitFor().click()
    * dialog(true)

    * print "PP Cardiology Approved Auth Sucessfully Discontinue and sent for resubmit: "+ refNumber
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().click().delay(10000)

     # Selecting Regimen
    * Ele(td.txt,getauthcreationdata.CardiologyServiceGroup).waitFor().click()
       
    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(5)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(20000)
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * def newauthgenerated = Ele(td.class,'displayAuthClick','getText')
    * print "PP Cardiology Approved Auth Generated by Discontinue ReSubmit: "+ newauthgenerated

    # Clean the resubmitted pending review Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Cardiology Auth Generated By ReSubmit Voided via API "+ newauthgenerated


    

@PPCardiologyDiscontinueNoCancel @ProviderPortal
Scenario: Cardiology: Discontinue & Resubmit Approved Auth - Treatment Given no

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create auto approved auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Cardiology.feature@PPCardiologyAutoApproved')  {isVoid: 0}
    * delay(100000)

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

    * print "PP Cardiology approved Auth Sucessfully Discontinue and sent for resubmit: "+ refNumber
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().click().delay(10000)

    * Ele(td.txt,getauthcreationdata.CardiologyServiceGroup).waitFor().click()

    * Ele(button.id,'btnUseThisRegimen').scroll().waitFor().click().delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(5)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(a.txt,'Submit Service Request').scroll().waitFor().click().delay(3000)
    * retry(100,3000).waitFor(tag.strong)
    * def newauthgenerated = text("span b:nth-of-type(2)")
    * print "PP Cardiology Approved Auth Generated by Discontinue ReSubmit: "+ newauthgenerated

    # Verify auth request Approved and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * delay(90000)

    # Clean the resubmitted Approved Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Cardiology Auth Generated By ReSubmit Voided via API "+ newauthgenerated
   