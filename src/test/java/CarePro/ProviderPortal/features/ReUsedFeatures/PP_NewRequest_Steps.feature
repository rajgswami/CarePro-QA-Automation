@parallel=false
Feature: Provider Portal New Request Page steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'

   
@ignore @PPRequestingProviderPracticePhoneFaxDetails
Scenario: Requesting Provider Details filling and validation

    # Add requesting provider details
    * Ele(input.id,'providerSelect').waitFor().input(ProviderLastName).delay(5000)
    * Ele(li.partTxt,ProviderSearchResult).waitFor().click().delay(5000)
    * selectOption(select.id,'networkSelect',"{}"+NetworkName)
    * selectOption(select.id,'practiceSelect',"{}"+PracticeName)
    * delay(5000)
    * selectOption(select.partName,'ContactTitleId',"{}"+ContactTitle)
    * delay(5000)

    # Requesting Provider & Practice Phone Fax Data Supply
    * replace get_common_login_user_data.LOGINNAME = VAR.OfficeManagerUserName
    * def getloginuserdata = db.readRow(get_common_login_user_data)
   
    * replace get_common_pp_prior_auth_contact_phone_fax.REQUESTINGPROVIDERNAME = getloginuserdata.fullname
    * replace get_common_pp_prior_auth_contact_phone_fax.REQUESTINGPRACTICENAME = PracticeName
    * def getrequestingproviderphonefaxdata = db.readRow(get_common_pp_prior_auth_contact_phone_fax)
   
    * replace get_common_pp_requesting_practice_phone_fax.REQUESTINGPROVIDERNAME = getloginuserdata.fullname
    * replace get_common_pp_requesting_practice_phone_fax.REQUESTINGPRACTICENAME = PracticeName
    * replace get_common_pp_requesting_practice_phone_fax.REQUESTINGNETWORKNAME = NetworkName
    * replace get_common_pp_requesting_practice_phone_fax.SPECIALTYNAME = getauthcreationdata.SpecialtyName
    * def getrequestingpracticephonefaxdata = db.readRow(get_common_pp_requesting_practice_phone_fax)

    # Requesting Provider & Practice Phone Fax Data Validation
    * match value("input[id='ServiceRequest_PracticePhone']") == getrequestingpracticephonefaxdata.RequestingPracticeUIPhone
    * match value("input[id='ServiceRequest_PracticeFax']") == getrequestingpracticephonefaxdata.RequestingPracticeUIFax
    * match value("input[id='ServiceRequest_SubmittedByPhone']") == getrequestingproviderphonefaxdata.RequestingProviderUIPhone
    * match value("input[id='ServiceRequest_SubmittedByFax']") == getrequestingproviderphonefaxdata.RequestingProviderUIFax

    # Edit PracticePhone data and re fill 
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'ServiceRequest_PracticePhone').clear()
    * if(!Ele(div.id,'practicePhoneValidationMessage' ,"isExists")) karate.fail("PracticePhoneValidationMessage not displayed")
    * Ele(button.partTarget,'PracticePhone').click()
    * Ele(input.id,'ServiceRequest_PracticePhone').input("1234567890").delay(5000)
   
    # Edit PracticeFax data and re fill 
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'ServiceRequest_PracticeFax').clear()
    * if(!Ele(div.id,'practiceFaxValidationMessage' ,"isExists")) karate.fail("PracticeFaxValidationMessage not displayed")
    * Ele(button.partTarget,'PracticeFax').click()
    * Ele(input.id,'ServiceRequest_PracticeFax').waitFor().clear().input("0987654321").delay(5000)

    # Edit SubmittedByPhone data and re fill 
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'ServiceRequest_SubmittedByPhone').clear()
    * if(!Ele(div.id,'submittedByPhoneValidationMessage' ,"isExists")) karate.fail("submittedByPhoneValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByPhone').click()
    * Ele(input.id,'ServiceRequest_SubmittedByPhone').waitFor().clear().input("0000000000").delay(5000)

    # Edit SubmittedByFax data and re fill 
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'ServiceRequest_SubmittedByFax').clear()
    * if(!Ele(div.id,'submittedByFaxValidationMessage' ,"isExists")) karate.fail("submittedByFaxValidationMessage not displayed")
    * Ele(button.partTarget,'SubmittedByFax').click()
    * Ele(input.id,'ServiceRequest_SubmittedByFax').input("0101010101").delay(5000)



