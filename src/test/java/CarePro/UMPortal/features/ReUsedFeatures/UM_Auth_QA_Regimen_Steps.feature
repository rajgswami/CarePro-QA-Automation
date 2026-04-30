@parallel=false
Feature: UM Portal Auth Q&A's and Regimen Selection steps to re use

Background: Initial set up before executing each scenario
 
    * call read 'classpath:CarePro/globalLocators.json'
    * call read 'classpath:CarePro/UMPortal/locators.json'
    * call read('classpath:CarePro/Common/utility.feature')
    * call read 'classpath:CarePro/Common/CommonSQLQueries.json'


@ignore @UMDiagnosisDiseaseclassificationTreatement
Scenario: UM Auth Diagnosis, Disease classification, Treatment medication type and ECOG selection

    # Add clinical Information like Diagnosis code ECOG
    * Ele(input.partName,'DiagnosisCodeDesc').input(getauthcreationdata.DiagnosisCode).delay(3000)
    * Ele(li.partTxt,getauthcreationdata.DiagnosisCode).waitFor().click()
    * Ele(select.partName,'DiseaseClassification').select("{}"+getauthcreationdata.DiseaseClassification)
    * Ele(select.partName,'TreatmentMedicationType').select("{}"+getauthcreationdata.TreatmentType)
    * Ele(select.partName,'Ecog').select("{}"+getauthcreationdata.ECOG).delay(6000)


@ignore @UMOncologyQ&A
Scenario: UM Auth Q&A's 

    # Clinical Q&A
    * if(getauthcreationdata.QA1 != null) Ele(label.partTxt,getauthcreationdata.QA1).waitFor().click()
    * if(getauthcreationdata.QA2 != null) Ele(label.partTxt,getauthcreationdata.QA2).waitFor().click()
    * if(getauthcreationdata.QA3 != null) Ele(label.partTxt,getauthcreationdata.QA3).waitFor().click()
    * if(getauthcreationdata.QA4 != null) Ele(label.partTxt,getauthcreationdata.QA4).waitFor().click()  
    * if(getauthcreationdata.QA5 != null) Ele(label.partTxt,getauthcreationdata.QA5).waitFor().click()
    * if(getauthcreationdata.QA6 != null) Ele(label.partTxt,getauthcreationdata.QA6).waitFor().click()
    * if(getauthcreationdata.QA7 != null) Ele(label.partTxt,getauthcreationdata.QA7).waitFor().click()


@ignore @UMOncologyFindSelectUseRegimen
Scenario: UM Auth Find and Select Regimen & Set Purchase Type & Click Use this Regimen
 
    # Find Regimen
    * Ele(button.id,'findRegimensButton').waitFor().click().delay(15000)
    # Regimen Selection
    * Ele(tblCell.partTxt,getauthcreationdata.RegimenName).waitFor().click().delay(10000)
    * Ele(label.partTxt,getauthcreationdata.Medication1).waitFor().click().delay(2000)
    * Ele(label.partTxt,getauthcreationdata.Medication2).waitFor().click().delay(2000)
    * def allPurchaseTyp = Ele(select.class,'regimenMedPurchaseTypeSelect','locateAll')
    * allPurchaseTyp[0].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * allPurchaseTyp[1].waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(3000)
    * Ele(button.id,'btnUseThisRegimen').waitFor().click().delay(9000)


@ignore @UMOncologyFilldirectionsCyclesDosagetreatmentstartdate
Scenario: UM Auth Find and Select Regimen & Set Purchase Type & Click Use this Regimen
 
    # Service Item Cancer Treatment 1ST SET
    * def allDirectionsForUse = Ele(select.partName,'DirectionsForUse','locateAll')
    * def allDosageValue = Ele(input.partId,'ServiceItem_Dosage_Value','locateAll')
    * def allNumberOfCycles = Ele(select.partName,'NumberOfCycles','locateAll')
    * def allserviceItemDatePicker = Ele(input.partClass,'serviceItemDatePicker','locateAll')

    # Fill directions for use, dosage value, number of cycles and treatment start date
    * allDirectionsForUse[0].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allDirectionsForUse[1].waitFor().select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * allDosageValue[0].waitFor().input("1")
    * allDosageValue[1].waitFor().input("2")
    * allNumberOfCycles[0].waitFor().select("{}2")
    * allNumberOfCycles[1].waitFor().select("{}4")
    * allserviceItemDatePicker[0].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)
    * allserviceItemDatePicker[1].waitFor().input(dateTime.subtractDayCurrentDate(0) + Key.ENTER).delay(2000)


@ignore @UMSkipQA
Scenario: UM Auth Skip Q&A's

    # skip Q&A's and directly select custom selection supportive medication and fill details 
    * Ele(input.partName,'IsNoClinicalQnA').click().delay(15000)


@ignore @UMOncologyCustomSelectionSupportiveMedication
Scenario: UM Auth Custom Selection Supportive Medication and fill details
 
    # Custom Selection additional service item
    * Ele(input.id,'serviceItemSearchTerm').input(getauthcreationdata.ServiceItemCode)
    * Ele(input.id,'btnSearchServiceItem').waitFor().click().delay(5000)
    * Ele(span.txt,getauthcreationdata.ServiceItemText).waitFor().click().delay(9000)


@ignore @UMCustomTreatmentMedication
Scenario: UM Auth Custom Treatment Medication details filling
    # Custom Treatment Medication
    * Ele(select.partName,'TypeOfMedication').waitFor().select("{}"+getauthcreationdata.PurchaseType).delay(2000)
    * Ele(select.partName,'DirectionsForUse').select("{}"+getauthcreationdata.DirectionForUse).delay(2000)
    * Ele(input.partId,'ServiceItem_Dosage_Value').waitFor().input("1")
    * Ele(select.partName,'NumberOfCycles').waitFor().select("{}2")