@PPHomePageAdvanceSearch @ProviderPortal
Feature: Provider Portal Home Page Advance Search

Background: Initial set up before executiong each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPHomePageAdvanceSearch
Scenario Outline: Provider Portal Home Page Advance Search as per - <Specialties>
 
    # Supply Data to the created scenario
    * def getauthcreationdatacardio = db.readRow(PPSQLData.get_pp_cardiology_approved_auth_creation_data)
    
    # Login to Carepro application with Portal users
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}
    
    # Click on Home Icon to open Home Page
    * Ele(a.txt,'Home').waitFor().scroll().click()
    * delay(300)

    # Treatment start date Validation (90 days before from Todays date)
    * def TreatmentStartDate = dateTime.subtractDayFromCurrentDate(90)
    * match value("input[name='dtFrom']") == TreatmentStartDate
    * print "Treatment Start Date is 90 days before from Today date: "+ value("input[name='dtFrom']") +  TreatmentStartDate

    # Authorization Advance search with Filter option for Cardiology
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdatacardio.SpecialtyName) 
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdatacardio.ProviderLastName)    
    * Ele(li.partTxt,getauthcreationdatacardio.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdatacardio.NetworkName)
    
    # Add Patient Information
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdatacardio.PatientMemberID.toString())
    * Ele(input.id,'lastName').waitFor().clear().input(getauthcreationdatacardio.PatientLastName.toString())
    * Ele(input.id,'firstName').waitFor().clear().input(getauthcreationdatacardio.PatientFirstName.toString())
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click()

    # Validating no of records on Advance search page
    * if(Ele(span.txt,'Needs Attention',"isExists")) Ele(span.txt,'Needs Attention').waitFor().click()
    * if(Ele(span.txt,'Expiring Auths',"isExists")) Ele(span.txt,'Expiring Auths').waitFor().click()
    * if(Ele(span.txt,'Saved Drafts',"isExists")) Ele(span.txt,'Saved Drafts').waitFor().click()
    * if(Ele(span.txt,'Withdrawn',"isExists")) Ele(span.txt,'Withdrawn').waitFor().click()
    * Ele(span.txt,'In Process').waitFor().click()
    * Ele(span.txt,'Forwarded').waitFor().click()
    * Ele(span.txt,'Other').waitFor().click()
    * Ele(span.txt,'Denied').waitFor().click()
    * Ele(span.txt,'Approved/Verified').waitFor().click()
    * Ele(span.txt,'View All').waitFor().click()
    * delay(300)

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # Validating no of Cardiology records on Home Advance Search page
    * def totalRecords = Ele(span.class,'k-pager-info k-label').getText()
    * print "PP Home Page Advance Search Validation Completed for Cardiology: "+ UserType+ totalRecords

    # Validating Advance search with Oncology as Speciality
    # Supply Data to the created scenario
    * def getauthcreationdataonco = db.readRow(PPSQLData.get_pp_oncology_approved_auth_creation_data)
   
    # Authorization Advance search with Filter option for Oncology
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdataonco.SpecialtyName) 
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdataonco.ProviderLastName)    
    * Ele(li.partTxt,getauthcreationdataonco.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdataonco.NetworkName)
    
    # Add Patient Information
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdataonco.PatientMemberID.toString())
    * Ele(input.id,'lastName').waitFor().clear().input(getauthcreationdataonco.PatientLastName.toString())
    * Ele(input.id,'firstName').waitFor().clear().input(getauthcreationdataonco.PatientFirstName.toString())
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click()

    # Validating no of records on Advance search page
    * if(Ele(span.txt,'Needs Attention',"isExists")) Ele(span.txt,'Needs Attention').waitFor().click()
    * if(Ele(span.txt,'Expiring Auths',"isExists")) Ele(span.txt,'Expiring Auths').waitFor().click()
    * if(Ele(span.txt,'Saved Drafts',"isExists")) Ele(span.txt,'Saved Drafts').waitFor().click()
    * if(Ele(span.txt,'Withdrawn',"isExists")) Ele(span.txt,'Withdrawn').waitFor().click()
    * Ele(span.txt,'In Process').waitFor().click()
    * Ele(span.txt,'Forwarded').waitFor().click()
    * Ele(span.txt,'Other').waitFor().click()
    * Ele(span.txt,'Denied').waitFor().click()
    * Ele(span.txt,'Approved/Verified').waitFor().click()
    * Ele(span.txt,'View All').waitFor().click()
    * delay(300)

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # Validating no of records on Home Advance Search page
    * def totalRecords = Ele(span.class,'k-pager-info k-label').getText()
    * print "PP Home Page Advance Search Validation Completed for Oncology: "+ UserType+ totalRecords
   
    # Validating Advance search with Radiation Oncology as Speciality
    # Supply Data to the created scenario
    * def getauthcreationdataradonco = db.readRow(PPSQLData.get_radonc_approved_auth_creation_data)
   
    # Authorization Advance search with Filter option for Radiation Oncology
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdataradonco.SpecialtyName) 
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdataradonco.ProviderLastName)    
    * Ele(li.partTxt,getauthcreationdataradonco.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdataradonco.NetworkName)
    
    # Add Patient Information
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdataradonco.PatientMemberID.toString())
    * Ele(input.id,'lastName').waitFor().clear().input(getauthcreationdataradonco.PatientLastName.toString())
    * Ele(input.id,'firstName').waitFor().clear().input(getauthcreationdataradonco.PatientFirstName.toString())    
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click()

    # Validating no of records on Advance search page
    * if(Ele(span.txt,'Needs Attention',"isExists")) Ele(span.txt,'Needs Attention').waitFor().click()
    * if(Ele(span.txt,'Expiring Auths',"isExists")) Ele(span.txt,'Expiring Auths').waitFor().click()
    * if(Ele(span.txt,'Saved Drafts',"isExists")) Ele(span.txt,'Saved Drafts').waitFor().click()
    * if(Ele(span.txt,'Withdrawn',"isExists")) Ele(span.txt,'Withdrawn').waitFor().click()
    * Ele(span.txt,'In Process').waitFor().click()
    * Ele(span.txt,'Forwarded').waitFor().click()
    * Ele(span.txt,'Other').waitFor().click()
    * Ele(span.txt,'Denied').waitFor().click()
    * Ele(span.txt,'Approved/Verified').waitFor().click()
    * Ele(span.txt,'View All').waitFor().click()
    * delay(300)

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # Validating no of records on Home Advance Search page
    * def totalRecords = Ele(span.class,'k-pager-info k-label').getText()
    * print "PP Home Page Advance Search Validation Completed for RadOncology: "+ UserType+ totalRecords
  
    # Validating Advance search with Radiation Surgical Oncology as Speciality
    # Supply Data to the created scenario
    * def getauthcreationdatasurgonco = db.readRow(PPSQLData.get_surgoncapproved_auth_creation_data)
   
    # Authorization Advance search with Filter option for Surgical Oncology
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdatasurgonco.SpecialtyName) 
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdatasurgonco.ProviderLastName)    
    * Ele(li.partTxt,getauthcreationdatasurgonco.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdatasurgonco.NetworkName)
    
    # Add Patient Information
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdatasurgonco.PatientMemberID.toString())
    * Ele(input.id,'lastName').waitFor().clear().input(getauthcreationdatasurgonco.PatientLastName.toString())
    * Ele(input.id,'firstName').waitFor().clear().input(getauthcreationdatasurgonco.PatientFirstName.toString())    
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click()

    # Validating no of records on Advance search page
    * if(Ele(span.txt,'Needs Attention',"isExists")) Ele(span.txt,'Needs Attention').waitFor().click()
    * if(Ele(span.txt,'Expiring Auths',"isExists")) Ele(span.txt,'Expiring Auths').waitFor().click()
    * if(Ele(span.txt,'Saved Drafts',"isExists")) Ele(span.txt,'Saved Drafts').waitFor().click()
    * if(Ele(span.txt,'Withdrawn',"isExists")) Ele(span.txt,'Withdrawn').waitFor().click()
    * Ele(span.txt,'In Process').waitFor().click()
    * Ele(span.txt,'Forwarded').waitFor().click()
    * Ele(span.txt,'Other').waitFor().click()
    * Ele(span.txt,'Denied').waitFor().click()
    * Ele(span.txt,'Approved/Verified').waitFor().click()
    * Ele(span.txt,'View All').waitFor().click()
    * delay(300)

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # Validating no of records on Home Advance Search page
    * def totalRecords = Ele(span.class,'k-pager-info k-label').getText()
    * print "PP Home Page Advance Search Validation Completed for Surgical Oncology: "+ UserType+ totalRecords

    # Validating Advance search with Radiation Imaging as Speciality
    # Supply Data to the created scenario
    * def getauthcreationdataimaging = db.readRow(PPSQLData.get_pp_imaging_approved_auth_creation_data)   

    # Authorization Advance search with Filter option for Imaging
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdataimaging.SpecialtyName) 
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdataimaging.ProviderLastName)    
    * Ele(li.partTxt,getauthcreationdataimaging.ProviderSearchResult).waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdataimaging.NetworkName)
    
    # Add Patient Information
    * Ele(input.id,'memberId').waitFor().clear().input(getauthcreationdataimaging.PatientMemberID.toString())
    * Ele(input.id,'lastName').waitFor().clear().input(getauthcreationdataimaging.PatientLastName.toString())
    * Ele(input.id,'firstName').waitFor().clear().input(getauthcreationdataimaging.PatientFirstName.toString())    
    * delay(300)
    * Ele(button.txt,'SEARCH').waitFor().click()

    # Validating no of records on Advance search page
    * if(Ele(span.txt,'Needs Attention',"isExists")) Ele(span.txt,'Needs Attention').waitFor().click()
    * if(Ele(span.txt,'Expiring Auths',"isExists")) Ele(span.txt,'Expiring Auths').waitFor().click()
    * if(Ele(span.txt,'Saved Drafts',"isExists")) Ele(span.txt,'Saved Drafts').waitFor().click()
    * if(Ele(span.txt,'Withdrawn',"isExists")) Ele(span.txt,'Withdrawn').waitFor().click()
    * Ele(span.txt,'In Process').waitFor().click()
    * Ele(span.txt,'Forwarded').waitFor().click()
    * Ele(span.txt,'Other').waitFor().click()
    * Ele(span.txt,'Denied').waitFor().click()
    * Ele(span.txt,'Approved/Verified').waitFor().click()
    * Ele(span.txt,'View All').waitFor().click()
    * delay(300)

    # Click on First page, Last page, Previous Page, Next page buttons     
    * Ele(span.txt,'seek-e').waitFor().click() 
    * Ele(span.txt,'seek-w').waitFor().click() 
    * Ele(span.txt,'arrow-e').waitFor().click()
    * Ele(span.txt,'arrow-w').waitFor().click()

    # Validating no of records on Home Advance Search page
    * def totalRecords = Ele(span.class,'k-pager-info k-label').getText()
    * print "PP Home Page Advance Search Validation Completed for Imaging: "+ UserType+ totalRecords

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                    |PassWord                     |UserType              |
    |VAR.OfficeManagerUserName   |VAR.OfficeManagerPassword    |"Office Manager User" |
    # |VAR.ProviderUserName        |VAR.ProviderPassword       |"Provider User"       |
    # |VAR.PCPProviderUserName     |VAR.PCPProviderPassword    |"PCP Provider User"   |