@parallel=false
Feature: UM Portal Auth Modify Page steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'



@ignore @UMAuthModifySOSInformation
Scenario: Auth Modify page update sos details and validate after modify

    * switchPage(appUrl +'determination/request/detail')
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'modify').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Request/Modify')
    * selectOption(select.partName,'siteOfServiceAdminPicker',"{}Provider Office")
    * delay(5000)
    * selectOption(select.partName,'siteOfServiceAdminPicker',"{}"+SiteOfService)
    * delay(5000)
    * Ele(input.id,'facilityNameId').waitFor().input("Automation Modify SOS")
    * Ele(input.id,'oncoTin').waitFor().input("444444444")
    * Ele(input.id,'oncoNpi').waitFor().input("5757575757")
    * Ele(input.id,'oncoFacilityAddress1').waitFor().input("Auto Modify AddressLine1")
    * Ele(input.id,'oncoFacilityAddress2').waitFor().input("Auto Modify AddressLine2")
    * Ele(input.id,'oncoFacilityCity').waitFor().input("Auto Modify City")
    * selectOption(select.id,'oncoFacilityState',"{}AK")
    * Ele(input.id,'oncoFacilityZip').waitFor().input("33333")
    * Ele(input.id,'SiteOfServicePhone').waitFor().input("6767676767")
    * Ele(input.id,'SiteOfServiceFax').waitFor().input("7676767676").delay(3000)
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(2000)
    * Ele(button.txt,'Submit').waitFor().click().delay(20000)
    * Ele(button.txt,'Ok').waitFor().click().delay(9000)

    # Validate site of service details after submission
    * if(!Ele(span.txt,'Automation Modify SOS' ,"isExists")) karate.fail("SOS Facility Name not displayed after modify")
    * if(!Ele(span.txt,'444444444' ,"isExists")) karate.fail("SOS TIN not displayed after modify")
    * if(!Ele(span.txt,'5757575757' ,"isExists")) karate.fail("SOS NPI not displayed after modify")
    * if(!Ele(span.txt,'Auto Modify AddressLine1' ,"isExists")) karate.fail("SOS Address1 not displayed after modify")
    * if(!Ele(span.txt,'Auto Modify AddressLine2' ,"isExists")) karate.fail("SOS Address2 not displayed after modify")
    * if(!Ele(span.txt,'Auto Modify City' ,"isExists")) karate.fail("SOS City Name not displayed after modify")
    * if(!Ele(span.txt,'AK' ,"isExists")) karate.fail("SOS State Name not displayed after modify")
    * if(!Ele(span.txt,'33333' ,"isExists")) karate.fail("SOS Zipcode not displayed after modify")
    * if(!Ele(span.txt,'6767676767' ,"isExists")) karate.fail("SOS Facility Phone not displayed after modify")
    * if(!Ele(span.txt,'7676767676' ,"isExists")) karate.fail("SOS Facility Fax not displayed after modify")


@ignore @UMRequestDetailPageAuthActionModify 
Scenario: got to request detail page and perform action modify 

    # Remove the PCP County Field from Auth Request Page
    * switchPage(appUrl +'determination/request/detail')
    * if(Ele(span.txt,'county : ','isExists')) karate.fail("County Field is displayed on Auth Request Page")
    * delay(500)
    * Ele(button.txt,'ACTION').waitFor().click()
    * Ele(a.actionname,'modify').waitFor().click().delay(20000)
    * switchPage(appUrl +'Determination/Request/Modify')



