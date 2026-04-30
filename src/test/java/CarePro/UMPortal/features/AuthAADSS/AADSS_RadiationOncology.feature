@devlop @parallel=false @UMAuthCreation
Feature: Create New Auth Requests with AADSS Radiation Oncology Pathway

Background: Initial set up before executing each scenario
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@UMAADSSRadOncValidation
Scenario: Create New Request with AADSS Pathway Selected for Radiation Oncology
    # Define after scenario for deleting auth in case of failure and post execution
    * def isVoid = karate.get('isVoid',1)
    * if(isVoid) karate.configure('afterScenario',function(){if(refNumber != null ) karate.call('classpath:CarePro/Common/soapActions/serviceRequest.feature@voidAuthReqByName',{authReqName : refNumber})})

 
    # Create New Radiation Oncology Request 
    * call read('classpath:CarePro/UMPortal/features/AuthCreation/AC_RadiationOncology.feature@RadOncPendreview') {isVoid: 0}
    * def authStatus = text(tag.strong).trim()

    # Verify AADSS Pathway selected goes for pending review
    * Ele(a.class,'authRequestLink').waitFor().click()
    * delay(5000)
    * switchPage('determination/request/detail')
    * if(authStatus == "APPROVED") karate.log("Activity type 'Approve' subject message is displayed as expected like: " + Ele(td.partTxt,'Approval by AADSS',"getText"))
    # Validate AADSS Auth Status Message from DB
    # Validate AADSS Auth Status for Approved or Pending Review. Failed tests if error message is displayed
    * replace get_AADSS_auth_status_message.AUTHNUM = refNumber
    * def getAuthStatusMsg = db.readRows(get_AADSS_auth_status_message)
    # If error message by AADSS, fail the test
    * def isError = karate.match('getAuthStatusMsg[*].carepro_Message contains any "There was an error while calling AADSS"').pass
    * if(isError) karate.fail("Error in AADSS Auth Status Message: " + getAuthStatusMsg[0].carepro_Message)
    # If AADSS Auth Status is Approved, log the message
    * def isApproved = karate.match('getAuthStatusMsg[*].carepro_Message contains any "MedicationRequestFinalized : AADSS Auto Approved"').pass
    * if(isApproved) karate.log("AADSS Auth Status Message is displayed as expected: " + getAuthStatusMsg[0].carepro_Message)
    # If AADSS Auth Status is Pending Review, log the message
    * def isPendingReview = karate.match('getAuthStatusMsg[*].carepro_Message contains any "AADSS was unable to approve this Auth"').pass
    * if(isPendingReview) karate.log("AADSS Auth Status Message is displayed as expected: " + getAuthStatusMsg[0].carepro_Message)
    * print "UM RadiationOncology AADSS Auth Status Message: " + getAuthStatusMsg[0].carepro_Message