@ProviderPortal @PPAuthStatusTracker
Feature: Auth Status Tracker Page Validation

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@PPAuthStatusTrackerAdvancedSearch
Scenario Outline: Auth Status Tracker Advanced Search as per user type and specialty - <Specialty>
   
    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SqlData>)
   
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: <UserName>, password: <Password>}
   
    # Verify Advance Search fields
    * match Ele(span.class,'site-name','getText').trim() == "Provider Portal"
    * match Ele(li.partClass,'authstatustracker','getText').trim() == "Auth Status Tracker"
    * match text("//h2").trim() == "Advanced Search"
    * match Ele(label.partTxt,'Filter By','getText').trim() == "Filter By:"
    * match Ele(label.partTxt,'Submission Dates','getText').trim() == "Submission Dates:"
   
    # Check the fileds enabled disabled property on first load
    * match enabled("#ProviderSearch") == false
    * match enabled("#Specialties") == true
    * match enabled("#btnSearch") == true
    * match enabled("#Networks") == false
    * match enabled("#dtFrom") == true
    * match enabled("#dtTo") == true
    * if(!Ele(div.txt,'All Requests',"isExists")) karate.fail("All Requests Tile Not found")
    * if(!Ele(div.txt,'Initial Review',"isExists")) karate.fail("Initial Review Tile Not found")
    * if(!Ele(div.txt,'Clinical Review',"isExists")) karate.fail("Clinical Review Tile Not found")
    * if(!Ele(div.txt,'Pending Documents',"isExists")) karate.fail("Pending Documents Tile Not found")
    * if(!Ele(div.txt,'Pending Peer-To-Peer',"isExists")) karate.fail("Pending Peer-To-Peer Tile Not found")
    * if(!Ele(div.txt,'Finalized Status',"isExists")) karate.fail("Finalized Status Tile Not found")
 
    # Select advance search fields after selecting specialty
    * selectOption(select.partName,'Specialties',"{}<Specialty>")
    * delay(5000)
    * match enabled("#ProviderSearch") == true
    * match enabled("#Networks") == false
    * match Ele(input.id,"ProviderSearch","placeholder").trim() == "Provider Last Name or Full NPI"
   
    # Search provider by invalid name
    * Ele(input.id,"ProviderSearch").input("invalid").delay(1000)
    * match Ele(li.partClass,"ui-menu-item","getText").trim() == "No Result Found"
    * match enabled("#Networks") == false
    * delay(3000)
   
    # Search provider by valid name
    * Ele(input.id,"ProviderSearch").clear().input(getauthcreationdata.ProviderLastName).delay(1000)
    * match Ele(li.partClass,"ui-menu-item","getText").trim() contains getauthcreationdata.ProviderSearchResult
    * Ele(li.partClass,"ui-menu-item").waitFor().click()
    * match enabled("#Networks") == true
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdata.NetworkName)
    
    # Search provider by NPI
    * Ele(input.id,"ProviderSearch").clear().input(getauthcreationdata.ProviderNPI).delay(1000)
    * match Ele(li.partClass,"ui-menu-item","getText").trim() == getauthcreationdata.ProviderSearchResult
    * Ele(li.partClass,"ui-menu-item").waitFor().click()
    * match enabled("#Networks") == true
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdata.NetworkName)
    
    # Logout and check it redirects to login page
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * Ele(li.txt,'Log Off').waitFor().click().delay(5000)
    * if(!Ele(label.txt,'User name',"isExists")) karate.fail("User is not loggedout")
    * print "PP Auth Status Tracker Page Validation Completed"

    # Input for parameterized execution
    Examples:
    |Specialty         |UserName                    |Password                    |SqlData|
    |Radiation Oncology|#(VAR.OfficeManagerUserName)|#(VAR.OfficeManagerPassword)|PPSQLData.get_radonc_approved_auth_creation_data|
    |Cardiology        |#(VAR.OfficeManagerUserName)|#(VAR.OfficeManagerPassword)|PPSQLData.get_pp_cardiology_pendingreview_auth_creation_data|
    |Imaging           |#(VAR.OfficeManagerUserName)|#(VAR.OfficeManagerPassword)|PPSQLData.get_pp_imaging_approved_auth_creation_data|
    |Oncology          |#(VAR.OfficeManagerUserName)|#(VAR.OfficeManagerPassword)|PPSQLData.get_pp_oncology_approved_auth_creation_data|
    |Surgical Oncology |#(VAR.OfficeManagerUserName)|#(VAR.OfficeManagerPassword)|PPSQLData.get_surgoncapproved_auth_creation_data|
    # |Radiation Oncology|#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_radonc_approved_auth_creation_data|
    # |Cardiology        |#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_pp_cardiology_approved_auth_creation_data|
    # |Imaging           |#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_pp_imaging_approved_auth_creation_data|
    # |Oncology          |#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_pp_oncology_approved_auth_creation_data|
    # |Surgical Oncology |#(VAR.PCPProviderUserName)|#(VAR.PCPProviderPassword)|PPSQLData.get_surgoncapproved_auth_creation_data|
    # |Radiation Oncology|#(VAR.ProviderUserName)|#(VAR.ProviderPassword)|PPSQLData.get_radonc_approved_auth_creation_data|
    # |Cardiology        |#(VAR.ProviderUserName)|#(VAR.ProviderPassword)|PPSQLData.get_pp_cardiology_approved_auth_creation_data|
    # |Imaging           |#(VAR.ProviderUserName)|#(VAR.ProviderPassword)|PPSQLData.get_pp_imaging_approved_auth_creation_data|
    # |Oncology          |#(VAR.ProviderUserName)|#(VAR.ProviderPassword)|PPSQLData.get_pp_oncology_approved_auth_creation_data|
    # |Surgical Oncology |#(VAR.ProviderUserName)|#(VAR.ProviderPassword)|PPSQLData.get_surgoncapproved_auth_creation_data|

    

    