@ignore @UMAuthModifyRequestingProviderPhoneFaxDetails
Scenario: Auth Modify page update requesting provider phone fax details
    
    # Modify Practice Phone & Fax 
    * Ele(button.id,'pencilIcon_RequestingProviderPracticePhone').waitFor().click()
    * Ele(input.id,'ServiceRequest_PracticePhone').clear().input("2121").delay(2000)
    * if(!Ele(div.txt,'Phone Number must have 10 digits.',"isExists")) karate.fail("RequestingProvider Practice Phone Validation Message Not Displayed")
    * Ele(button.id,'pencilIcon_RequestingProviderPracticePhone').waitFor().click()
    * Ele(input.id,'ServiceRequest_PracticePhone').clear().input("6565656565").delay(2000)
    * Ele(button.id,'pencilIcon_RequestingProviderPracticeFax').waitFor().click()
    * Ele(input.id,'ServiceRequest_PracticeFax').clear().input("3131").delay(2000)
    * if(!Ele(div.txt,'Fax Number must have 10 digits.',"isExists")) karate.fail("RequestingProvider Practice Fax Validation Message Not Displayed")
    * Ele(button.id,'pencilIcon_RequestingProviderPracticeFax').waitFor().click()
    * Ele(input.id,'ServiceRequest_PracticeFax').clear().input("7878787878").delay(2000)

    # Modify Submitted By Phone & Fax 
    * Ele(button.id,'pencilIcon_RequestingProviderSubmittedByPhone').waitFor().click()
    * Ele(input.id,'ServiceRequest_SubmittedByPhone').clear().input("7777").delay(2000)
    * if(!Ele(div.txt,'Phone Number must have 10 digits.',"isExists")) karate.fail("SubmittedBy Phone Validation Message Not Displayed")
    * Ele(button.id,'pencilIcon_RequestingProviderSubmittedByPhone').waitFor().click()
    * Ele(input.id,'ServiceRequest_SubmittedByPhone').clear().input("7676767676").delay(2000)
    * Ele(button.id,'pencilIcon_RequestingProviderSubmittedByFax').waitFor().click()
    * Ele(input.id,'ServiceRequest_SubmittedByFax').clear().input("9090").delay(2000)
    * if(!Ele(div.txt,'Fax Number must have 10 digits.',"isExists")) karate.fail("SubmittedBY Fax Validation Message Not Displayed")
    * Ele(button.id,'pencilIcon_RequestingProviderSubmittedByFax').waitFor().click()
    * Ele(input.id,'ServiceRequest_SubmittedByFax').clear().input("9595959595").delay(2000)


@ignore @UMAuthModifyServicingProviderPhoneFaxDetails
Scenario: Auth Modify page update servicing provider phone fax details
    
    # Modify servicing provider Phone & Fax 
    * Ele(button.id,'pencilIcon_ServiceProviderPracticePhone').waitFor().click()
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticePhone').clear().input("9090").delay(2000)
    * if(!Ele(div.txt,'Phone Number must have 10 digits.',"isExists")) karate.fail("ServicingProvider Practice Phone Validation Message Not Displayed")
    * Ele(button.id,'pencilIcon_ServiceProviderPracticePhone').waitFor().click()
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticePhone').clear().input("9898989898").delay(2000)
    * Ele(button.id,'pencilIcon_ServiceProviderPracticeFax').waitFor().click()
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticeFax').clear().input("4848").delay(2000)
    * if(!Ele(div.txt,'Fax Number must have 10 digits.',"isExists")) karate.fail("ServicingProvider Practice Fax Validation Message Not Displayed")
    * Ele(button.id,'pencilIcon_ServiceProviderPracticeFax').waitFor().click()
    * Ele(input.id,'ServiceRequest_ServiceProviderPracticeFax').clear().input("4848484848").delay(2000)


@ignore @UMAuthModifyServicingProviderPhoneFaxwhenservicingequalspracticing
Scenario: Auth Modify page validate servicing provider phone fax details when requesting = servicing

    * match enabled("#pencilIcon_ServiceProviderPracticePhone") == false
    * match enabled("#pencilIcon_ServiceProviderPracticeFax")   == false

@ignore @UMAuthModifyServiceDateReasonDetails
Scenario: Auth Modify page validate servicing provider phone fax details when requesting = servicing

    # Enter Service Start date
    * Ele(input.id,'tsd').waitFor().clear()
    * Ele(input.id,'tsd').input(dateTime.addDaysCurrentDate(2) + Key.ENTER)
    * Ele(select.name,'IsPatientInOffice').waitFor().select("{}Yes")
    * Ele(select.name,'AUCScore').waitFor().select("{}3")
    * Ele(select.name,'siteOfServiceAdminPicker').waitFor().select("{}Provider Office").delay(2000)

    # Edit Reason Details
    * Ele(button.txt,'Enter Reason To Edit').click()
    * Ele(input.id,'df339092-808a-ed11-a301-005056859d98').waitFor().click()
    * Ele(input.id,'SubmitApprove').scroll().click().delay(2000)

