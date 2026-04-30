@ProviderPortal @PPOncology @parallel=false
Feature: Oncology: Withdraw and resubmit Oncology requests


@OncologyWithdraw
Scenario: Oncology: Withdraw pending review auth via Home page In Process tab
   
 
    # Defining after scenario for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyPendingReview')  {isVoid: 0}

    # Go to home page and In Process tab 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'In Process').scroll().waitFor().click()
    
    # Perform withdraw
    * Ele(button.txt,'Withdraw').waitFor().click().delay(3000)
    * Ele(span.txt,'WrongTSD').waitFor().click()
    * Ele(button.partData,'submitWithdraw').waitFor().click()
    * dialog(true)

    # Go to home page and In Process tab validate withdraw 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'Withdrawn').scroll().waitFor().click()
    
    # Open withdrawn auth and validate UI status 
    * Ele(td.txt,refNumber).waitFor().click()
    * match Ele(td.partTxt,'Authorization status','getText') contains 'Request withdrawn by specialist'
    * print "PP Oncology Pending Review Auth Withdrawn Sucessfully: "+ refNumber



    
@PPOncologyWithdrawResubmit
Scenario: Oncology: withdraw and resubmit a pending review auth via Home Page InProcess Tab
   
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create pending review auth
    * call read('classpath:CarePro/ProviderPortal/features/AuthCreation/AC_Oncology.feature@PPOncologyPendingReview')  {isVoid: 0}

    # Go to home page and In Process tab 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * selectOption(select.id,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click()
    * Ele(span.txt,'In Process').scroll().waitFor().click()
   
    # Perform withdraw Resubmit
    * Ele(button.txt,'Withdraw').waitFor().click().delay(3000)
    * Ele(span.txt,'AgainstTreatment').waitFor().click()
    * Ele(button.partData,'submitResubmit').waitFor().click()
    * dialog(true)
    * print "PP Oncology Auth Sucessfully Withdrawn and sent for resubmit: "+ refNumber
    * delay(10000)

    # Perform Resubmission
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    * Ele(a.txt,'Next').waitFor().click().delay(10000)
    
    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.AnotherMedication)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.AnotherMedication).waitFor().click().delay(9000)
     
   # Supportive Medication
   * selectOption(select.id,'ServiceItemViewModels_0__ServiceItem_TypeOfMedication',"{}"+getauthcreationdata.PurchaseType)
   * Ele(input.partName,'DirectionsForUse.Id_input').click().input(getauthcreationdata.DirectionForUse).delay(2000)
   * Ele(input.partId,'CustomDosageValues').click().input("121.09")
   * selectOption(select.partName,'NumberOfCycles',"{}2")
   * Ele(input.partClass,'serviceItemDatePicker').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1000)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(a.id,'Next').click().delay(9000)

    # Administrative Information & Request Priority & Validate Request
    * Ele(div.txt,'No').waitFor().click()
    * Ele(div.txt,'Provider Office').waitFor().click()
    * Ele(a.txt,'Validate Request').click().delay(15000)

    # Add Peer Contact Details
    * Ele(input.id,'peerContactName').input("Test Name")
    * Ele(input.id,'peerPhoneNumber').input("1231231234")
    * Ele(input.id,'peerPhoneExtension').input("123")

    # Click on Submit button
    * Ele(a.txt,'Submit Medication Request').scroll().waitFor().click().delay(20000)
    * retry(100,3000).waitFor(tag.strong)
    * match text(tag.strong).trim() == "RECEIVED"

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)

    # Sort the NCH number on descending
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)

    # Capture the resubmitted auth geenrated 
    * def newauthgenerated = Ele(td.class,'displayAuthClick','getText')
    * print "PP Oncology Pending Review Auth Generated by Withdraw ReSubmit: "+ newauthgenerated

    # Clean the resubmitted pending review Auth via void API
    * call read('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName') {authReqName : #(newauthgenerated)}
    * print "PP Oncology Pending Review Auth Generated By ReSubmit Voided via API "+ newauthgenerated

    