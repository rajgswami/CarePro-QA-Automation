@parallel=false
Feature: Provider Portal Auth Status Tracker steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'


@searchtheauthjustaftercreation @ignore
Scenario: PP Auth Status Tracker Steps

    # Locate the Auth request created and store the auth number
    * Ele(a.txt,'Auth Status Tracker').waitFor().click().delay(3000)
    * selectOption(select.partName,'Specialties',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'ProviderSearch').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click()
    * Ele(button.id,'btnSearch').click()
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('asc')")
    * Ele(a.partTxt,'AR').waitFor().click().delay(2000)
    * waitUntil("th[data-title='AR<br/>Number']","_.getAttribute('data-dir').includes('desc')")
    * waitForResultCount(loader,0)
    * def refNumber = Ele(td.class,'displayAuthClick','getText')
    * print "PP " + getauthcreationdata.SpecialtyName + " Pending Auth Generated: "+ refNumber
