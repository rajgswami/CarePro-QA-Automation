@parallel=false
Feature: UM Portal Auth Request Details > Activity tab  steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'



@ignore @UMAuthActivityAddNeedsAttentionMissingInfoAndSubmit
Scenario: UM Auth Activity Needs Attention Missing Info options check

    # dont choose from peer to peer go to Missing Information section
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




@ignore @UMAuthActivitySelectNeedsAttention
Scenario: UM select the Auth Activity Needs Attention

    # Proceed to activity perform Needs Attention 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'9d1cdc54-8113-e911-80e6-005056855f9a').waitFor().click().delay(10000)
    * switchPage(appUrl +'Determination/Activity/NeedsAttention')
    * if(!Ele(div.txt,'Needs Attention',"isExists")) karate.fail("Needs Attention title not displayed")
    * match Ele(div.id,'authRequestId_GUID').getText() == refNumber




@ignore @UMAuthActivitySelectDocumentationPeerToPeer
Scenario: UM CR user select the Auth Activity Documentation Peer to Peer

    # Proceed to activity perform Peer to Peer Documentation 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'00000000-0000-0000-0000-000000000000').waitFor().click().delay(10000)
    * switchPage(appUrl +'Determination/Activity/Documentation')
    * Ele(input.id,'CTRChk').click()
    * Ele(select.class,'nchSelect').select("{}"+'Peer to Peer Conducted with Clinician')
    * Ele(textarea.id,'documentNote').waitFor().input('First Peer to Peer Call')
    * Ele(button.id,'btnSubmit').click().delay(1000)
    * Ele(button.partClass,'message-okay-button').waitFor().click()


@ignore @UMAuthActivityDocumentationLetter
Scenario: UM user select the Auth Activity Documentation Letter

    # Proceed to activity perform Documentation Letter 
    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTIVITY').waitFor().click()
    * Ele(a.activityname,'00000000-0000-0000-0000-000000000000').waitFor().click().delay(5000)
    * switchPage(appUrl +'Determination/Activity/Documentation')
    * if(!Ele(input.id,'letter-btn',"isExists")) karate.fail("Letter option is not displayed")
    * Ele(input.id,'letter-btn').click()
    * delay(10000)
    * selectOption(div.id + ' select','letter-subjects',"{}Provider Notification")
    * delay(2000)   
    * Ele(input.id,'expectedLetterDate_Provider').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(input.id,'expectedDeliverytimePicker_Provider').input('11:11')
    * Ele(textarea.id,'documentNote').input('Saving Letter sent note from Documentation Letter option')
    * Ele(button.id,'btnSubmit').click().delay(1000)
    * Ele(button.partClass,'btn btn-sm message-okay-button').waitFor().click()
    
    