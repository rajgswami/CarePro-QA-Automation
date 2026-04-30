Feature: PP New Request Page Components validation

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
   
@PPNewRequestPage  @develop
Scenario Outline: New Request Auth Requesting provider practice & Submitted by fields validation  as per - <Specialty>

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SQLData>)
 
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Create New request
    * Ele(a.txt,'New Request').waitFor().click().delay(3000)
    * selectOption(select.partName,'requestActionDropList',"{}"+getauthcreationdata.RequestActionType)
    * selectOption(select.partName,'requestActionSpecialtyDropList',"{}"+getauthcreationdata.SpecialtyName)
   
    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(getauthcreationdata.ProviderLastName)
    * Ele(li.partTxt,getauthcreationdata.ProviderSearchResult).waitFor().click().delay(5000)
    * selectOption(select.partName,'networkSelect',"{}"+getauthcreationdata.NetworkName)
    * delay(5000)
    * selectOption(select.partName,'practiceSelect',"{}"+getauthcreationdata.PracticeName)
    * delay(5000)
    * selectOption(select.partName,'ContactTitleId',"{}"+getauthcreationdata.ContactTitle)
    * delay(3000)

    # Requesting Provider & Practice Phone Fax Data Supply
    * replace get_common_login_user_data.LOGINNAME = VAR.OfficeManagerUserName
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    * replace get_common_provider_practice_fax_phone.ProviderName = getloginuserdata.fullname
    * replace get_common_provider_practice_fax_phone.PracticeName = getauthcreationdata.PracticeName
    * def getphonefaxdata = db.readRow(get_common_provider_practice_fax_phone)
   
    # Requesting Provider & Practice Phone Fax Data Validation
    * match value("input[id='ServiceRequest_PracticePhone']") == getphonefaxdata.PracticePhone
    * match value("input[id='ServiceRequest_PracticeFax']") == getphonefaxdata.PracticeFax
    * match value("input[id='ServiceRequest_SubmittedByPhone']") == getphonefaxdata.SubmittedByPhone
    * match value("input[id='ServiceRequest_SubmittedByFax']") == getphonefaxdata.SubmittedByFax
   

    # Edit PracticePhone data and re fill 
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'ServiceRequest_PracticePhone').clear()
    * if(!Ele(div.id,'practicePhoneValidationMessage' ,"isExists")) karate.fail("PracticePhoneValidationMessage not displayed")
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'ServiceRequest_PracticePhone').input("1234567890")
   
    # Edit PracticeFax data and re fill 
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'ServiceRequest_PracticeFax').clear()
    * if(!Ele(div.id,'practiceFaxValidationMessage' ,"isExists")) karate.fail("PracticeFaxValidationMessage not displayed")
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'ServiceRequest_PracticeFax').waitFor().clear().input("0987654321")

    # Edit SubmittedByPhone data and re fill 
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'ServiceRequest_SubmittedByPhone').clear()
    * if(!Ele(div.id,'submittedByPhoneValidationMessage' ,"isExists")) karate.fail("submittedByPhoneValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'ServiceRequest_SubmittedByPhone').waitFor().clear().input("0000000000")

    # Edit SubmittedByFax data and re fill 
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'ServiceRequest_SubmittedByFax').clear()
    * if(!Ele(div.id,'submittedByFaxValidationMessage' ,"isExists")) karate.fail("submittedByFaxValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'ServiceRequest_SubmittedByFax').input("0101010101")
    
    # Select Site of Service
    * selectOption(select.partName,'siteOfService',"{}"+getauthcreationdata.StaticSiteOfService)
    * delay(5000)

    # Call data as per environment
    * def dataloop = 
    """
        function()
        {
            if(getauthcreationdata.SpecialtyName =='Cardiology' )
            {  
 
            Ele(input.id,'ServiceProviderSearchInput').scroll().waitFor().input(getauthcreationdata.CardioServicingProviderSearch)
            Ele(li.partTxt,getauthcreationdata.CardioServicingProviderName).waitFor().click()
            selectOption(select.id,'serviceProviderNetworkSelect',"{}"+getauthcreationdata.NetworkName)
            selectOption(select.id,'serviceProviderPracticeSelect',"{}"+getauthcreationdata.ServicingProviderPractice)
            delay(8000)

            //Edit and fill Phone details
            Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticePhone').click()
            Ele(input.id,'ServiceRequest_ServiceProviderPracticePhone').clear()
            Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticePhone').click()
            Ele(input.id,'ServiceRequest_ServiceProviderPracticePhone').input("9595959595")

            //Edit and fill fax details
            Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticeFax').click()
            Ele(input.id,'ServiceRequest_ServiceProviderPracticeFax').clear()
            Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticeFax').click()
            Ele(input.id,'ServiceRequest_ServiceProviderPracticeFax').waitFor().input("5555566666")
            }
            else if (getauthcreationdata.SpecialtyName =='Radiation Oncology' ||  getauthcreationdata.SpecialtyName =='Surgical Oncology')
            {
            //Same Servicing Provider
            Ele(label.partTxt,'requesting provider is performing').click().delay(3000)
            delay(8000)
           // in this case the data should be non editable its verfied in auth creation sceanrio

            }
            else if(getauthcreationdata.SpecialtyName =='Imaging' || getauthcreationdata.SpecialtyName =='Oncology')
            {
                
            }     
        }
    """
    *  call dataloop

    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(getauthcreationdata.PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,getauthcreationdata.PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(10000)
    * Ele(a.id,'Next').scroll().waitFor().click()
    * print "PP New Request Page fields validation completed for " + getauthcreationdata.SpecialtyName

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |Specialty           |SQLData                                                   |
    |Surgical Oncology   |PPSQLData.get_surgoncpendreview_auth_creation_data        |
    |Radiation Oncology  |PPSQLData.get_radonc_pendingreview_auth_creation_data     |
    |Oncology            |PPSQLData.get_pp_oncology_pendingreview_auth_creation_data|
    |Imaging             |PPSQLData.get_pp_imaging_pendingreview_auth_creation_data |
    |Cardiology          |PPSQLData.get_pp_cardiology_approved_auth_creation_data   |
