@UMPortal @Cardiology
Feature: Cardiology : Perform Needs Attention on Cardiology auth


@UMCardiologyNeedsAttention
Scenario Outline: Cardiology: CR Approve PendReview Skip Q&A Auth created by IC - <userType>
 
    # Define after scenario for deleting auth in case of failrue and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})

    # Create New Cardiology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_Cardiology.feature@CardiologyPendReview') {isVoid: 0}
    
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
    * Ele(label.txt,'Request does not meet the following compendia: NCCN, Clinical Pharmacology, Micromedex, Lexicomp, or American Hospital Formulary Service Lexi-Drug').waitFor().click()
    * Ele(label.txt,'Request does not meet American College of Cardiology (ACR) guidelines').waitFor().click()

    # UI validation for Missing Information section
    * if(!Ele(div.txt,'Missing Information:',"isExists")) karate.fail("Missing Information section title not displayed")
    
    # Reason code selection from Missing Information - General section
    * if(!Ele(span.txt,"General","isExists"))karate.fail("General not displayed")
    * Ele(label.txt,'Please provide a copy of the published/reported, peer-reviewed reference/article/paper/literature.').waitFor().click()
    * Ele(label.txt,'Prior Failure to IV Zofran or Kytril with the same regimen.').waitFor().click()

    # Reason code selection from Missing Information - Cardiology section
    * if(!Ele(span.txt,"Cardiology","isExists"))karate.fail("Cardiology section title not displayed")
    * Ele(label.txt,'Most Recent Holter Monitor').waitFor().click()
    * Ele(label.txt,'Most Recent Device Interrogation Report').waitFor().click()

    # Reason code selection from Missing Information - Medical Oncology Scans section
    * if(!Ele(span.txt,"Medical Oncology Scans:","isExists"))karate.fail("Medical Oncology Scans section title not displayed")
    * Ele(label.txt,'CT, PET, or MRI report performed within 6 months of the treatment start date').waitFor().click()
    * Ele(label.txt,'For Immunotherapy Agents (e.g. Keytruda, Opdivo, Tecentriq, Avastin, and Alimta): Radiographic Imaging (e.g. CT scans, for response evaluation), required every 3 months for continuation').waitFor().click()
   
    # Reason code selection from Missing Information - Pathology section
    * if(!Ele(span.txt,"Pathology:","isExists"))karate.fail("Pathology section title not displayed")
    * Ele(label.txt,'Genetic testing/Mutation analysis report: EGFR, ALK, ROS1, BRAF, NTRK1/2/3, MET and RET').waitFor().click()
    * Ele(label.txt,'Genetic testing/Mutation analysis report: EGFR (Epidermal Growth Factor Receptor mutation)').waitFor().click()

    # Reason code selection from Missing Information - Labs section
    * if(!Ele(span.txt,"Labs:","isExists"))karate.fail("Labs section title not displayed")
    * Ele(label.partTxt,'Last 3 months of Hemoglobin results').waitFor().click()
    * Ele(label.txt,'Most recent Complete Metabolic Panel (CMP)').waitFor().click()
    
    # Reason code selection from Missing Information - Radiation and/or Imaging requests section
    * if(!Ele(span.txt,"Radiation and/or Imaging requests:","isExists"))karate.fail("Radiation and/or Imaging requests section title not displayed")
    * Ele(label.txt,'Treatment plan including all coding').waitFor().click()
    * Ele(label.txt,'Treatment history with Radiation modality and site of treatment').waitFor().click()
    
    # Validate Submit button 
    * Ele(input.partValue,'SUBMIT').waitFor().click()
    * Ele(button.partClass,'message-okay-button').waitFor().click()
 
    # Validate RFI checkbox on Auth Detail page
    * switchPage(appUrl +'determination/request/detail')
    * if(!Ele(span.txt,"RFI","isExists")) karate.fail("RFI checkbox is not checked")
 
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
    * print "UM Needs Attention Added and Validated Successfully for "+ refNumber

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |userName                 |password                   |userType                   |
    |VAR.intakeUMUser         |VAR.intakeUMPassword       |"Intake Coordinator user"  |
    |VAR.FLRUMUser            |VAR.FLRUMPassword          |"First Level Reviewer user"|
    |VAR.CRUMUser             |VAR.CRUMPassword           |"Clinical Reviewer user"   |
 