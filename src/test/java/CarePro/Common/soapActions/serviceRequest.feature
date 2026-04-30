@ignore @voidauthapi
Feature: Service request using soap actions

Background: initial setup
   
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')
    * url crmApiUrl
    
@voidAuthReqByName
Scenario: Void service request by authorization request name
    * def authReqName = authReqName
    * def body = read("classpath:CarePro/Common/resources/soapBody/CRM/VoidServiceRequestByAuthorizationRequestName.xml")
    * request body
    * soap action actionUrl + "VoidServiceRequestByAuthorizationRequestName"
    * status 200
    * print authReqName + " Sucessfully Voided via API: ", response
   
@VoidAuthWRTStatus
Scenario: Void service request by auth name as per its status 


    * def authReqName = authReqName
    * replace get_common_authReq_notification_status.REFNUM = authReqName
    * def authDetails = db.readRow(get_common_authReq_notification_status)
    * def IsNotificationPresent = 
    """
        function(){
            var authnotificationstatus = db.readRow(get_common_authReq_notification_status)
            return authnotificationstatus.NotificationGenerated == 1 ? authnotificationstatus : null
        }
    """
    * if(authDetails.statuscode != 725060008 ) retry(100,3000).waitUntil(IsNotificationPresent)
    * def body = read("classpath:CarePro/Common/resources/soapBody/CRM/VoidServiceRequestByAuthorizationRequestName.xml")
    * request body
    * soap action actionUrl + "VoidServiceRequestByAuthorizationRequestName"
    * status 200
    * print authReqName +  " Sucessfully Voided via API: ", response

@VoidRADAuth
Scenario: Void RAD Auth after RAD Document Generation 

    * def authReqName = authReqName
    * replace get_common_rad_auth_document_creation_status.REFNUM = authReqName
    * def authDetails = db.readRow(get_common_rad_auth_document_creation_status)
    * def IsRADDocumentPresent = 
    """
        function(){
            var authraddocumentstatus = db.readRow(get_common_rad_auth_document_creation_status)
            return authraddocumentstatus.RADDocumentGenerated == 1 ? authraddocumentstatus : null
        }
    """
    * if(authDetails.statuscode = 725060017 ) retry(100,3000).waitUntil(IsRADDocumentPresent)
    * def body = read("classpath:CarePro/Common/resources/soapBody/CRM/VoidServiceRequestByAuthorizationRequestName.xml")
    * request body
    * soap action actionUrl + "VoidServiceRequestByAuthorizationRequestName"
    * status 200
    * print authReqName +  " Sucessfully Voided via API: ", response




@VoidRefReqByID
Scenario: Void Referral request by Referral Request ID 

    * def ReferralRequestName = ReferralRequestName
    * def body = read("classpath:CarePro/Common/resources/soapBody/CRM/VoidReferralRequestByName.xml")
    * request body
    * soap action actionUrl + "VoidReferralRequestByName"
    * status 200
    * print ReferralRequestName + " Sucessfully Voided via API: ", response