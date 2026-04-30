@develop

Feature: UM  Global user restriction  to limited payers logic -IC - NewRequestPage

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')



@develop @globaluserrestrictionlimitedpayers_NewRequest
Scenario: User restriction: to search member for US Access Restricted flag set as Yes - Humana Risk Limited Payers

  * def getglobalRestrictionAuthdata = db.readRow(UMSQLData.get_um_LP_GlobalRestrictionData)
  * Ele(input.value,'Log On').waitFor().click()

  * retry(20,5000).waitFor("input[id = 'UserName']").input(VAR.intakeUMUser1 )
  * waitFor("input[id = 'Password']").input(VAR.intakeUMPassword1)
  * click("input[value='Log On']").delay(5000)

    * def reLoginOnError = 
    """     
        function(){
            if(exists("div[class = 'validation-summary-errors']")){
                input("input[id = 'Password']",VAR.intakeUMPassword1)
                click("input[value='Log On']").delay(5000)
            }
        }
    """
    * call reLoginOnError

  * Ele(td.txt,'Intake Coordinator - For Limited Payers').click().delay(5000)
  * Ele(a.txt,'New Request').waitFor().click()
  * Ele(span.txt,'Loading...','waitUntilDisappear')

    * Ele(select.partName,'RequestTypeId').select("{}"+getglobalRestrictionAuthdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getglobalRestrictionAuthdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getglobalRestrictionAuthdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getglobalRestrictionAuthdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getglobalRestrictionAuthdata.RequestPriority)
    # Add referring provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getglobalRestrictionAuthdata.ProviderName)
    * Ele(li.partTxt,getglobalRestrictionAuthdata.ProviderName +" @ "+getglobalRestrictionAuthdata.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SelectedSubmittedByName').input(getglobalRestrictionAuthdata.ProviderLastName)
    * Ele(li.partTxt,getglobalRestrictionAuthdata.SubmittedBy).waitFor().click().delay(3000)
    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getglobalRestrictionAuthdata.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    * waitFor("//div[@id='selectPatient']//em")
    * def msg = text("//div[@id='selectPatient']//em")
    * karate.log('search result message =', msg)
    * if (msg.indexOf('No matches found') != -1)  print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * if (msg.indexOf('No matches found') == -1)  karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
  
@develop @globaluserrestrictionlimitedpayers_NewRequest
Scenario: No User restriction: to search member for US Access Restricted flag set as No - CarePlus Limited Payers

* def getglobalRestrictionAuthdata = db.readRow(UMSQLData.get_um_LP_GlobalRestrictionData)
  * Ele(input.value,'Log On').waitFor().click()

  * retry(20,5000).waitFor("input[id = 'UserName']").input(VAR.intakeUMUser1 )
  * waitFor("input[id = 'Password']").input(VAR.intakeUMPassword1)
  * click("input[value='Log On']").delay(5000)

    * def reLoginOnError = 
    """     
        function(){
            if(exists("div[class = 'validation-summary-errors']")){
                input("input[id = 'Password']",VAR.intakeUMPassword1)
                click("input[value='Log On']").delay(5000)
            }
        }
    """
    * call reLoginOnError

  * Ele(td.txt,'Intake Coordinator - For Limited Payers').click().delay(5000)
  * Ele(a.txt,'New Request').waitFor().click()
  * Ele(span.txt,'Loading...','waitUntilDisappear')

    * Ele(select.partName,'RequestTypeId').select("{}"+getglobalRestrictionAuthdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getglobalRestrictionAuthdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getglobalRestrictionAuthdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getglobalRestrictionAuthdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getglobalRestrictionAuthdata.RequestPriority)
    # Add referring provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getglobalRestrictionAuthdata.ProviderName)
    * Ele(li.partTxt,getglobalRestrictionAuthdata.ProviderName +" @ "+getglobalRestrictionAuthdata.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SelectedSubmittedByName').input(getglobalRestrictionAuthdata.ProviderLastName)
    * Ele(li.partTxt,getglobalRestrictionAuthdata.SubmittedBy).waitFor().click().delay(3000)
    # Add Patient Information
    * Ele(input.partName,'ExternalId').input(getglobalRestrictionAuthdata.MemberId)
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click()
    #* def MemberId = getglobalRestrictionAuthdata.MemberId
    * waitFor("//div[@id='selectPatient']//table//tr[td[contains(normalize-space(.), '" + getglobalRestrictionAuthdata.MemberId + "')]]")
    * click("//div[@id='selectPatient']//td[contains(normalize-space(.), '" + getglobalRestrictionAuthdata.MemberId + "')]")
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear') 
    * print ("Limited payer member is  displayed, Globally restricted user  not view this member as it is not US restricted member")
