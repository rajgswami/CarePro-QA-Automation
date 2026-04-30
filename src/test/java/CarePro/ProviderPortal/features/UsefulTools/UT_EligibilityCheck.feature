@ProviderPortal @PPEligibilityCheck
Feature: Useful Tools Eligibility Check Page Validation

Background: Initial set up before executing each scenario
    
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@PPEligibilityCheck
Scenario Outline: Check Active and Inactive Member Eligibility for all specialties - <UserType>

    # Dynamic Data is getting designed for second phase
    
    # Login to Provider portal application
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(<UserName>), password: #(<PassWord>)}
          
    # Post login navigate to Eligibility check page
    * Ele(a.txt, 'Useful Tools').waitFor().click()
    * Ele(a.txt,'Eligibility Check').waitFor().click()
        
    # Check Active Member Eligibility for Oncology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}HUMANA ILLINOIS")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Oncology")
    * delay(5000)
      
    # UI Form Validation 
    # * if(!Ele(span.txt,'Eligibility Check',"isExists")) karate.fail("Eligibility Check Page Label Not Found")
    # * if(!Ele(div.txt,'Patient Search',"isExists")) karate.fail("Patient Search Label Not Found")
    # * if(!Ele(div.txt,'- OR -',"isExists")) karate.fail("- OR - Label Not Found")
    # * if(!Ele(div.txt,'*Network:',"isExists")) karate.fail("Network Label Not Found")
    # * if(!Ele(div.txt,'*Specialty:',"isExists")) karate.fail("Specialty Label Not Found")
    # * if(!Ele(label.txt,'Member ID:',"isExists")) karate.fail("Member ID Label Not Found")
    # * if(!Ele(label.txt,'First Name:',"isExists")) karate.fail("First Name Label Not Found")
    # * if(!Ele(label.txt,'Last Name:',"isExists")) karate.fail("Last Name Label Not Found")
    # * if(!Ele(label.txt,'Date of Birth:',"isExists")) karate.fail("Date of Birth Label Not Found")

    # Fill Member Details
    * Ele(input.id,'FirstName').input("R dona").delay(3000)
    * Ele(input.id,'LastName').input("Markham harris").delay(3000)
    * Ele(input.id,'Month').input("11").delay(3000)
    * Ele(input.id,'Day').input("25").delay(3000)
    * Ele(input.id,'Year').input("1973").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'5A15326468').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') contains 'Member is currently eligible'

    # Clear the search result and do member search and fill memberid to validate 
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("5A15326468").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'5A15326468').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') contains 'Member is currently eligible'

    # Check Service Due / Inactive Member Eligibility for Oncology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}CAREPLUS RISK FLORIDA")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Oncology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("E joy").delay(3000)
    * Ele(input.id,'LastName').input("Wykstra").delay(3000)
    * Ele(input.id,'Month').input("06").delay(3000)
    * Ele(input.id,'Day').input("04").delay(3000)
    * Ele(input.id,'Year').input("1947").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'E111749529').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'

    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("E111749529").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'E111749529').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
   
    # Check Active Member Eligibility for Cardiology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}CAREPLUS RISK CARDIO FL SOUTH IPA")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Cardiology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("Giuiliana").delay(3000)
    * Ele(input.id,'LastName').input("Grudetski").delay(3000)
    * Ele(input.id,'Month').input("10").delay(3000)
    * Ele(input.id,'Day').input("13").delay(3000)
    * Ele(input.id,'Year').input("1938").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'5301742512').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') contains 'Member is currently eligible'
   
    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("5301742512").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'5301742512').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') contains 'Member is currently eligible'
   
    # Check Service Due / Inactive Member Eligibility for Cardiology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}HEALTHSUN FLORIDA")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Cardiology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("RXBE").delay(3000)
    * Ele(input.id,'LastName').input("NEZAP").delay(3000)
    * Ele(input.id,'Month').input("8").delay(3000)
    * Ele(input.id,'Day').input("4").delay(3000)
    * Ele(input.id,'Year').input("1947").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'TF246775').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
  
    # Clear the search result and do member search
    * Ele(button.id, 'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("TF246775").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'TF246775').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
      
    # Check Active Member Eligibility for Radiation Oncology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}AETNA RISK FLORIDA")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Radiation Oncology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("Franelia").delay(3000)
    * Ele(input.id,'LastName').input("Marchwicz").delay(3000)
    * Ele(input.id,'Month').input("08").delay(3000)
    * Ele(input.id,'Day').input("08").delay(3000)
    * Ele(input.id,'Year').input("1951").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'8603475178').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') == 'Member is currently eligible'
    
    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("8603475178").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'8603475178').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') == 'Member is currently eligible'
    
    # Check Service Due / Inactive Member Eligibility for Radiation Oncology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}CONNECTICARE CONNECTICUT")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Radiation Oncology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("Xaimile").delay(3000)
    * Ele(input.id,'LastName').input("Bendio").delay(3000)
    * Ele(input.id,'Month').input("11").delay(3000)
    * Ele(input.id,'Day').input("3").delay(3000)
    * Ele(input.id,'Year').input("1988").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'8D15686319').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
   
    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("8D15686319").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'8D15686319').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
     
    # Check Active Member Eligibility for Imaging Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}COUNTYCARE ILLINOIS")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Imaging")
    * delay(3000)
    * Ele(input.id,'FirstName').input("UAAZ").delay(3000)
    * Ele(input.id,'LastName').input("ZWUYBI").delay(3000)
    * Ele(input.id,'Month').input("06").delay(3000)
    * Ele(input.id,'Day').input("05").delay(3000)
    * Ele(input.id,'Year').input("1981").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'605818537').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') == 'Member is currently eligible'
   
    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("605818537").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'605818537').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') == 'Member is currently eligible'
   
    # Check Service Due / Inactive Member Eligibility for Imaging Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}COUNTYCARE ILLINOIS")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Imaging")
    * delay(3000)
    * Ele(input.id,'FirstName').input("OZEYQA").delay(3000)
    * Ele(input.id,'LastName').input("PUZZ").delay(3000)
    * Ele(input.id,'Month').input("5").delay(3000)
    * Ele(input.id,'Day').input("2").delay(3000)
    * Ele(input.id,'Year').input("1985").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'782155753').waitFor().scroll().click().delay(5000) 
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
  
    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("782155753").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'782155753').waitFor().scroll().click().delay(5000) 
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
       
    # Check Active Member Eligibility for Surgical Oncology Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}HUMANA ARIZONA")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Surgical Oncology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("N.k").delay(3000)
    * Ele(input.id,'LastName').input("Dilbert atanac").delay(3000)
    * Ele(input.id,'Month').input("10").delay(3000)
    * Ele(input.id,'Day').input("27").delay(3000)
    * Ele(input.id,'Year').input("1957").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'6D16851897').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') == 'Member is currently eligible'

    # Clear the search result and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("6D16851897").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'6D16851897').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'divHasPharamacyBenifits','getText') == 'Member is currently eligible'
  
    # Check Service Due / Inactive Member Eligibility for Imaging Specialty using Name and DOB
    * selectOption(select.id,'networkSelect',"{}HUMANA ILLINOIS")
    * delay(5000)
    * selectOption(select.id,'specialtySelect',"{}Surgical Oncology")
    * delay(3000)
    * Ele(input.id,'FirstName').input("T adair").delay(3000)
    * Ele(input.id,'LastName').input("Mabius").delay(3000)
    * Ele(input.id,'Month').input("9").delay(3000)
    * Ele(input.id,'Day').input("6").delay(3000)
    * Ele(input.id,'Year').input("1998").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'1C10764699').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
   
    # Clear the search result and do member search and do member search
    * Ele(button.id,'cancelSearchButton').click().delay(3000)
    * Ele(input.id,'MemberId').input("1C10764699").delay(3000)
    * Ele(button.id,'searchPatientButton').click().delay(5000)
    * Ele(td.txt,'1C10764699').waitFor().scroll().click().delay(5000)
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'This member has been identified as either having inactive coverage and/or their coverage does not fall under Evolent'    
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'prior authorization review scope. Please refer to the member'
    * match Ele(div.id,'selectedPatientWrapper','getText') contains 'insurance card for health plan contact information to determine coverage and prior authorization requirements'
    * Ele(button.id,'cancelSearchButton').click()
    * print "PP Useful Tools Eligibility Check Page Validation Done for " + <UserType>


    # In Scenario Outline concept example values becomes the iteration inputs for the loop        
    Examples:
    |UserName                    |PassWord                    |UserType               |
    |VAR.OfficeManagerUserName   |VAR.OfficeManagerPassword   |"Office Manager User"  |
    |VAR.ProviderUserName        |VAR.ProviderPassword        |"Provider User"        |
    |VAR.PCPProviderUserName     |VAR.PCPProviderPassword     |"PCP Provider User"    |
   