@ignore @PPServicingProviderPracticePhoneFaxDetails
Scenario: Servicing Provider Details filling and validation


    # Fill Servicing Provider Practice PhoneFax Details
    * Ele(input.id,'ServiceProviderSearchInput').scroll().waitFor().input(ServicingProviderSearch).delay(5000)
    * Ele(li.partTxt,ServicingProviderName).waitFor().click()
    * selectOption(select.id,'serviceProviderNetworkSelect',"{}"+NetworkName)
    * selectOption(select.id,'serviceProviderPracticeSelect',"{}"+ServicingProviderPractice)
    * delay(8000)

    # validate practice phone fax data from DB when requesting provider = servicing servcing provider
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPRACTICENAME = ServicingProviderPractice
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPROVIDERNAME = ServicingProviderSearch
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPROVIDERNETWORK = NetworkName
    * def newgetservicingpracticephonefaxdata = db.readRow(get_common_servicing_provider_practice_phone_fax)
    
    # validate that it shows the above updated phone fax data in web page rather from source 
    * match value("input[id='ServiceRequest_ServiceProviderPracticePhone']") == newgetservicingpracticephonefaxdata.UIServicingPracticePhone
    * match value("input[id='ServiceRequest_ServiceProviderPracticeFax']") == newgetservicingpracticephonefaxdata.UIServicingPracticeFax


    # Edit and fill Phone details
    * Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticePhone').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticePhone').clear()
    * Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticePhone').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticePhone').input("9595959595")

    # Edit and fill fax details
    * Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticeFax').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticeFax').clear()
    * Ele(button.id,'pencilIcon_ServiceRequest_ServiceProviderPracticeFax').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticeFax').waitFor().input("5555566666")




@ignore @PPServicingAsSameRequestingProviderPhoneFaxDetails
Scenario: Servicing Provider Details filling and validation


    # Fill Servicing Provider Practice PhoneFax Details
    * Ele(input.id,'ServiceProviderSearchInput').scroll().waitFor().input(ProviderFullName).delay(5000)
    * Ele(li.partTxt,ProviderSearchResult +" @ "+ PracticeName).waitFor().click()
    * selectOption(select.id,'serviceProviderNetworkSelect',"{}"+NetworkName)
    * selectOption(select.id,'serviceProviderPracticeSelect',"{}"+PracticeName)
    * delay(8000)

    # validate practice phone fax data from DB when requesting provider = servicing servcing provider
    * replace get_common_login_user_data.LOGINNAME = VAR.OfficeManagerUserName
    * def getloginuserdata = db.readRow(get_common_login_user_data)
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPRACTICENAME = PracticeName
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPROVIDERNAME = getloginuserdata.fullname
    * replace get_common_servicing_provider_practice_phone_fax.SERVICINGPROVIDERNETWORK = NetworkName
    * def newgetservicingpracticephonefaxdata = db.readRow(get_common_servicing_provider_practice_phone_fax)
    
    # validate that it shows recently web page filled phone fax data  rather from source or auth table 
    * match value("input[id='ServiceRequest_ServiceProviderPracticePhone']") == "1234567890"
    * match value("input[id='ServiceRequest_ServiceProviderPracticeFax']") == "0987654321"

    # validate that both phone and fax are disabled for edit
    * match enabled("#pencilIcon_ServiceRequest_ServiceProviderPracticePhone") == false
    * match enabled("#pencilIcon_ServiceRequest_ServiceProviderPracticeFax") == false
    * delay(3000)



