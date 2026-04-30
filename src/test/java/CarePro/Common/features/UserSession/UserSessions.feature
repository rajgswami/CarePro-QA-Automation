Feature: User session related sceanrios  

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

    
@PPtraceppusersessioncalls @ignore
Scenario Outline: Capture network calls via devtools - <userType>


    * configure driver = { type: 'chrome', devtools: true, network: true }
    * delay(5000)

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<userName>), password: #(<password>)}

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(PPSQLData.get_pp_oncology_approved_auth_creation_data)

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
    
    # Perform any actions like clicking, navigating, etc.
    * delay(5000)
    * def networkEvents = driver.networkEvents
    * delay(5000)
    * print networkEvents

    * def filtered = karate.filter(networkEvents, function(x){ return x.url.includes('api') })
    * print filtered
    * delay(1500000)

    Examples:
    |userName                 |password                   |userType                   |
    |VAR.OfficeManagerUserName|VAR.OfficeManagerPassword  |"Office Manager user"      |  
    |VAR.ProviderUserName     |VAR.ProviderPassword       |"Provider user"            |
    |VAR.PCPProviderUserName  |VAR.PCPProviderPassword    |"PCP Provider user"        |
