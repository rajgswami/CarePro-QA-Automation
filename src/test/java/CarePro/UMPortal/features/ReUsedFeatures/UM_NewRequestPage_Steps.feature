@parallel=false
Feature: UM Portal New Request Page steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'


@ignore @UMAuthCreationGeneralInformation
Scenario: New request page general information

    # General Information
    * Ele(a.txt,'New Request').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(select.partName,'RequestTypeId').select("{}"+RequestActionType)
    * Ele(select.partName,'IntakeChannelId').select("{}"+IntakeChannel)
    * Ele(select.partName,'SpecialtyId').select("{}"+Specialty).delay(3000)
    * Ele(input.partName,'SubmittedOn').input(dateTime.subtractDayCurrentDate(1) + Key.ENTER)
    * Ele(select.partName,'PayerId').select("{}"+PayerName)
    * Ele(select.partName,'RequestPriorityId').select("{}"+RequestPriority)
    * Ele(select.partName,'SelectedRequestedById').select("{}"+RequestByType)

   
@ignore @UMRequestingProviderPracticePhoneFaxDetails
Scenario: Servicing Provider Details fillign adn validation

    # Add requesting provider details
    * Ele(txtField.providerTxtField,'requestingProviderH2').input(ProviderName).delay(5000)
    * Ele(li.partTxt,ProviderName +" @ "+PracticeName).waitFor().click().delay(5000)
    * Ele(select.partName,'SelectedNetworkId').select("{}"+RequestingNetworkName)
    * Ele(input.partName,'SubmittedByName').scroll().input(ProviderLastName)
    * Ele(li.txt,SubmittedBy).waitFor().click().delay(3000)
    * Ele(select.partName,'PrimaryContactTitleId').select("{}"+PrimaryContactTitle)

    # Requesting Provider & Practice Phone Fax Data Supply
    * replace get_common_login_user_data.LOGINNAME = VAR.OfficeManagerUserName
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    * replace get_common_requesting_provider_phone_fax.REQUESTINGPROVIDERNAME = ProviderName
    * replace get_common_requesting_provider_phone_fax.REQUESTINGPRACTICENAME = PracticeName
    * replace get_common_requesting_provider_phone_fax.ProviderNPI = ProviderNPI

    * def getrequestingproviderphonefaxdata = db.readRow(get_common_requesting_provider_phone_fax)
    * replace get_common_requesting_practice_phone_fax.REQUESTINGPROVIDERNAME = ProviderName
    * replace get_common_requesting_practice_phone_fax.REQUESTINGPRACTICENAME = PracticeName
    * replace get_common_requesting_practice_phone_fax.REQUESTINGNETWORKNAME = RequestingNetworkName
    * def getrequestingpracticephonefaxdata = db.readRow(get_common_requesting_practice_phone_fax)

    # Requesting Provider & Practice Phone Fax Data Validation
    * match value("input[id='EditFromProviderInfoViewModel_PracticePhone']") == getrequestingpracticephonefaxdata.RequestingPracticeUIPhone
    * match value("input[id='EditFromProviderInfoViewModel_PracticeFax']") == getrequestingpracticephonefaxdata.RequestingPracticeUIFax
    * match value("input[id='EditFromProviderInfoViewModel_SubmittedByPhone']") == getrequestingproviderphonefaxdata.RequestingProviderUIPhone
    * match value("input[id='EditFromProviderInfoViewModel_SubmittedByFax']") == getrequestingproviderphonefaxdata.RequestingProviderUIFax

    # Edit PracticePhone data and re fill 
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticePhone').clear().input("0").delay(2000)
    * if(!Ele(div.txt,'Phone Number must have 10 digits.',"isExists")) karate.fail("PracticePhone ValidationMessage not displayed")
    * Ele(button.partTarget,'PracticePhone').click().delay(2000)
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticePhone').clear().input("1234567890")
   
    # Edit PracticeFax data and re fill 
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticeFax').clear().input("0").delay(2000)
    * if(!Ele(div.txt,'Fax Number must have 10 digits.',"isExists")) karate.fail("PracticeFax ValidationMessage not displayed")
    * Ele(button.partTarget,'PracticeFax').click().delay(2000)
    * Ele(input.id,'EditFromProviderInfoViewModel_PracticeFax').waitFor().clear().input("0987654321")

    # Edit SubmittedByPhone data and re fill 
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByPhone').clear().input("0").delay(2000)
    * if(!Ele(div.txt,'Phone Number must have 10 digits.',"isExists")) karate.fail("submittedBy Phone ValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByPhone').click().delay(2000)
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByPhone').waitFor().clear().input("0000000000")

    # Edit SubmittedByFax data and re fill 
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByFax').clear().input("0").delay(2000)
    * if(!Ele(div.txt,'Fax Number must have 10 digits.',"isExists")) karate.fail("submittedBy Fax ValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByFax').click().delay(2000)
    * Ele(input.id,'EditFromProviderInfoViewModel_SubmittedByFax').clear().input("0101010101")




@ignore @UMNewrequestServicingProviderValidation
Scenario: Servicing Provider Details fillign adn validation only for cardio, radonc and surgonc 


    # Fill Servicing Provider Details as same as requesting provider
    # * Ele(input.id,'EditFromProviderInfoViewModel_IsPerformingProcedure').scroll().click().delay(8000)

    # Fill new Servicing Provider Details  
    * Ele(input.id,'EditToProviderInfoViewModel_ProviderName').scroll().input(ServicingProviderName).delay(5000)
    * Ele(li.partTxt,ServicingProviderSearch +" @ "+ ServicingProviderPractice).waitFor().click().delay(5000)
    * Ele(select.id,'EditToProviderInfoViewModel_SelectedNetworkId').select("{}"+RequestingNetworkName)
    * Ele(select.id,'EditToProviderInfoViewModel_SelectedPracticeLocationId').select("{}"+ServicingProviderPractice)

    # validate practice phone fax data from DB when requesting provider = servicing servcing provider
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPRACTICENAME = ServicingProviderPractice
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPROVIDERNAME = ServicingProviderName
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPROVIDERNETWORK = RequestingNetworkName
    * def newgetservicingpracticephonefaxdata = db.readRow(get_common_servicing_provider_practice_phone_fax)
    
    # validate that it shows the above updated phone fax data in web page rather from source 
    * match value("input[id='EditToProviderInfoViewModel_ServiceProviderPracticePhone']") == newgetservicingpracticephonefaxdata.UIServicingPracticePhone
    * match value("input[id='EditToProviderInfoViewModel_ServiceProviderPracticeFax']") == newgetservicingpracticephonefaxdata.UIServicingPracticeFax

    # Edit and fill Phone details
    * Ele(button.id,'pencilIcon_EditToProviderInfoViewModel_ServiceProviderPracticePhone').scroll().click().delay(3000)
    * Ele(input.id,'EditToProviderInfoViewModel_ServiceProviderPracticePhone').clear().input("12").delay(2000)
    * if(!Ele(div.id,'ServiceProviderPracticePhoneValidationMessage',"isExists")) karate.fail("Servicing Provider Phone ValidationMessage not displayed")
    * Ele(button.id,'pencilIcon_EditToProviderInfoViewModel_ServiceProviderPracticePhone').scroll().click().delay(3000)
    * Ele(input.id,'EditToProviderInfoViewModel_ServiceProviderPracticePhone').clear().input("1111111111")

    # Edit and fill fax details
    * Ele(button.id,'pencilIcon_EditToProviderInfoViewModel_ServiceProviderPracticeFax').scroll().click()
    * Ele(input.id,'EditToProviderInfoViewModel_ServiceProviderPracticeFax').clear().input("24").delay(2000)
    * if(!Ele(div.id,'ServiceProviderPracticeFaxValidationMessage',"isExists")) karate.fail("Servicing Provider fax ValidationMessage not displayed")
    * Ele(button.id,'pencilIcon_EditToProviderInfoViewModel_ServiceProviderPracticeFax').scroll().click()
    * Ele(input.id,'EditToProviderInfoViewModel_ServiceProviderPracticeFax').clear().input("2424242424")
    * delay(3000)

@ignore @UMFillServicingAsRequestingProvider
Scenario: Fill Servicing provider as same as requesting provider  only for cardio, radonc and surgonc 

    # fill the same requesting provider
    * def allProviderNamefield = Ele(input.id,'EditToProviderInfoViewModel_ProviderName','locateAll')
    # * allPurchaseTyp[0].waitFor().select("{}"+getOncoApprovedData.PurchaseType).delay(3000)
    * allProviderNamefield[0].scroll().clear().delay(5000)
    * allProviderNamefield[0].input(RequestingProviderName).delay(5000)
    # * Ele(input.id,'EditToProviderInfoViewModel_ProviderName').clear().input(RequestingProviderName).delay(5000)
    * Ele(li.partTxt,RequestingProviderSearch +" @ "+ RequestingProviderPractice).waitFor().click().delay(5000)

    # validate that it shows the above updated phone fax data in web page rather from source 
    * match value("input[id='EditToProviderInfoViewModel_ServiceProviderPracticePhone']") == "1234567890"
    * match value("input[id='EditToProviderInfoViewModel_ServiceProviderPracticeFax']") == "0987654321"
    
    # validate that both phone and fax are disabled for edit
    * match enabled("#pencilIcon_EditToProviderInfoViewModel_ServiceProviderPracticePhone") == false
    * match enabled("#pencilIcon_EditToProviderInfoViewModel_ServiceProviderPracticeFax") == false
    * delay(3000)

@ignore @UMPatientDetails @UMPatientDetailsMolina
Scenario: Add Patient Information memberid and bmi details 

    * Ele(input.partName,'ExternalId').scroll().input(MemberId)
    * def isAllDetailsRequired =
    """
    function(){
        if(typeof isAllMemberDetails !== 'undefined' && isAllMemberDetails == 1){
            Ele(input.id,'PatientInfoDataModel_LastName').scroll().input(getauthcreationdata.LastName).delay(3000)
            Ele(input.id,'PatientInfoDataModel_FirstName').scroll().input(getauthcreationdata.FirstName).delay(3000)
            Ele(input.id,'PatientInfoDataModel_DateOfBirth').scroll().input(getauthcreationdata.DOB).delay(3000)
        }
    }
    """
    * call isAllDetailsRequired
    * Ele(button.partId,'PatientInfoViewModel').waitFor().click().delay(15000)
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * Ele(tblCell.partTxt,MemberId.trim()).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click()
    * Ele(span.txt,'Loading...','waitUntilDisappear')
    * delay(15000)
    * Ele(input.placeholder,'Feet').scroll().input(Feet)
    * Ele(input.placeholder,'Inches').input(Inches)
    * Ele(input.placeholder,'In lbs.').input(Lbs + Key.TAB).delay(3000)

@ignore @UMBSAValidation
Scenario: Validate BSA value calculation and display in UI
 
    # giving input to BSA calculator to calculate the BSA value and store.
    * replace get_common_BSA_Calculation.FEET = getauthcreationdata.Feet
    * replace get_common_BSA_Calculation.INCHES = getauthcreationdata.Inches
    * replace get_common_BSA_Calculation.LBS = getauthcreationdata.Lbs
    * def getBSA = db.readRow(get_common_BSA_Calculation)
 
    # validate bsa value from UI = DB
    * def bsaText = driver.text('#bSAMessageDiv')
    * def bsaValue = bsaText.match('\\d+\\.\\d+')[0]
    * match bsaValue == String(getBSA.BSAValue)




@ignore @UMSOSDiagnosticCenterOutpatientsearchandselectform
Scenario: Select Site of Service as Diagnostic center and validate facility phone fax details 

    # Select Site of Service as Diagnostic center and search select 
    * selectOption(select.partName,'SiteOfService',"{}"+SiteOfService)
    * delay(5000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_PlaceOfServiceName').scroll().waitFor().input(FacilityName)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Tin').scroll().waitFor().input(FacilityTIN)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Npi').scroll().waitFor().input(FacilityNPI)
    * Ele(button.id,'PlaceOfServiceBySearchViewModel_Search').waitFor().click().delay(5000)
    * if(!Ele(h3.txt,'Hospital/Facility:',"isExists")) karate.fail("Facility Search Pop Up Failed")
    * if(!Ele(button.partClass,'close',"isExists")) karate.fail("Close Pop Up button Missing")
    * Ele(span.txt,FacilityTIN).waitFor().click()

    # validate practice phone fax data from DB when requesting provider = servicing servcing provider
    * replace get_common_siteofservice_practice_phone_fax.FACILITYNAME = FacilityName
    * replace get_common_siteofservice_practice_phone_fax.FACILITYNPI = FacilityNPI
    * replace get_common_siteofservice_practice_phone_fax.SERVICETYPE = ServiceTypeID
    * replace get_common_siteofservice_practice_phone_fax.FACILITYTIN = FacilityTIN
    * def newgetsiteofservicepracticephonefaxdata = db.readRow(get_common_siteofservice_practice_phone_fax)
    
    # validate the ui value with db data source/transaction mapping logic 
    * match value("input[id='PlaceOfServiceBaseViewModel_SiteOfServicePhone']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticePhone
    * match value("input[id='PlaceOfServiceBaseViewModel_SiteOfServiceFax']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticeFax

    # Edit and fill Phone details
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServicePhone').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServicePhone').clear()
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServicePhone').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServicePhone').input("2222233333")

    # Edit and fill fax details
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServiceFax').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServiceFax').clear()
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServiceFax').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServiceFax').waitFor().input("7777799999")
    
    # Remove the data and refill via NPI 
    * selectOption(select.partName,'SiteOfService',"{}Select")
    * delay(5000)
    * selectOption(select.partName,'SiteOfService',"{}"+SiteOfService)
    * delay(5000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Npi').scroll().waitFor().input(FacilityNPI)
    * Ele(button.id,'PlaceOfServiceBySearchViewModel_Search').waitFor().click().delay(5000)
    * Ele(span.txt,getauthcreationdata.FacilityTIN).waitFor().click().delay(5000)

    # validate the ui that it doesnt show any last UI updated data  
    * match value("input[id='PlaceOfServiceBaseViewModel_SiteOfServicePhone']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticePhone
    * match value("input[id='PlaceOfServiceBaseViewModel_SiteOfServiceFax']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticeFax

    # Edit and fill Phone details
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServicePhone').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServicePhone').clear()
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServicePhone').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServicePhone').input("4444477777")

    # Edit and fill fax details
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServiceFax').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServiceFax').clear()
    * Ele(button.id,'pencilIcon_PlaceOfServiceBaseViewModel_SiteOfServiceFax').click().delay(3000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServiceFax').waitFor().input("8888833333")
    


    
@ignore @UMSOSOutpatientFacilityDiagnosticcenterManualform
Scenario: Select Site of Service as OutpatientFacility manual form validate and fill 

    # Select Site of Service as Diagnostic center and search select 
    * selectOption(select.partName,'SiteOfService',"{}"+SiteOfService)
    * delay(5000)
    * Ele(input.id,'PlaceOfServiceBaseViewModel_PlaceOfServiceName').waitFor().input("Automation UM SOS")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Tin').waitFor().input("888888888")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Npi').waitFor().input("7575757575")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address1').waitFor().input("Automation UM AddressLine1")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Address2').waitFor().input("Automation UM AddressLine2")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_City').waitFor().input("Automation UM Facility City")
    * selectOption(select.id,'PlaceOfServiceBaseViewModel_State',"{}WY")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_City').waitFor().input("Automation UM Facility City")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_Zipcode').waitFor().input("64102")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServicePhone').waitFor().input("0000011111")
    * Ele(input.id,'PlaceOfServiceBaseViewModel_SiteOfServiceFax').waitFor().input("4444433333")


