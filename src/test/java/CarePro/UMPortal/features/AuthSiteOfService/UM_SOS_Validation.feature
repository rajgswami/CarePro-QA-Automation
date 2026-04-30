@UMPortal @SOS @parallel=false @UMAuthCreation
Feature: SiteofService: Create New Auth Requests with different site of service facility options

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    


@CardiologyPendReviewSOSManualform
Scenario Outline: Cardiology: New Pending Review auth with site of service manual form - <SiteOfService>

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SqlData>)
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
   
    # call General Information common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Site of service manual form no servicing provider since sos is Diagnostic center & Outpatient 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMSOSOutpatientFacilityDiagnosticcenterManualform',{StaticSiteOfService:'<SiteOfService>'})

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    # Add clinical Information like primary service and Dx Code
    * Ele(input.partName,'PrimaryServiceCodeDesc').scroll().input(getauthcreationdata.PrimaryService)
    * Ele(li.partTxt,getauthcreationdata.PrimaryService).waitFor().click()
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(3000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Custom Selection 
    * Ele(input.id,'serviceItemSearchTermCardio').input(getauthcreationdata.AdditionalServiceItem)
    * Ele(input.value,'ADD ANOTHER SERVICE').scroll().click()
    * Ele(span.txt,getauthcreationdata.AdditionalServiceItem).click()
    * match Ele(tr.serviceitemtype,'Custom Procedure','title') == getauthcreationdata.AdditionalServiceItem

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    
    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page 
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")

    # validate submitted by phone fax details 
    * if(!Ele(span.txt,'0000000000' ,"isExists")) karate.fail("SubmittedByPhone not displayed on review and submit page")
    * if(!Ele(span.txt,'0101010101' ,"isExists")) karate.fail("SubmittedByFax not displayed on review and submit page")
   
    # Click on Submit button  
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM Cardiology Pend Review SOS Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}

    # Search and open the auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # proceed to modify site of service details 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifySOSInformation') {SiteOfService:'<SiteOfService>'}
    * print "UM Cardiology Pend Review SOS Auth Modified&Validated: "+ refNumber

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |SiteOfService       | ServiceTypeID |SqlData                                                        |
    |Diagnostic Center   |725060006      |UMSQLData.get_um_cardiology_pendreview_countycare_auth_creation|
    |Outpatient Facility |725060007      |UMSQLData.get_um_cardiology_pendreview_countycare_auth_creation|




@CardiologyApprovedSOSSearchandSelect
Scenario Outline: Cardiology: Approved auth with site of service search and select form - <SiteOfService>

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SqlData>)
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
        
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
    
    # call General Information common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

    # call Requestingprovider common feature to validate 
    *  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Requesting Provider Performing the Procedure 
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Site of service search and select form
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMSOSDiagnosticCenterOutpatientsearchandselectform',{ SiteOfService: '<SiteOfService>', ServiceTypeID: '<ServiceTypeID>',FacilityName : getauthcreationdata.FacilityName, FacilityTIN: getauthcreationdata.FacilityTIN , FacilityNPI: getauthcreationdata.FacilityNPI})

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    * match Ele(span.id,'bSAMessageDiv').waitFor().getText() == "BSA for the entered Height and Weight is 2.95"

    # Add clinical Information like primary service and Dx Code
    * Ele(input.partName,'PrimaryServiceCodeDesc').scroll().input(getauthcreationdata.PrimaryService)
    * Ele(li.partTxt,getauthcreationdata.PrimaryService).waitFor().click()
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(label.id,'b5d98275-b150-ed11-a2f5-00505685e721').waitFor().click()

    # Add clinical Information
    * Ele(button.id,'findRegimensButton').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(3000)
    * Ele(input.value,'4e5ebe18-9382-eb11-a2e3-005056859d98').waitFor().scroll().click()
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(8000)

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    
    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review and submit page
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")

    # validate submitted by phone fax details 
    * if(!Ele(span.txt,'0000000000' ,"isExists")) karate.fail("SubmittedByPhone not displayed on review and submit page")
    * if(!Ele(span.txt,'0101010101' ,"isExists")) karate.fail("SubmittedByFax not displayed on review and submit page")
   
    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM Cardiology Approved SOS Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}

    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}

    # Validate site of service details after submission
    * switchPage(appUrl +'determination/request/detail')
    * if(!Ele(span.txt,'<SiteOfService>' ,"isExists")) karate.fail("SOS Search Select name not displayed after Submission")
    * if(!Ele(span.txt, getauthcreationdata.FacilityName ,"isExists")) karate.fail("SOS Search Select Facility name not displayed after Submission")
    * if(!Ele(span.txt,'4444477777' ,"isExists")) karate.fail("SOS Search Select Practice Phone not displayed after Submission")
    * if(!Ele(span.txt,'8888833333' ,"isExists")) karate.fail("SOS Search Select Practice Fax not displayed after Submission")
    * print "UM Cardiology Approved SOS Auth data Validated after Generation: "+ refNumber

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |SiteOfService       | ServiceTypeID |SqlData                                                        |
    |Diagnostic Center    |725060006 |UMSQLData.get_um_cardiology_approved_wellcare_auth_creation|
    |Outpatient Facility  | 725060007|UMSQLData.get_um_cardiology_approved_wellcare_auth_creation|
    # |Diagnostic Center    |725060006 |UMSQLData.get_um_cardiology_approved_HomeStateHealth_auth_creation|
    # |Outpatient Facility  | 725060007|UMSQLData.get_um_cardiology_approved_HomeStateHealth_auth_creation|


