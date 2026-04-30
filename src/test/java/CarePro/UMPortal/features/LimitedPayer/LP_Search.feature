@develop @MemberSearch
Feature: Search: Global User Restriction for Limited Payers - Member Search scenarios

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    


@develop @globaluserrestrictionlimitedpayers_MemberSearch
Scenario: Member Search:User restricted to search member for all Limited payers - Single Plan Member

     * def getsingleplanmemberAuthdata = db.readRow(UMSQLData.get_um_LP_memberID_SinglePlans)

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

    * Ele(a.txt,'Search').waitFor().click().scroll()

    # Enter Member ID and search for the member clear it and then enter auth to search

    * Ele(input.id,'memberId').input(getsingleplanmemberAuthdata.MemberID)
    * Ele(button.txt,'SEARCH').click().delay(3000)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")

    * Ele(button.txt,'CLEAR').click()

    # Search Auth created for the Global restricted member
    * Ele(input.id,'nchNumber').input(getsingleplanmemberAuthdata.nchNumber)
    * Ele(button.txt,'SEARCH').click().delay(3000)
   
    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    
    * Ele(button.txt,'CLEAR').click()

    # Search member  using first name and last name with DOB
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'lastName').input(getsingleplanmemberAuthdata.LastName)
    * Ele(input.id,'firstName').input(getsingleplanmemberAuthdata.FirstName)
    * Ele(input.id,'dtDob').input(getsingleplanmemberAuthdata.DOB_onlyDate)
    ##* Ele(input.id,'dtDob').input("7/2/1977")
    * Ele(button.txt,'SEARCH').click()

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    
    * Ele(button.txt,'CLEAR').click()
  
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * waitFor("{li}Log Off").click().delay(5000)

@develop @globaluserrestrictionlimitedpayers_MemberSearch
Scenario: Member Search:User restricted to search member for all Limited payers -Multiple plan Members

* def getMultiplePlanmemberAuthdata = db.readRow(UMSQLData.get_um_LP_memberID_MultiplePlans)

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

    * Ele(a.txt,'Search').waitFor().click().scroll()

    # Enter Member ID and search for the member clear it and then enter auth to search

    * Ele(input.id,'memberId').input(getMultiplePlanmemberAuthdata.MemberID)
    * Ele(button.txt,'SEARCH').click().delay(3000)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")

    * Ele(button.txt,'CLEAR').click()

    # Search Auth created for the Global restricted member
    * Ele(input.id,'nchNumber').input(getMultiplePlanmemberAuthdata.nchNumber)
    * Ele(button.txt,'SEARCH').click().delay(3000)
   
    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    
    * Ele(button.txt,'CLEAR').click()

    # Search member  using first name and last name with DOB
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'lastName').input(getMultiplePlanmemberAuthdata.LastName)
    * Ele(input.id,'firstName').input(getMultiplePlanmemberAuthdata.FirstName)
    * Ele(input.id,'dtDob').input(getMultiplePlanmemberAuthdata.DOB_onlyDate)
    ##* Ele(input.id,'dtDob').input("7/2/1977")
    * Ele(button.txt,'SEARCH').click()

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    
    * Ele(button.txt,'CLEAR').click()
  
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * waitFor("{li}Log Off").click().delay(5000)

@develop @globaluserrestrictionlimitedpayers_MemberSearch
Scenario: Member Search:User restricted to search member for all Limited payers -oneActive & one termed plan Members