@ignore @UMNonPrefferedMedicationvaldiation
Scenario: match non preferred medication validation in service item page

    # Select Site of Service as Diagnostic center and search select 
    * match text("//*[@id='svcItemsTbl1']/tbody/tr[2]/td/span") == "Medication is not preferred by the health plan and the request will be sent to manual review. If you selected your own medication(s), please click the down arrow to see if there are any preferred medications available."
    * print ("UM Non Preferred Medication Validation message displayed successfully at service item page")    


@ignore @UMNonPrefferedMedicationvaldiationonreviewsubmitpage
Scenario: match non preferred medication validation in review and submit page

    # Select Site of Service as Diagnostic center and search select 
    * match text("//*[@id='umIntakeAuthReviewContainerId']/div/div[6]/div/div[1]/table/tbody/tr/td/table/tbody[2]/tr[2]/td/span") == "Medication is not preferred by the health plan and the request will be sent to manual review. If you selected your own medication(s), please click the down arrow to see if there are any preferred medications available."
    * print ("UM Non Preferred Medication Validation message displayed successfully at review and submit page")    


@ignore @UMPrefferedMedicationvaldiation
Scenario: match preferred medication validation

    # Select Site of Service as Diagnostic center and search select 
    * match Ele(select.id,'ServiceItemViewModels_0__ServiceItem_MedicationSelect_Id').waitFor().getText() contains  "Preferred"
    * print ("UM Preferred Medication support text displayed successfully next to service item in drop down")    


@ignore @UMTreatmentStartDateValidation
Scenario: Enter treatment start date as past date and validate

    # Enter Service Start date
    * Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)


    
@ignore @UMAddtionalComment
Scenario: Add additional comment in service item
    # Add additional comment
    * def additionalComment = randomAlphanumeric(100)
    * Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)



