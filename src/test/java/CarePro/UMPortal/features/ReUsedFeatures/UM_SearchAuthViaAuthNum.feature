@parallel=false @UMSearchAuth
Feature: Search Auth After Creation in UM Portal

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
   
@ignore @UMSearchAuthViaAuthNumber
Scenario: Search UM Auth Via AuthNUmber Sort it and open


    # Search for auth request id created by IC user 
    * Ele(a.txt,'Search').waitFor().click().delay(3000)
    * Ele(input.id,'nchNumber').input(AuthNumber).delay(3000)
    * Ele(button.txt,'SEARCH').click().delay(7000)

    # select the patient auth section
    * Ele(button.id,'btnPatientAuth').waitFor().click()
    * waitForResultCount(loader,0)

    # Sort the EVOLENT NUMBER on descending
    * Ele(a.partTxt,'EVOLENT NUMBER').waitFor().click().delay(2000)
    * waitUntil("th[data-title='EVOLENT NUMBER']","_.hasAttribute('data-dir')")
    * waitUntil("th[data-title='EVOLENT NUMBER']","_.getAttribute('data-dir').includes('asc')")

    # Catch the precise auth since EVOLENT NUMBER column sorting is string based
    * def catchauth = 
    """
        function(){
            if(exists("{td}"+AuthNumber)){
                doubleClick("{td}"+AuthNumber)
            }
            else{
                 Ele(a.partTxt,'EVOLENT NUMBER').waitFor().click().delay(2000)
                 waitUntil("th[data-title='EVOLENT NUMBER']","_.getAttribute('data-dir').includes('desc')")
                 waitForResultCount(loader,0)
                 doubleClick("{td}"+AuthNumber)
            }
        }
    """
    *   call catchauth
    * delay(10000)
    