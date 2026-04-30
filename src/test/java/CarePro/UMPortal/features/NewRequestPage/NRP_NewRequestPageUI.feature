Feature: UM New Request Page Components validation

Background: Initial set up before executing each scenario
 
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    
   
@UMNewRequestPage @develop
Scenario Outline: New Request Auth Requesting provider practice & Submitted by fields validation  as per - <Specialty>

    # Supply Data to the created scenario
    * def getauthcreationdata = db.readRow(<SQLData>)
 
    # Login to UM portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
   
    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+getauthcreationdata.RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+getauthcreationdata.IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+getauthcreationdata.Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+getauthcreationdata.PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+getauthcreationdata.RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+getauthcreationdata.MemberRequest)

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(getauthcreationdata.ProviderName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.ProviderName +" @ "+getauthcreationdata.PracticeName).waitFor().click().delay(5000)
    * Ele(input.partName,'SubmittedByName').scroll().input(getauthcreationdata.ProviderLastName).delay(5000)
    * Ele(li.partTxt,getauthcreationdata.SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+getauthcreationdata.PrimaryContactTitle)
    * Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

    # Requesting Provider & Practice Phone Fax Data Supply
    * replace get_common_provider_practice_fax_phone.ProviderName = getauthcreationdata.ProviderName
    * replace get_common_provider_practice_fax_phone.PracticeName = getauthcreationdata.PracticeName
    * def getphonefaxdata = db.readRow(get_common_provider_practice_fax_phone)
   
    # Requesting Provider & Practice Phone Fax Data Validation
    * match value("input[id='EditFromProviderInfoViewModel_PracticePhone']") == getphonefaxdata.PracticePhone
    * match value("input[id='EditFromProviderInfoViewModel_PracticeFax']") == getphonefaxdata.PracticeFax
    * match value("input[id='EditFromProviderInfoViewModel_SubmittedByPhone']") == getphonefaxdata.SubmittedByPhone
    * match value("input[id='EditFromProviderInfoViewModel_SubmittedByFax']") == getphonefaxdata.SubmittedByFax

    # Edit PracticePhone data and re fill 
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticePhone').clear()
    * if(!Ele(div.id,'practicePhoneValidationMessage' ,"isExists")) karate.fail("PracticePhoneValidationMessage not displayed")
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticePhone').input("1234567890")
   
    # Edit PracticeFax data and re fill 
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticeFax').clear()
    * if(!Ele(div.id,'practiceFaxValidationMessage' ,"isExists")) karate.fail("PracticeFaxValidationMessage not displayed")
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticeFax').waitFor().clear().input("0987654321")

    # Edit SubmittedByPhone data and re fill 
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByPhone').clear()
    * if(!Ele(div.id,'submittedByPhoneValidationMessage' ,"isExists")) karate.fail("submittedByPhoneValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByPhone').waitFor().clear().input("0000000000")

    # Edit SubmittedByFax data and re fill 
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByFax').clear()
    * if(!Ele(div.id,'submittedByFaxValidationMessage' ,"isExists")) karate.fail("submittedByFaxValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByFax').input("0101010101")

    # Fill site of service 
    * Ele(select.partName,'SiteOf').select("{}"+getauthcreationdata.PlaceOfService).delay(3000)

    # Call data as per environment
    * def dataloop = 
    """
        function()
        {
            if(getauthcreationdata.Specialty =='Cardiology' ||getauthcreationdata.Specialty =='Radiation Oncology' ||  getauthcreationdata.Specialty =='Surgical Oncology')
            {  
 
            karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPageSteps.feature@UMNewrequestServicingProviderValidation',{ RequestingProviderName : getauthcreationdata.ProviderName, RequestingProviderSearch : getauthcreationdata.SubmittedBy, RequestingProviderPractice : getauthcreationdata.PracticeName, ServicingProviderName : getauthcreationdata.ServicingProviderName, ServicingProviderSearch : getauthcreationdata.ServicingProviderSearch, ServicingProviderPractice : getauthcreationdata.ServicingProviderPractice, RequestingNetworkName: getauthcreationdata.NetworkName, ServicingProviderSearch: getauthcreationdata.ServicingProviderSearch })

            }
            else if(getauthcreationdata.Specialty =='Imaging' || getauthcreationdata.Specialty =='Oncology')
            {

            }     
        }
    """
    *  call dataloop


    # Add Patient Information
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPageSteps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }
    
    * print "UM New Request Page fields validation completed for " + getauthcreationdata.Specialty

    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |Specialty           |SQLData                                              |
    |Surgical Oncology   |UMSQLData.get_um_surgoncpendreview_auth_creation_data|
    |Radiation Oncology  |UMSQLData.get_um_radonc_pendreview_auth_creation     |
    |Oncology            |UMSQLData.get_um_oncology_pendreview_auth_creation   |
    |Imaging             |UMSQLData.get_um_imaging_pendreview_auth_creation    |
    |Cardiology          |UMSQLData.get_um_cardiology_pendreview_auth_creation |
   