@parallel=false
Feature: UM Portal Auth validate & submit steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'

@ignore @UMAuthValidateStandardRetrocrossinglimit
Scenario: UM validate standard retro conversion logic


    # Validate Retro Standard functionality 
    * replace get_commmon_retrodayslimit_network.SPECIALTY = Specialty
    * replace get_commmon_retrodayslimit_network.PAYER = PayerName
    * replace get_commmon_retrodayslimit_network.NETWORK = NetworkName
    * def getretrolimitdata = db.readRow(get_commmon_retrodayslimit_network)

    # validate retro pop error with submitted by and TSD gap more than retro days 
    * Ele(select.partName,'RequestPriorityId').select("{}Standard").delay(3000) 
    * Ele(input.partName,'SubmittedOn').clear().input(getretrolimitdata.ServerYesterdayDate + Key.ENTER).delay(3000)
    * Ele(input.partClass,'serviceItemDatePicker').clear().input(getretrolimitdata.RetroLimitDate2DaysPrior + Key.ENTER).delay(5000)
    * Ele(button.txt,'Next').click().delay(15000)   
  
    * def catcherrorpopup = 
    """
        function()
        {
        if(getretrolimitdata.RetroLimitDays >= 0 )
            {
                if(!Ele(span.txt,'Error encountered',"isExists")) karate.fail("Retro Limit voilation Error PopUp not displayed")
                if(!Ele(div.id,'validationMessageDiv',"isExists")) karate.fail("Retro Limit voilation Error PopUp message content not displayed")    
                Ele(button.class,'ui-dialog-titlebar-close').click().delay(2000)   
      
            }
            else  
            {
                Ele(button.id,'btnBack').click().delay(3000)
            }
        }
    """
    *   call catcherrorpopup
   


@ignore @UMAuthValidateStandardRetrowithinlimit
Scenario: UM validate standard retro conversion logic


    # Validate Retro Standard functionality 
    * replace get_commmon_retrodayslimit_network.SPECIALTY = Specialty
    * replace get_commmon_retrodayslimit_network.PAYER = PayerName
    * replace get_commmon_retrodayslimit_network.NETWORK = NetworkName
    * def getretrolimitdata = db.readRow(get_commmon_retrodayslimit_network)

    # when submitted by date is yesterday and retro limit date previous day
    * Ele(select.partName,'RequestPriorityId').select("{}Standard").delay(3000) 
    * Ele(input.partName,'SubmittedOn').clear().input(getretrolimitdata.ServerYesterdayDate + Key.ENTER).delay(3000) 
    * Ele(input.partClass,'serviceItemDatePicker').clear().input(getretrolimitdata.RetroLimitDatePreviousDay + Key.ENTER).delay(5000)
    * Ele(button.txt,'Next').click().delay(15000)
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
    * if(!Ele(button.id,'btnSubmit',"isExists")) karate.fail("Retro duration passed and moved to submit step")
    * Ele(button.id,'btnBack').click().delay(9000)

    # when submitted by is current date and tsd is retro limit last day 
    * Ele(input.partName,'SubmittedOn').clear().input(getretrolimitdata.ServerCurrentDate + Key.ENTER).delay(5000)
    * Ele(input.partClass,'serviceItemDatePicker').clear().input(getretrolimitdata.RetroLimitDate + Key.ENTER).delay(5000)
    * Ele(button.txt,'Next').click().delay(15000)
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")
    * if(!Ele(button.id,'btnSubmit',"isExists")) karate.fail("Retro duration passed and moved to submit step")
    * Ele(button.id,'btnBack').click().delay(9000)


@ignore @UMAuthProceedtoValidateRequestStep
Scenario: UM validate auth and capture auth number from ui and valdaite UI status 

    # Click on Next button
    * Ele(button.txt,'Next').click()

    # wait for review submit page 
    * retry(100,3000).waitUntil("{button}Submit","!_.getAttribute('style').includes('none')")


@ignore @UMAuthValidateRequestPageAssertion
Scenario: UM validate auth and capture auth number from ui and valdaite UI status 

    # validate submitted by phone fax details 
    * if(!Ele(span.txt,'0000000000' ,"isExists")) karate.fail("SubmittedByPhone not displayed on review and submit page")
    * if(!Ele(span.txt,'0101010101' ,"isExists")) karate.fail("SubmittedByFax not displayed on review and submit page")
   

@ignore @UMAuthSubmitPendingReview
Scenario: UM submit auth and capture auth number from ui and valdaite UI status 


    # Click on Submit button  
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM " + Specialty + " Pend Review Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

    
@ignore @UMAuthSubmitApproved
Scenario: UM submit auth and capture auth number from ui and valdaite UI status 


    # Click on Submit button
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * def refNumber = Ele(a.class,'authRequestLink','getText')
    * print "UM " + Specialty + " Approved Auth Generated: "+ refNumber

    # Verify auth request pending review and get Reference number
    * match text(tag.strong).trim() == "APPROVED"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")

@ignore @UMAuthSplitAuthPendingReview
Scenario: UM submit auth and capture auth number from ui and valdaite UI status for split

    # Click on Submit button  
    * Ele(button.txt,'Submit').waitFor().click()

    # Save reference number into variable
    * retry(100,3000).waitFor(tag.strong)
    * Ele(a.class,'authRequestLink').waitFor().delay(3000)
    * match text(tag.strong).trim() == "PENDING REVIEW"
    * if(!Ele(a.class,'authRequestLink',"isExists")) karate.fail("Auth request is not generated successfully")
    * def authRequestLink = Ele(a.class,'authRequestLink','locateAll')
    * def refNumber = authRequestLink[0].getText()
    * def refNumber2 = authRequestLink[1].scroll().getText()
    * print "UM Pend Review Split Auth Generated: "+ refNumber + " and " + refNumber2

