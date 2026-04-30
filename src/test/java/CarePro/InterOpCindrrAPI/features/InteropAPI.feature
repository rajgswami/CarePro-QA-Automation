Feature: Interop - Verification of Documentation in PAS Create Workflow

Background:
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    * call read('classpath:CarePro/karate-config.js')
    * call read 'classpath:CarePro/InterOpCindrrAPI/APISQLQueries.json'
    * url interOpPasClaim
    * configure ssl = { trustAll: true }



@TestRail:C6488983
Scenario:: Verify PAS Create Document Validation API for Cardiology Auth Request.
    # Defining after sceanrio for voiding auth post execution and failures
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@VoidAuthWRTStatus',{authReqName : refNumber})})
    # Invoke API request payload and perform response validation
    * path '/PAS/Claim'
    * def payload = read('classpath:CarePro/InterOpCindrrAPI/TestDataPayloads/PasCreateDocumentValidation.json')
    * request payload
    * method post
    * print "response status is "+ responseStatus
    * match responseStatus == 200
    # API response validation and extracting authId and status from the response
    * def authId =  karate.jsonPath(response, "$.authId")
    * print "AuthId created in PAS is: " + authId
    * def status =  karate.jsonPath(response, "$.status")
    * print "Status created in PAS is: " + status
    * match status == "Complete"
    # Get the auth request details from DB using authId and print the response
    * def DbQuery = get_auth_ar_details.replace("<AUTH_ID>", authId)
    * def dbResponse = db.readRow(DbQuery)
    * def refNumber = dbResponse.ar
    * print "Reference number for the created auth request in DB is: ", refNumber
    # Login to UM Portal again with FLR User
    * call read('classpath:CarePro/Common/login.feature') {UserName: #(VAR.intakeUMUser), password: #(VAR.intakeUMPassword)}
    # Search for auth request id created by IC user 
    * call read('classpath:CarePro/UMPortal/features/ReUsedFeatures/UM_SearchAuthViaAuthNum.feature@UMSearchAuthViaAuthNumber') {AuthNumber : #(refNumber)}
    # Verify Documents attached to Auth request on UI
    * switchPage("https://qa-my.newcenturyhealth.com/determination/request")
    * Ele(a.partTxt,'Recent Cardiac Catheterization report.pdf').waitFor()
    * def isAuthDocName1 = Ele(a.partTxt,'Recent Cardiac Catheterization report.pdf',"isExists")
    * if(!isAuthDocName1) karate.fail("Auth document is not displayed in the UI")
    * def DocName1 = Ele(a.partTxt,'Recent Cardiac Catheterization report.pdf').getText()
    * print "Document name displayed in the UI is: "+ DocName1
    * match DocName1 contains "Recent Cardiac"
    * print "Document matched successfully in the UI"
    * def isAuthDocName2 = Ele(a.partTxt,'Recent Cardiac Catheterization report.pdf',"isExists")
    * if(!isAuthDocName2) karate.fail("Auth document is not displayed in the UI")
    * def DocName2 = Ele(a.partTxt,'Lipid Panel.pdf').getText()
    * print "Document name displayed in the UI is: "+ DocName2
    * match DocName2 contains "Lipid Panel"
    * print "Document matched successfully in the UI"
    * print "***Working Fine***"

    
  



