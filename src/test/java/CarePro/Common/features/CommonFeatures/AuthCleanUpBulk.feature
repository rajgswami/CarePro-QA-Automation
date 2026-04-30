Feature: CarePro: Clean up Auths of Automaton used Providers
       
Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
 
@PPAutomationAuthBulkCleanUpVIAUI
Scenario Outline: Provider portal automation provider network auth clean up - <SqlData>

    # Supply Data to the scenario
    * def getauthcreationdata = db.readRow(<SqlData>)
   
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
    * delay(3000)
    * Ele(input.id,"ProviderSearch").clear().input(getauthcreationdata.ProviderLastName).delay(3000)
    * Ele(li.partClass,"ui-menu-item").waitFor().click()
    * selectOption(select.partName,'Networks',"{}"+getauthcreationdata.NetworkName)
    * delay(3000)
    * Ele(input.id,'dtFrom').clear().input(dateTime.subtractDayCurrentDate(60) + Key.ENTER).delay(1000)
    * Ele(button.id,'btnSearch').click().delay(5000)
    * def totalrequests = parseInt(Ele(div.id,'allRequestCount','getText'))
     
    # search the latest auth and send it to void clean via api  
        * def searchandcleanauth = 
        """
        function()
        { 
                selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
                delay(3000)
                Ele(input.id,"ProviderSearch").clear().input(getauthcreationdata.ProviderLastName).delay(1000)
                Ele(li.partClass,"ui-menu-item").waitFor().click()
                selectOption(select.partName,'Networks',"{}"+getauthcreationdata.NetworkName)
                delay(3000)
                Ele(input.id,'dtFrom').clear().input(dateTime.subtractDayCurrentDate(60) + Key.ENTER).delay(1000)
                Ele(button.id,'btnSearch').click()
                Ele(a.partTxt,'AR').waitFor().click().delay(2000)
                waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
                waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
                Ele(a.partTxt,'AR').waitFor().click().delay(2000)
                waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
                waitForResultCount(loader,0)
                var AuthNumber = Ele(td.class,'displayAuthClick','getText')
                karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : AuthNumber})
        }
        """
    
    * def repeatloop = karate.repeat(totalrequests, searchandcleanauth)
    * driver.close()
    


    # Input for parameterized execution
    Examples:
    |SqlData|
    # |PPSQLData.get_radonc_approved_auth_creation_data       |
    # |PPSQLData.get_radonc_pendingreview_auth_creation_data       |
    # |PPSQLData.get_pp_cardiology_pendingreview_auth_creation_data|
    # |PPSQLData.get_pp_cardiology_approved_auth_creation_data|
    # |PPSQLData.get_pp_imaging_approved_auth_creation_data   |
    # |PPSQLData.get_pp_imaging_pendingreview_auth_creation_data   |
    # |PPSQLData.get_pp_oncology_approved_auth_creation_data  |
    # |PPSQLData.get_pp_oncology_pendingreview_auth_creation_data  |
    # |PPSQLData.get_surgoncapproved_auth_creation_data       |
    # |PPSQLData.get_surgoncpendreview_auth_creation_data       |


