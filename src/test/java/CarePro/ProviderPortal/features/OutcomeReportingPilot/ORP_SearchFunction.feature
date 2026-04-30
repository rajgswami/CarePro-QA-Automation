@PPOutcomeReportingPilot
Feature: Outcome reporting pilot provider and patient search

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPOutcomeReportingPilot @Develop
Scenario: Search for provider and patient to add notes to patient profile 

    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.OfficeManagerUserName), password: #(VAR.OfficeManagerPassword)}

    # Navigate to outcome reporting pilot 
    * Ele(a.txt,'Outcomes Reporting Pilot').waitFor().click().delay(3000)

    # Select Provider and enter member
    * selectOption(select.id,'providerSelect',"{}"+'Diaz, Ariel')
    * Ele(input.id,'patientMemberId').waitFor().input('EB01739957')
    * Ele(input.id,'searchPatient_button').click()
    * Ele(tblCell.partTxt,('EB01739957')).waitFor().click()
    * Ele(input.value,'Select Member').click().delay(3000)

    # Enter prostate registry information
    * Ele(a.id,'btnCreateProstateTestInfo').click().delay(3000)
    * Ele(input.id,'SurveillanceStartsOn').scroll().waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * Ele(input.id,'SurveillanceEndsOn').waitFor().input(dateTime.addDaysCurrentDate(31) + Key.ENTER).delay(2000)
    * Ele(input.id,'treatmentPlans_0__IsSurgery').click()
    
    # Enter PSA details
    * Ele(input.id,'testLines_0__TestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(4000)
    * Ele(input.id,'testLines_0__TestResult').scroll().click().delay(5000)
    * Ele(input.id,'testLines_0__NextTestDate').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(2000)

    # Enter DRE details
    * Ele(input.id,'testLines_1__TestDate').waitFor().scroll().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * selectOption(select.id,'testLines_1__TestResult',"{}"+'Normal')
    * Ele(input.id,'testLines_1__NextTestDate').waitFor().input(dateTime.addDaysCurrentDate(10) + Key.ENTER).delay(2000)

    # Enter Core Biopsies details
    * Ele(input.id,'testLines_3__TestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * Ele(input.id,'testLines_3__TestResult').scroll().input("5")
    * Ele(input.id,'testLines_3__NextTestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * Ele(input.id,'testLines_4__TestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * Ele(input.id,'testLines_4__TestResult').scroll().input("5")
    * Ele(input.id,'testLines_4__NextTestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * Ele(input.id,'testLines_5__TestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)
    * Ele(input.id,'testLines_5__TestResult').scroll().input("5")
    * Ele(input.id,'testLines_5__NextTestDate').waitFor().input(dateTime.addDaysCurrentDate(1) + Key.ENTER).delay(2000)

    # Submit information
    * Ele(a.id,'btnSaveExitProstateTestInfo').click.delay(2000)
    








    
    


    