@UMDupAuthValidation @UMPortal
Feature: Surgical Oncology: Validate Duplicate request submission
     
@UMSurgicalOncologyPendingReviewDupCheck
Scenario: Surgical Oncology: Submit duplicate Request with pending status and validate duplicate request message

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyPendReview')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.ProviderRequest)
    * Ele(input.partId,'IsPatientInOffice').click()
  
    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)
   
    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)

    # Add Patient Information
    * Ele(input.partName,'ExternalId').scroll().input(getauthcreationdata.PatientMemberID)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.SurgOncDiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.SurgOncServiceItem)
    * Ele(input.id,'btnSearchServiceItem').click()
    * Ele(span.partTxt,getauthcreationdata.SurgOncServiceItem).click().delay(5000)
    * Ele(input.partId,'ServiceItem_Quantity').input(getauthcreationdata.ServiceItemQuantity)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
  
    # Click on Next button
    * Ele(button.txt,'Next').click().delay(3000)
    * Ele(button.id,'btnSubmit').click().delay(20000)
    * match Ele(div.id,'validationMessageDiv','getText') contains refNumber
    * print "UM Surgical Oncology Pending Duplicate Auth Validated: "+ refNumber



@UMSurgicalOncologyApprovedDupCheck
Scenario: Surgical Oncology: Submit duplicate Request with approved status and validate duplicate request message

    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # create pending review auth
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_SurgicalOncology.feature@UMSurgicalOncologyApproved')  {isVoid: 0}
 
    # LogOff User
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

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
    * Ele(input.partId,'IsPatientInOffice').click()

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Select Place of Service
    * Ele(select.partName,'SiteOfServiceType').scroll().waitFor().select("{}"+getauthcreationdata.SiteOfService).delay(5000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Tin').input("12-3456789")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address1').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_City').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Zipcode').input("12343")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_PlaceOfServiceName').input("test")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Npi').input("2323232345")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address2').input("42342").delay(3000)
    * Ele(select.id,'PlaceOfServiceBaseViewModel_State').select("{}FL")

    # Add Patient Information
    * Ele(input.partName,'ExternalId').scroll().input(getauthcreationdata.PatientMemberID)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(input.placeholder,'Feet').waitFor().scroll().input(getauthcreationdata.Feet)
    * Ele(input.placeholder,'Inches').input(getauthcreationdata.Inches)
    * Ele(input.placeholder,'In lbs.').input(getauthcreationdata.Lbs + Key.TAB)
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.75"

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').scroll().input(getauthcreationdata.SurgOncDiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.SurgOncDiagnosisCode).waitFor().click().delay(5000)
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.SurgOncDiseaseCategory)

    # Clinical Q&A
    * Ele(label.partTxt,getauthcreationdata.SurgOncIndication).scroll().waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.SurgOncTumourType).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Stagingwithimagingperformed).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Ispatienteligibleforsurgery).waitFor().click()
    * Ele(label.partTxt,getauthcreationdata.Indicationforprocedure).waitFor().click()

    
    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click()

    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.SurgOncApprovedRegimen).waitFor().click().delay(6000)
    # * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)

    # Treatment Start Date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(1)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(5000)

    # Click on Next button
    * Ele(button.txt,'Next').click().delay(10000)
    * Ele(button.id,'btnSubmit').click().delay(20000)
    * match Ele(div.id,'validationMessageDiv','getText') contains refNumber
    * print "UM Surgical Oncology Approved Duplicate Auth Validated: "+ refNumber

