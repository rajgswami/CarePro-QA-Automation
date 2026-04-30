 @Oncology
Feature: Oncology: Perform Needs Attention on Oncology auth


@UMOncologyPendingReviewNeedsAttention @UMPortal
Scenario Outline: Oncology: CR Approve PendReview Skip Q&A Auth created by IC - <userType>
 
    # Define after sceanrio for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Oncology.feature@OncologyPendingReview') {isVoid: 0}
    
    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<userName>), password: #(<password>)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
   
    # Proceed to activity perform Needs Attention 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'9d1cdc54-8113-e911-80e6-005056855f9a').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Activity/NeedsAttention')
    
    # Select Needs Attention reason codes
    * if(!Ele(div.txt,'Needs Attention',"isExists")) karate.fail("Needs Attention title not displayed")
    * match Ele(div.id,'authRequestId_GUID').getText() == refNumber

    # Reason code selection form Peer to Peer section
    * if(!Ele(div.txt,'Peer to Peer:',"isExists")) karate.fail("Peer to Peer section title not displayed")
    * if(!Ele(span.txt,'The Clinical Reviewer has requested a Peer to Peer conversation with the requesting provider. Requesting reason:',"isExists")) karate.fail("Peer to Peer conservation not displayed")
    * Ele(label.txt,'Request does not meet Health Plan policy').waitFor().click()
    * Ele(label.txt,'Request does not meet Medicare CMS guidelines').waitFor().click()

    # UI validation for Missing Information section
    * if(!Ele(div.txt,'Missing Information:',"isExists")) karate.fail("Missing Information section title not displayed")
    
    # Reason code selection from Missing Information - General section
    * if(!Ele(span.txt,"General","isExists"))karate.fail("General not displayed")
    * Ele(label.txt,'Most recent progress notes, including assessment, treatment history and treatment plan.').waitFor().click()
    * Ele(label.txt,'Chemotherapy Order').waitFor().click()

    # Reason code selection from Missing Information - Cardiology section
    * if(!Ele(span.txt,"Cardiology","isExists"))karate.fail("Cardiology section title not displayed")
    * Ele(label.txt,'Most Recent Echo/ MUGA Scan').waitFor().click()
    * Ele(label.txt,'Most Recent Stress Test').waitFor().click()

    # Reason code selection from Missing Information - Medical Oncology Scans section
    * if(!Ele(span.txt,"Medical Oncology Scans:","isExists"))karate.fail("Medical Oncology Scans section title not displayed")
    * Ele(label.txt,'CT, PET, or MRI report performed within 6 months of the treatment start date').waitFor().click()
    * Ele(label.txt,'For Immunotherapy Agents (e.g. Keytruda, Opdivo, Tecentriq, Avastin, and Alimta): Radiographic Imaging (e.g. CT scans, for response evaluation), required every 3 months for continuation').waitFor().click()
   
    # Reason code selection from Missing Information - Pathology section
    * if(!Ele(span.txt,"Pathology:","isExists"))karate.fail("Pathology section title not displayed")
    * Ele(label.txt,'HER-2/neu Test Result (IHC or FISH)').waitFor().click()
    * Ele(label.txt,'KRAS/NRAS Test Result').waitFor().click()

    # Reason code selection from Missing Information - Labs sectioj
    * if(!Ele(span.txt,"Labs:","isExists"))karate.fail("Labs section title not displayed")
    * Ele(label.txt,'Most recent IgG level').waitFor().click()
    * Ele(label.txt,'Most recent Complete Metabolic Panel (CMP)').waitFor().click()
    
    # Reason code selection from Missing Information - Radiation and/or Imaging requests section
    * if(!Ele(span.txt,"Radiation and/or Imaging requests:","isExists"))karate.fail("Radiation and/or Imaging requests section title not displayed")
    * Ele(label.txt,'Most recent Complete Metabolic Panel (CMP)').waitFor().click()
    * Ele(label.txt,'Last two consecutive PSA blood levels').waitFor().click()
    
    # Validate Submit button 
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
 
    # Validate RFI checkbox on Auth Detail page
    * switchPage(appUrl +'determination/request/detail')
    * if(!Ele(input.id,"isRequestInPendingInfoStatusCb","isExists")) karate.fail("RFI check box not shown on UI")
    * if(!Ele(span.txt,"RFI","isExists")) karate.fail("RFI Stamping not shown on ui ")
  
    # Validate updated entities under Activities section on Auth Detail page
    * replace get_common_login_user_data.LOGINNAME = <userName>
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    * def allActivities = Ele(tr.class + " td", 'activityRow',"locateAll")
    * match allActivities[0].getText().trim() == "Needs Attention"
    * match allActivities[1].getText().trim() == "Mode - Fax"
    * match allActivities[2].getText().trim() == "Missing Information"
    * match allActivities[3].getText().trim() == getloginuserdata.LoggedInUserLableName
    * match allActivities[5].getText().trim() == "Needs Attention"
    * match allActivities[6].getText().trim() == "Mode - Fax"
    * match allActivities[7].getText().trim() == "Peer to peer"
    * match allActivities[8].getText().trim() == getloginuserdata.LoggedInUserLableName

    # now manually remove the RFI status by unchekicng the check box 
    * Ele(input.id,'isRequestInPendingInfoStatusCb').click().delay(5000)
    * if(Ele(span.txt,'RFI',"isExists"))karate.fail("RFI Stamping shown on ui which should not be visible after clicking on check box")
    * print "UM Oncology Needs Attention Added and Validated Successfully for "+ refNumber
  
    # LogOff IC User from UM Portal
    * driver.close()
    * switchPage(appUrl + 'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to PP & confirm the auth is not under needs attention state 
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}
   
    # Go to home page and In Process tab validate RFI removal 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click().delay(5000)
    * Ele(span.txt,'Needs Attention').scroll().waitFor().click().delay(3000)
    * if(Ele(button.id,'documentUploadButton',"isExists")) karate.fail("Auth is still in Needs attention state RFI not removed proper")
    * if(!Ele(span.txt,'No items to display',"isExists")) karate.fail("Auth is still in Needs attention state RFI not removed proper")
    * Ele(span.txt,'In Process').scroll().waitFor().click().delay(3000)
    * if(!Ele(td.txt,refNumber,"isExists")) karate.fail("Auth is not moved to Inprocess after RFI removal")
    * if(!Ele(button.txt,'Withdraw',"isExists")) karate.fail("Withdraw Button Not available for InProcess Auth")
    * print "UM Oncology Needs Attention Added and RFI Validated Successfully for "+ refNumber

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |userName                 |password                   |userType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
 


 
@UMOncologyRFIFileUploadkickout @develop
Scenario Outline: Oncology: create um pending auth add needs attention go to PP and upload doc  - <Payernetwork>
 
    # Supply Data to the created scenario
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    * def getauthcreationdata = db.readRow(<SQLData>)  
 
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})
    
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

    # call General Information common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.MemberRequest})

    # call Requestingprovider common feature to validate 
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

    # Select Place of Service
    * Ele(select.partName,'SiteOfAdministrationType').select("{}"+getauthcreationdata.PlaceOfService).delay(5000)

    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetailsMolina') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs), DateOfBirth : #(getauthcreationdata.DOB) ,  LastName : #(getauthcreationdata.LastName), FirstName : #(getauthcreationdata.FirstName) }
    
    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').waitFor().input(getauthcreationdata.DiagnosisCode)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').waitFor().select("{}"+getauthcreationdata.DiseaseCategory)
    * Ele(select.partName,'TreatmentMedicationType').waitFor().select("{}"+getauthcreationdata.TreatmentType)
    * Ele(select.partName,'Ecog').waitFor().select("{}"+getauthcreationdata.ECOG)
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(5000)

    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click()
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)

    # Supportive Medication
    * Ele(select.partName,'TypeOfMedication').waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(2000)
    * Ele(select.partName,'DirectionsForUse').select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input("1")
    * Ele(select.partName,'NumberOfCycles').waitFor().select("{}2")

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)

    # click next and validate um request step  
    * karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthProceedtoValidateRequestStep')

    # Submit pending review auth 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview' ){ Specialty: #(getauthcreationdata.Specialty)}

    # LogOff IC User from UM Portal
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
   
    # select Needs Attention actvity 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthActivity_Steps.feature@UMAuthActivitySelectNeedsAttention') {refNumber : #(refNumber)}
   
    # select Needs Attention missing information options 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthActivity_Steps.feature@UMAuthActivityAddNeedsAttentionMissingInfoAndSubmit')

    # Validate RFI checkbox on Auth Detail page
    * switchPage(appUrl +'determination/request/detail')
    * if(!Ele(span.txt,"RFI","isExists")) karate.fail("RFI checkbox is not checked")
    * driver.close()
    * print "UM Oncology Needs Attention Added and Validated Successfully for "+ refNumber
   
    # LogOff IC User from UM Portal
    * switchPage(appUrl + 'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Go to home page and Needs Attention tab
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click().delay(5000)
    * Ele(span.txt,'Needs Attention').scroll().waitFor().click().delay(3000)
    
    # locate the auth and click on document upload 
    * Ele(button.id,'documentUploadButton').waitFor().click().delay(3000)

    # Upload supporting dummy document stored in our project files
    * def filePath = karate.toAbsolutePath('classpath:CarePro/files/AutomationTestDocument.pdf')
    * delay(7000)
    * switchFrame(0)
    * Ele(input.type,'file').waitFor().input(filePath).delay(5000)
    * Ele(input.id,'documentUploads').click().delay(8000)
    # * if(!Ele(p.partTxt,'AutomationTestDocument',"isExists")) karate.fail("PDF file not uploaded sucessfully")
    # *  Ele(button.partClass,'ialog-titlebar-clos').click().delay(2000)   

    # officemanager logss off after uploading doc 
    * switchPage(appUrl +'Home/ProviderHome/Home')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to UM Portal again with CR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.CRUMUser), password: #(VAR.CRUMPassword)}
    
    # Search for auth request for which we uploaded doc and check the rfi status
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    * switchPage(appUrl +'determination/request/detail')
    
    # Validate uploaded document in Documents section 
    * if(!Ele(a.txt,"AutomationTestDocument.pdf","isExists")) karate.fail("Uploaded document not shown on UI")
    * if(!Ele(td.txt,"User Upload - Portal","isExists")) karate.fail("Document Type value not shown on ui ")

    # Validate RFI checkbox on Auth Detail page after doc upload for MOlina WA networks 
    * if(Ele(input.id,"isRequestInPendingInfoStatusCb.pdf","isExists")) karate.fail("RFI check box shown on UI after doc upload which should not get displayed")
    * if(Ele(span.txt,"RFI","isExists")) karate.fail("RFI Stamping shown on ui after doc upload for molina WA networks which should not be visible ")

    # # Validate RFI checkbox on Auth Detail page after doc upload for NON MOlina WA networks 
    # * if(!Ele(input.id,"isRequestInPendingInfoStatusCb","isExists")) karate.fail("RFI check box not shown on UI")
    # * if(!Ele(span.txt,"RFI","isExists")) karate.fail("RFI Stamping not shown on ui ")
  
    # # now manually remove the RFI status by unchekicng the check box 
    # * Ele(input.id,'isRequestInPendingInfoStatusCb').click().delay(5000)
    # # * Ele(button.txt,'No').waitFor().click().delay(5000)
    # * if(Ele(span.txt,'RFI',"isExists"))karate.fail("RFI Stamping shown on ui which should not be visible after clicking on check box")
 
    # LogOff IC User from UM Portal
    * driver.close()
    * switchPage(appUrl + 'Determination/Search/Search')
    * call read('classpath:CarePro/Common/logout.feature')

    # Login to PP & confirm the auth is not under needs attention state 
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}
   
    # Go to home page and In Process tab validate RFI removal 
    * Ele(a.txt,'Home').waitFor().click().delay(3000)
    * Ele(input.id,'authNumber').clear().input(refNumber)
    * Ele(button.id,'btnSearch').click().delay(5000)
    * Ele(span.txt,'Needs Attention').scroll().waitFor().click().delay(3000)
    * if(Ele(button.id,'documentUploadButton',"isExists")) karate.fail("Auth is still in Needs attention state RFI not removed proper")
    * if(!Ele(span.txt,'No items to display',"isExists")) karate.fail("Auth is still in Needs attention state RFI not removed proper")
    * Ele(span.txt,'In Process').scroll().waitFor().click().delay(3000)
    * if(!Ele(td.txt,refNumber,"isExists")) karate.fail("Auth is not moved to Inprocess after RFI removal")
    * if(!Ele(button.txt,'Withdraw',"isExists")) karate.fail("Withdraw Button Not available for InProcess Auth")

    * print "UM Oncology Auth Needs attention added and System handling of RFI kick-out due to file upload events validated "+ refNumber
        
    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |Payernetwork                       |SQLData                                                                |
    # |HumanaRisk MiameDiade               |UMSQLData.get_um_oncology_pendreview_auth_creation                     |
    |MOLINA HEALTHCARE MARKETPLACE WA    |UMSQLData.get_um_oncology_pendreview_auth_molina_marketplaceWA_creation|
    |MOLINA IMC APPLE HEALTH MEDICAID WA |UMSQLData.get_um_oncology_pendreview_auth_molina_imcappleWA_creation   |

   