@ignore @PPSOSDiagnosticCenterOutpatientsearchandselectform
Scenario: Select Site of Service as Diagnostic center and validate facility phone fax details 

    # Select Site of Service as Diagnostic center and search select 
    * selectOption(select.partName,'siteOfService',"{}"+StaticSiteOfService)
    * delay(5000)
    * Ele(input.id,'siteOfServiceSearchTextInput').scroll().waitFor().input(FacilityName)
    * Ele(input.id,'siteeOfServiceSearchTINTextInput').scroll().waitFor().input(FacilityTIN)
    * Ele(input.id,'siteOfServiceSearchNPITextInput').scroll().waitFor().input(FacilityNPI)
    * Ele(input.id,'siteOfServiceSearchButton').waitFor().click().delay(5000)
    * Ele(span.txt,FacilityTIN).waitFor().click()

    # validate practice phone fax data from DB when requesting provider = servicing servcing provider
    * replace get_common_siteofservice_practice_phone_fax.FACILITYNAME = FacilityName
    * replace get_common_siteofservice_practice_phone_fax.FACILITYNPI = FacilityNPI
    * replace get_common_siteofservice_practice_phone_fax.SERVICETYPE = "725060006"
    * replace get_common_siteofservice_practice_phone_fax.FACILITYTIN = FacilityTIN
    * def newgetsiteofservicepracticephonefaxdata = db.readRow(get_common_siteofservice_practice_phone_fax)
    
    # validate the ui value with db data source/transaction mapping logic 
    * match value("input[id='ServiceRequest_ClinicalInfo_SiteofServicePhone']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticePhone
    * match value("input[id='ServiceRequest_ClinicalInfo_SiteofServiceFax']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticeFax

    # Edit and fill Phone details
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServicePhone').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServicePhone').clear()
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServicePhone').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServicePhone').input("0000011111")

    # Edit and fill fax details
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServiceFax').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServiceFax').clear()
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServiceFax').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServiceFax').waitFor().input("5555566666")
    
    # Remove the data and refill via NPI 
    * Ele(span.txt,'X').waitFor().click().delay(3000)
    * Ele(input.id,'siteOfServiceSearchCancel').waitFor().click().delay(3000)
    * Ele(input.id,'siteOfServiceSearchNPITextInput').scroll().waitFor().input(FacilityNPI)
    * Ele(input.id,'siteOfServiceSearchButton').waitFor().click().delay(5000)
    * Ele(span.txt,getauthcreationdata.FacilityTIN).waitFor().click().delay(5000)

    # validate the ui that it doesnt show any last UI updated data  
    * match value("input[id='ServiceRequest_ClinicalInfo_SiteofServicePhone']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticePhone
    * match value("input[id='ServiceRequest_ClinicalInfo_SiteofServiceFax']") == newgetsiteofservicepracticephonefaxdata.UISiteOfServicePracticeFax

    # Edit and re fill Phone details
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServicePhone').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServicePhone').clear()
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServicePhone').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServicePhone').input("4444477777")

    # Edit and refill fax details
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServiceFax').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServiceFax').clear()
    * Ele(button.id,'pencilIcon_ServiceRequest_ClinicalInfo_SiteofServiceFax').click().delay(3000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServiceFax').waitFor().input("8888833333")
    

@ignore @PPSOSOutpatientFacilityDiagnosticcenterManualform
Scenario: Select Site of Service as OutpatientFacility manual form validate and fill 

    # Select Site of Service as Diagnostic center and search select 
    * selectOption(select.partName,'siteOfService',"{}"+StaticSiteOfService)
    * delay(5000)
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenter').waitFor().input("Automation Outpatientcenter")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterTin').waitFor().input("999999999")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterNpi').waitFor().input("1010101010")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterAddress1').waitFor().input("Automation OutpatientCenter AddressLine1")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterAddress2').waitFor().input("Automation OutpatientCenter AddressLine2")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterCity').waitFor().input("Automation OutpatientCenter Facility City")
    * selectOption(select.partName,'OutpatientCenterState',"{}WA")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterCity').waitFor().input("Automation OutpatientCenter Facility City")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_OutpatientCenterZipcode').waitFor().input("63900")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServicePhone').waitFor().input("6666644444")
    * Ele(input.id,'ServiceRequest_ClinicalInfo_SiteofServiceFax').waitFor().input("3333388888")


@ignore @PPSearchAndSelectMember
Scenario: Search patient select the member

    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(PatientMemberID)
    * Ele(input.id,'searchPatient_button').waitFor().click()
    * Ele(tblCell.partTxt,PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click().delay(10000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)


@ignore @PPSearchAndSelectRealtimeMember
Scenario: Search patient select the member


    # Add Patient Information
    * Ele(input.id,'patientMemberId').scroll().waitFor().input(PatientMemberID).delay(3000)
    * Ele(input.id,'patientLastName').waitFor().input(LastName).delay(2000)
    * Ele(input.id,'patientFirstName').waitFor().input(FirstName).delay(2000)
    * Ele(input.id,'patientDOBmm').scroll().waitFor().input(MM.toString()).delay(2000)
    * Ele(input.id,'patientDOBdd').scroll().waitFor().input(DD.toString()).delay(2000) 
    * Ele(input.id,'patientDOByyyy').scroll().waitFor().input(YYYY.toString()).delay(2000)
    * Ele(input.id,'btnsearchPatient270').waitFor().click().delay(10000)
    * Ele(tblCell.partTxt,PatientMemberID).waitFor().click()
    * Ele(input.value,'Select Member').waitFor().click().delay(10000)
    * Ele(a.id,'Next').scroll().waitFor().click().delay(10000)