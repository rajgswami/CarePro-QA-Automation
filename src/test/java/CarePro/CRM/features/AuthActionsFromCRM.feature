@parallel=false @CRM
Feature: Auth actions via CRM UI



@ignore @DeleteAuth
Scenario: Delete created auth via CRM UI post search delete option at auth

    # Navigate to CRM app and login with crm user creds
    * driver "http://"+VAR.CRMUser+":"+ VAR.CRMPwd +"@"+ appcrmurl
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/CRM/CRMSQLQueries.json'
    * waitUntil("document.readyState == 'complete'")
    * maximize()

    # Close Explore Dynamics 365 popUp as the browser  is fresh
    * Ele(iframe.name,'InlineDialog_Iframe').waitFor().switchFrame()
    * waitFor("input[type = 'checkbox'][id='dontShowAgainFirst']").click()
    * Ele(a.id, 'buttonClose').waitFor().click()

    # Search pre created Auth request in CRM
    * Ele(a.title,'Start search').waitFor().click().delay(2000)
    * Ele(a.id,'findCriteriaButton').waitFor().click()
    * Ele(iframe.title,'Content Area').waitFor().switchFrame()
    * Ele(input.partName,'searchTextBox').waitFor().input(refNum)
    * Ele(button.id,"SearchButton").waitFor().click()
    * waitUntil("div[id='loadingdiv']","_.getAttribute('style').includes('none')")

    # Check the auth request status from db
    * replace get_authReq_status.REFNUM = refNum
    * def authDetails = db.readRow(get_authReq_status)
    * print "Auth "+ refNum +" status verified"

    # Wait for patient notification in case gets created and then delete
    * def waitForPatientNotification = 
    """
        function(){
            if(!Ele(div.partId,'patientnotification','isExists')){
                Ele(button.id,"SearchButton").waitFor().click();
                return null;
            }
            else{
                return true;
            } 
        }
    """
    
    # if auth status is approved then wait for patient notification otherwise delete directly
    * if(authDetails.AuthStatus == 725060004) retry(100,3000).waitUntil(waitForPatientNotification)
    
    # Click on Auth request and Delete
    * Ele(span.txt,refNum).waitFor().click().delay(6000)
    * switchFrame(null)
    * Ele(span.partTxt,'Delete').waitFor().click().delay(8000)
    * Ele(iframe.name,'InlineDialog_Iframe').waitFor().switchFrame().delay(3000)
    * Ele(button.title,'Delete').waitFor().click().delay(9000)
    * print "Auth Sucessfully Deleted "+ refNum

    
