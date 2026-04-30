# beginning 
@RulesManager @Regression @parallel=false
Feature: Rules Manager: Verify scenarios on the application 

Background: Common Initial set up before executing each scenario

    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read 'classpath:CarePro/UMPortal/sqlQueries.json'
    * call read 'classpath:CarePro/globalVariables.json'
    * call read('classpath:CarePro/Common/utility.feature')
    # * driver appUrl
    # * url crmApiUrl
    # replace with Json input later
    # * driver 'http://qawebhost3.headquarters.newcenturyhealth.com:8089/MaintainRule/MaintainRule?userId={5263C46C-1200-EC11-A2F4-005056859A6D}'
    * def getProtocol = 
    """
        function(isSSL){
            return isSSL.sslKey ? 'https://':'http://'
        }

    """
    * def host = 'qawebhost1' 
    # this is the user id in system user table for CRM sgounder (can be replaced with an Automation CRM user)
    * def userId = '5263C46C-1200-EC11-A2F4-005056859A6D' 
    * def urlPath = '.headquarters.newcenturyhealth.com:8089/MaintainRule/MaintainRule?userId={'
    # replace sslKey variable later with reading some json
    * def result = call getProtocol {sslKey: false}
    * def rulesManagerUrl = result + host + urlPath + userId + '}'
    * driver rulesManagerUrl
    # TODO: need a reliable wait
    * waitFor('#Name').click()
    * maximize()
    * def Ele = new locators(driver).getEle
    * def data = call read 'classpath:CarePro/CRM/testData/ruleManagerEnabledFields.json'

@RulesManager @Regression @parallel=false 
Scenario: RulesManager: Validate fields are enabled or disabled by specialty

    # Validate Rules Manager opens in Edit mode and Oncology specialty
    * def selectedMode = "//select[@id='Status']/option[@selected]" 
    * waitFor(selectedMode)
    * match text(selectedMode).trim() == "Edit"
    * match text("//select[@id='Specialty']/option[@selected]").trim() == "Oncology"
    # All filter paths by Id
    * def fields = data["mainPage"]
    * def checkEnabled = 
    """
        function(spec){
            const arr = new Array(fields["paths"].length)
            //print(fields["paths"].length)
            print("Testing "+ spec.specialty)
            for(let i = 0; i < fields["paths"].length; i ++){
                //print("Element: " + fields["paths"][i])
                //print("Field Enabled: " + fields[spec.specialty][i])
                arr[i] = enabled(fields["paths"][i]) == fields[spec.specialty][i] 
            }
            return arr
        }
    """
    * def res = call checkEnabled {specialty: "Oncology"}
    #* print fields["paths"]
    #* print res
    * match res !contains false

    # Verify expected fields are enabled/disabled when specialty is Cardiology
    * delay(3000)
    * retry(3,2000).select("select[id='Specialty']","{}"+"Cardiology") 
    #not working for some reason: * Ele(select.id,'Specialty').select("{}"+'Cardiology')
    * def res2 = call checkEnabled {specialty: "Cardiology"}
    #* print fields["paths"]
    #* print res2
    * match res2 !contains false

    # Verify expected fields are enabled/disabled when specialty is Imaging
    * select("select[id='Specialty']","{}"+"Imaging") 
    * def res3 = call checkEnabled {specialty: "Imaging"}
    # * print fields["paths"]
    # * print res3
    * match res3 !contains false

    # Verify expected fields are enabled/disabled when specialty is Radiation Oncology
    * select("select[id='Specialty']","{}"+"Radiation Oncology") 
    * def res4 = call checkEnabled {specialty: "Radiation Oncology"}
    # * print fields["paths"]
    # * print res4
    * match res4 !contains false

    # Verify expected fields are enabled/disabled when specialty is Surgical Oncology
    * select("select[id='Specialty']","{}"+"Surgical Oncology") 
    * def res5 = call checkEnabled {specialty: "Surgical Oncology"}
    # * print fields["paths"]
    # * print res5
    * match res5 !contains false

    # Verify expected fields are enabled/disabled when specialty is Surgical Oncology
    * select("select[id='Specialty']","{}"+"Urology") 
    * def res6 = call checkEnabled {specialty: "Urology"}
    # * print fields["paths"]
    # * print res6
    * match res6 !contains false
    
@RulesManager @TestEditDeleteRule @parallel=false @ignore
Scenario: RulesManager: Validate Test, Edit, Delete options
    # Verify all rules have Test, Edit, and Delete
    * retry(3,5000).waitFor('#Name').input("Hello")
    * def ruleOptionElements = locateAll("//table[@role='grid']/tbody/tr[1]/td[last()]/a")
    * def ruleOptions = ruleOptionElements.map(x => x.text)
    * match ruleOptions == ['Test', 'Edit', 'Delete']

    # options here depend on being able to create new rule below (with new rule, check Test, Edit and then Delete each time since rules are ordered by desc created on)
    

    * print ("Hello world")

@RulesManager @parallel=false @CreateNewRule @ignore
Scenario: RulesManager: Validate fields are enabled or disabled by specialty
    # Create New Rule button
    * click("//button[@id='btnCreateNewRule']")
    #* Ele(button.id, 'btnCreateNewRule').click()
    # selecting Payer (may not be needed since default is all payers/all networks) 

    # * Ele(button.txt, 'Add/Edit Payer').click()
    # * Ele(div.txt, 'Select All').click()
    # * Ele(button.txt, 'Save').waitFor().click()
    #
    # try input instead without Ele
    * input("//input[@title='Name is required']", "{}"+"Regression-Test-Name")
    # * Ele(input.title, 'Name is required').input("Test Rules Automation")
    * print "hi"
    
    # Login to CRM (what are creds for that? Do I need that for this?)
    # Navigate to Rules Manager
    # General Information
    # * Ele(a.txt,'New Request').waitFor().click()
    # * Ele(span.txt,'Loading...','waitUntilDisappear')
    # * Ele(select.partName,'SpecialtyId').select("{}"+getOncoData.Specialty).delay(3000)
    # * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)