@ignore @UMAuthModifyEditQADiagnosisReasoncode
Scenario: Auth Modify page Q&ADiagnosisReasoncode

    * Ele(input.id,'primaryDiagnosisSearchTerm').waitFor().scroll().click().input("R54").delay(2000)
    * Ele(input.id,'searchPrimaryDiagnosis_button').waitFor().click().delay(2000)
    * Ele(div.txt,'R54 - AGE-RELATED PHYSICAL DEBILITY').waitFor().click()
    * Ele(input.id,'btnCancelPrimary').waitFor().click().delay(2000)
    * Ele(input.id,'primaryDiagnosisSearchTerm').waitFor().scroll().click().input("R54")
    * Ele(input.id,'searchPrimaryDiagnosis_button').waitFor().click().delay(2000)
    * Ele(div.txt,'R54 - AGE-RELATED PHYSICAL DEBILITY').waitFor().click()
    * Ele(input.id,'btnSelectPrimary').waitFor().click()
    * if(!Ele(span.txt,'R54 - AGE-RELATED PHYSICAL DEBILITY',"isExists")) karate.fail("Searched Diagnosis not updated after search")

    * Ele(button.id,'btnEditQA').waitFor().click().delay(8000)
    * switchPage(appUrl +'Determination/DssQandARegimen/ShowQandA')
    * Ele(span.class,'slider round').waitFor().click()
    * Ele(label.txt,'Symptom(s) and or abnormal CV finding(s)').waitFor().click()
    * selectOption(select.class,'dssReasonDropdown',"{}Clinical Notes")
    * Ele(a.id,'Next').waitFor().click().delay(3000)
    * Ele(a.id,'portalDssSave').waitFor().click().delay(8000)
    * switchPage(appUrl +'Determination/Request/Modify')
    * if(!Ele(span.id,'dssSelectedDiagnosisCode',"isExists")) karate.fail("New diagnosis code after edit not displayed")
    * if(!Ele(span.txt,'Symptom(s) and or abnormal CV finding(s)',"isExists")) karate.fail("New clicnical q&a symptoms not displayed")

    * Ele(button.txt,'Change Reason').waitFor().scroll().click().delay(5000)
    * Ele(label.txt,'Missing CPT/Medication codes').waitFor().click().delay(3000)
    # * Ele(label.txt,'Phone Number from CTR').waitFor().scroll().click().delay(3000)
    # * selectOption(span.class,'nchSelectSpan',"{}Left Message with Clinician")
       
    # Add additional comment
    * def additionalComment = randomAlphanumeric(25)
    * Ele(textarea.id,'commentSectionId').scroll().input(additionalComment)
    * Ele(input.value,'CONTINUE').waitFor().click().delay(3000)
    * if(!Ele(span.txt,'Modifications are unrestricted',"isExists")) karate.fail("Modifications are unrestricted label not displayed")

@ignore @UMAuthModifyMaxUnitValueOfProcedureCode
Scenario: Auth Modify page update max unit value of procedure code and validate after modify

    # Select max units
    * Ele(select.class,'siQty').waitFor().scroll()
    * selectOption(select.class,'siQty',"{}"+MaxUnitValueAfter)
    * delay(3000)

@ignore @UMAuthSaveModifiedAuth
Scenario: Save the modified auth by clicking on SAVE & CLOSE button
    * Ele(input.id,'SubmitAuth').waitFor().scroll().click().delay(2000)
    * Ele(button.txt,'Submit').waitFor().click().delay(30000)
    * if(Ele(span.partTxt,'is not allowed.',"isExists")) karate.fail("Auth modification failed with provider is not allowed message")
    * Ele(button.txt,'Ok').waitFor().click().delay(10000)
    * switchPage(appUrl +'Determination/Request/Detail')