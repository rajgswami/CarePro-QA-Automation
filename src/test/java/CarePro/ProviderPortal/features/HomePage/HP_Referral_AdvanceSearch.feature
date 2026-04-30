@PPHomePageAdvanceSearchReferral @ProviderPortal
Feature: Provider Portal Home Page Advance Search Referral

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@PPHomePageAdvanceSearch 
Scenario Outline: Provider Portal Home Page Advance Search as per - <Specialty>
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SqlData>)
    
    # Login to Carepro application with Portal users
    * call read('classpath:CarePro/Common/login.feature') {UserName: <UserName>, password: <Password>}
    
    # Click on Home Icon to open Home Page
    * Ele(a.txt,'Home').waitFor().scroll().click()
    * Ele(label.txt,'Referrals').waitFor().scroll().click()
    * delay(300)

    # Treatment start date Validation (90 days before from Todays date)
    * def TreatmentStartDate = dateTime.subtractDayFromCurrentDate(90)
    * match value("input[name='dtFrom']") == TreatmentStartDate
    * print "Treatment Start Date is 90 days before from Today date: "+ value("input[name='dtFrom']") +  TreatmentStartDate

    # Referral Advance search with Filter option
    * selectOption(select.partName,'Specialties',"{}<Specialty>")
    * delay(5000) 
    * match enabled("#ProviderSearch") == true
    * match enabled("#Networks") == false
    * match Ele(input.id,"ProviderSearch","placeholder").trim() == "Provider Last Name or Full NPI"    
    * Ele(input.id,"ProviderSearch").clear().input(getauthcreationdata.ProviderLastName).delay(1000)
    * Ele(li.partClass,"ui-menu-item").waitFor().click()
    * match enabled("#Networks") == true
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdata.NetworkName)
    
    # Add Patient Information
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdata.PatientMemberID.toString())
    * Ele(input.id,'lastName').waitFor().clear().input(getauthcreationdata.PatientLastName.toString())
    * Ele(input.id,'firstName').waitFor().clear().input(getauthcreationdata.PatientFirstName.toString())
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click()

    # Validating no of records on Advance search page
    * if(Ele(span.txt,'Pending',"isExists")) Ele(span.txt,'Pending').waitFor().click()
    * if(Ele(span.txt,'Approved',"isExists")) Ele(span.txt,'Approved').waitFor().click()
    * if(Ele(span.txt,'View All',"isExists")) Ele(span.txt,'View All').waitFor().click()
    * delay(300)

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |Specialty         |UserName                  |Password                  |SqlData                                     |
    |Radiation Oncology|#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_pp_radonc_approved_ref_creation_data    |
    |Cardiology        |#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_pp_cardiology_approved_ref_creation_data|
    |Oncology          |#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_pp_oncology_approved_ref_creation_data   |
    |Urology           |#(VAR.ProviderUserName1)  |#(VAR.ProviderPassword1)  |PPSQLData.get_pp_urology_approved_ref_creation_data    |
    |Cardiology        |#(VAR.ProviderUserName)   |#(VAR.ProviderPassword)   |PPSQLData.get_pp_cardiology_approved_ref_creation_data|
    # |Cardiology        |#(VAR.ProviderUserName1)  |#(VAR.ProviderPassword1)  |PPSQLData.get_pp_cardiology_approved_ref_creation_data|
    # |Oncology          |#(VAR.ProviderUserName1)  |#(VAR.ProviderPassword1)  |PPSQLData.get_pp_oncology_approved_ref_creation_data   |
    # |Radiation Oncology|#(VAR.ProviderUserName)   |#(VAR.ProviderPassword)   |PPSQLData.get_pp_radonc_approved_ref_creation_data    |
    # |Oncology          |#(VAR.ProviderUserName)   |#(VAR.ProviderPassword)   |PPSQLData.get_pp_oncology_approved_ref_creation_data   |
