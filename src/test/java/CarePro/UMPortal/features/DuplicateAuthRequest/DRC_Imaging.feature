 @UMImaging @UMPortal
Feature: Imaging: Validate Duplicate request submission



     
@UMImagingPendRevDupCheck 
Scenario: Imaging: Submit duplicate Request with pending review status and validate duplicate request message

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Imaging.feature@ImagingPendReview')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Imaging request
    # General Information
 * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.MemberRequest)

   # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})


    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.SiteOfService)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getauthcreationdata.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)

    # Add clinical Information like primary service and diagnocode
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(7000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.ProcedureCode)
    * Ele(input.value,'ADD ANOTHER SERVICE').scroll().click()
    * Ele(span.txt,getauthcreationdata.ProcedureCode).click()
    * match Ele(tr.serviceitemtype,'Custom Procedure','title') == getauthcreationdata.ProcedureCode

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click().delay(15000)

    # Validate Duplicate Popup  
    * match Ele(div.id,'validationErrorModalWindow','getText') contains refNumber
    * print "UM Imaging Pending Duplicate Auth Validated: "+ refNumber

        
@ImagingApprovedDupCheck
Scenario: Imaging: Submit duplicate Request with approved status and validate duplicate request message

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create approved review auth
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Imaging.feature@ImagingApproved')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # Create New Imaging request
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.ProviderRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click()
    * Ele(input.partName,'SubmittedByName').input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').select("{}"+getauthcreationdata.SiteOfService)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getauthcreationdata.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.MemberId).waitFor().click()
    * Ele(input.value,'Select Member').click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)

    # Add clinical Information like primary service and diagnocode
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click().delay(6000)
    
    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA2).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA3).waitFor().click()
    * Ele(label.txt,getauthcreationdata.QA4).waitFor().click()
    * Ele(label.checkboxitemvalue,'6e315c50-00ee-ea11-a2ee-00505685f608').waitFor().click().delay(3000)

    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click().delay(6000)

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(6000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # Click on Next button
    * Ele(button.txt,'Next').click().delay(15000)

    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click().delay(15000)

    # Validate Duplicate Popup  
    * match Ele(div.id,'validationErrorModalWindow','getText') contains refNumber
    * print "UM Imaging Approved Duplicate Auth Validated: "+ refNumber

    
