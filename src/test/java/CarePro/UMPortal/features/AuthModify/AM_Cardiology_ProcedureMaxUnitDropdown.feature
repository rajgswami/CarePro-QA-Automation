@Cardiology @parallel=false
Feature: Cardiology: Modify & Update Procedure Max Unit Dropdown Value

Background: Initial set up before executing each scenario
* call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@UMPortal @CardiomodifyIC @TestRail-C6443856, @TestRail-C6443857, @TestRail-C6443858, @TestRail-C6443859
Scenario: Cardiology: Verify Procedure Max Unit dropdown value for Cardiology service and validate the modification of auth with updated max unit dropdown value

# Supply Data to the created scenario
* def getauthcreationdata = db.readRow(UMSQLData.get_um_cardiology_pendreview_countycare_auth_creation)
* print "Auth Creation Data: " + getauthcreationdata
    
# Defining after scenario for voiding auth post execution and failures
* def isVoid = karate.get('isVoid',1)
* if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

# Login to UM portal application
* call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}

# call General Information common feature to validate 
* karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMAuthCreationGeneralInformation',{ RequestActionType: getauthcreationdata.RequestActionType,IntakeChannel:getauthcreationdata.IntakeChannel , Specialty : getauthcreationdata.Specialty, PayerName: getauthcreationdata.PayerName ,   RequestPriority: getauthcreationdata.RequestPriority,   RequestByType: getauthcreationdata.ProviderRequest})

# call Requestingprovider common feature to validate 
*  karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMRequestingProviderPracticePhoneFaxDetails',{ ProviderName: getauthcreationdata.ProviderName,RequestingNetworkName: getauthcreationdata.NetworkName,PracticeName:getauthcreationdata.PracticeName , ProviderLastName : getauthcreationdata.ProviderLastName, SubmittedBy: getauthcreationdata.SubmittedBy , ProviderNPI: getauthcreationdata.ProviderNPI,   PrimaryContactTitle: getauthcreationdata.PrimaryContactTitle})

# Requesting Provider Performing the Procedure 
* Ele(input.partName,'IsPerformingProcedure').click().delay(3000)

# Select Place of Service
* selectOption(select.partName,'SiteOfServiceType',"{}"+getauthcreationdata.SiteOfService)

# Add Patient Information
* call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_NewRequestPage_Steps.feature@UMPatientDetails') {MemberId : #(getauthcreationdata.MemberId1), Feet : #(getauthcreationdata.Feet), Inches : #(getauthcreationdata.Inches), Lbs : #(getauthcreationdata.Lbs) }

# Add clinical Information like primary service and Dx Code
* Ele(input.partName,'PrimaryServiceCodeDesc').scroll().input(getauthcreationdata.PrimaryService1)
* Ele(li.partTxt,getauthcreationdata.PrimaryService1).waitFor().click()
* Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode1)
* Ele(li.partTxt,getauthcreationdata.DiagnosisCode1).waitFor().click()
    
# Clinical Q&A
* Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()

# Add clinical Information
* Ele(button.id,'findRegimensButton').waitFor().click()
* Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(3000)
* Ele(input.value,'b05ebe18-9382-eb11-a2e3-005056859d98').waitFor().scroll().click()
* Ele(input.value,'bb5ebe18-9382-eb11-a2e3-005056859d98').waitFor().scroll().click()
* Ele(input.value,'b55ebe18-9382-eb11-a2e3-005056859d98').waitFor().scroll().click()
* Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(8000)
     
# Select max units
* Ele(select.partId,'ServiceItem_Quantity').waitFor()
* selectOption(select.partId,'ServiceItem_Quantity',"{}"+getauthcreationdata.MaxUnitValueBefore)

# Enter Service Start date
* Ele(input.partClass,'serviceItemDatePicker').input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(5000)

# Add additional comment
* def additionalComment = randomAlphanumeric(100)
* Ele(textarea.partName,'AdditionalComments').scroll().input(additionalComment).delay(2000)
    
# Click on Next button and validate if any error popup appears and close the popup
* Ele(button.txt,'Next').click()
* delay(8000)
* optional("//span[text()='Warning']//following-sibling::button[@class='ui-dialog-titlebar-close']").click()
* delay(2000)

# Click on Submit button  
* call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthValidateSubmit_Steps.feature@UMAuthSubmitPendingReview'){ Specialty: #(getauthcreationdata.Specialty)}

# Click on Auth Request link and proceed to modify using the same IC user
* Ele(a.class,'authRequestLink').click().delay(20000)
* switchPage(appUrl +'determination/request/detail')
* retry(20, 2000).waitFor("//td[normalize-space()='"+getauthcreationdata.ProcedureCode1+"']/following-sibling::td[2]")
* def qtyBefore = text("//td[normalize-space()='"+getauthcreationdata.ProcedureCode1+"']/following-sibling::td[2]").trim()
* match qtyBefore == getauthcreationdata.MaxUnitValueBefore

# call auth modify action common feature 
* karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMRequestDetailPageAuthActionModify')

# Update max unit value from dropdown
* call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthModifyMaxUnitValueOfProcedureCode') {MaxUnitValueAfter: #(getauthcreationdata.MaxUnitValueAfter)}

# Save the modified auth
* karate.call('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_AuthModify_Steps.feature@UMAuthSaveModifiedAuth')

* retry(20, 2000).waitFor("//td[normalize-space()='"+getauthcreationdata.ProcedureCode1+"']/following-sibling::td[2]")
* def qtyAfter = text("//td[normalize-space()='"+getauthcreationdata.ProcedureCode1+"']/following-sibling::td[2]").trim()
* match qtyAfter == getauthcreationdata.MaxUnitValueAfter
* print "UM Cardiology Auth Modified and Validated Successfully"