* def getMultiplePlanmemberAuthdata = db.readRow(UMSQLData.get_um_LP_memberID_MultiplePlans)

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

    * Ele(a.txt,'Search').waitFor().click().scroll()

    # Enter Member ID and search for the member clear it and then enter auth to search

    * Ele(input.id,'memberId').input(getMultiplePlanmemberAuthdata.MemberID)
    * Ele(button.txt,'SEARCH').click().delay(3000)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")

    * Ele(button.txt,'CLEAR').click()

    # Search Auth created for the Global restricted member
    * Ele(input.id,'nchNumber').input(getMultiplePlanmemberAuthdata.nchNumber)
    * Ele(button.txt,'SEARCH').click().delay(3000)
   
    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    
    * Ele(button.txt,'CLEAR').click()

    # Search member  using first name and last name with DOB
    * Ele(label.txt,'Patient').waitFor().click()
    * Ele(input.id,'lastName').input(getMultiplePlanmemberAuthdata.LastName)
    * Ele(input.id,'firstName').input(getMultiplePlanmemberAuthdata.FirstName) 
    * Ele(input.id,'dtDob').input(getMultiplePlanmemberAuthdata.DOB_onlyDate)
    ##* Ele(input.id,'dtDob').input("7/2/1977")
    * Ele(button.txt,'SEARCH').click()

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    
    * Ele(button.txt,'CLEAR').click()
  
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * waitFor("{li}Log Off").click().delay(5000)

@develop @globaluserrestrictionlimitedpayers_ProviderSearch
Scenario: Provider Search:User restricted to search Provider for member with Global Restriction On -Multiple plan Members

* def getMultiplePlanmemberAuthdata = db.readRow(UMSQLData.get_um_LP_memberID_MultiplePlans)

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

    * Ele(a.txt,'Search').waitFor().click().scroll()
    * Ele(label.txt,'Provider').waitFor().scroll().click()
    * delay(300)
  # Search Provider  using last name and First name
    * Ele(label.txt,'Provider').waitFor().click()
    * Ele(input.id,'ProviderLastName').input(getMultiplePlanProviderAuthdata.LastName)
    * Ele(input.id,'ProviderFirstName').input(getMultiplePlanProviderAuthdata.FirstName) 
    * Ele(button.txt,'SEARCH').click()
    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * Ele(button.txt,'CLEAR').click()
    # Search Provider  using Practice Location
    * Ele(label.txt,'Provider').waitFor().click()
    * Ele(input.id,'PracticeLocation').input(getMultiplePlanmemberAuthdata.Location)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * Ele(button.txt,'CLEAR').click()
     # Search Provider  using NPI
    * Ele(label.txt,'Provider').waitFor().click()
    * Ele(input.id,'NPI').input(getMultiplePlanmemberAuthdata.NPI)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * Ele(button.txt,'CLEAR').click()

     # Search Provider  using TIN
    * Ele(label.txt,'Provider').waitFor().click()
    * Ele(input.id,'TaxID').input(getMultiplePlanmemberAuthdata.TIN)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * Ele(button.txt,'CLEAR').click()
  
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * waitFor("{li}Log Off").click().delay(5000)

@develop @globaluserrestrictionlimitedpayers_ProviderSearch
Scenario: Provider Location Search:User restricted to search Location for member with Global Restriction On -Multiple plan Members

* def getMultiplePlanmemberAuthdata = db.readRow(UMSQLData.get_um_LP_memberID_MultiplePlans)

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

    * Ele(a.txt,'Search').waitFor().click().scroll()
    * Ele(label.txt,'Location').waitFor().scroll().click()
    * delay(300)
      # Search Provider  using Practice Location
    * Ele(label.txt,'Location').waitFor().click()
    * Ele(input.id,'PracticeLocation').input(getMultiplePlanmemberAuthdata.Location)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * Ele(button.txt,'CLEAR').click()

     # Search Provider  using TIN
    * Ele(label.txt,'Location').waitFor().click()
    * Ele(input.id,'TaxID').input(getMultiplePlanmemberAuthdata.TIN)

    * if(!Ele(span.txt,'No items to display' ,"isExists")) karate.fail("Limited payer member is displayed, Please check Globally restricted Flag in CRM for this member")
    * if(Ele(span.txt,'No items to display' ,"isExists")) print ("Limited payer member is not displayed, Globally restricted user can not view this member")
    * Ele(button.txt,'CLEAR').click()
  
    * waitFor("div[id='loggedInUser'] span").click().delay(2000)
    * waitFor("{li}Log Off").click().delay(5000)