@ConfigCheck
Feature: Config Check for Newly Implemented Payers/Networks

Background: Set Background and Supply Data to the created scenario
   
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')

@NoTouch @ValidMedSSConfigCheck
Scenario: Medication-related supported scope data validation for recently implemented payers/networks

    # Oncology/Cardiology supported configs involving medications
    * def medSSDataValidationQuery = "SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, ss.carepro_supportedscopeid AS supportedscope_id, ss.carepro_name AS supportedscope_name, COALESCE(ss.createdon, ss.modifiedon) AS MostRecentDate FROM dbo.carepro_supportedscope AS ss JOIN dbo.carepro_payer AS p ON ss.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON ss.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(ss.createdon, ss.modifiedon) >= DATEADD(month, -1, GETDATE()) AND ss.carepro_EffectiveFrom <= DATEADD(month, 1, GETDATE()) AND ss.carepro_EffectiveTo > GETDATE() AND ss.carepro_ICDScope <> '725060000' AND ss.carepro_MedicationScope <> '725060000' AND s.carepro_name in ('Oncology','Cardiology') AND NOT EXISTS (SELECT 1 FROM carepro_supportedscopemedication ssm WHERE ssm.carepro_SupportedScopeId = ss.carepro_supportedscopeId) UNION ALL SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, ss.carepro_supportedscopeid AS supportedscope_id, ss.carepro_name AS supportedscope_name, COALESCE(ss.createdon, ss.modifiedon) AS MostRecentDate FROM dbo.carepro_supportedscope AS ss WITH (NOLOCK) JOIN dbo.carepro_payer AS p ON ss.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON ss.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(ss.createdon, ss.modifiedon) >= DATEADD(month, -1, GETDATE()) AND ss.carepro_EffectiveFrom >= DATEADD(month, -1, GETDATE()) AND ss.carepro_EffectiveTo > GETDATE() AND ss.carepro_ICDScope <> '725060000' AND ss.carepro_MedicationScope <> '725060000' AND s.carepro_name in ('Oncology','Cardiology') AND NOT EXISTS (SELECT 1 FROM carepro_icdeffective ie WHERE ie.carepro_SupportedScopeId = ss.carepro_supportedscopeId)"

    # Fetch rows from Sql
    * def medSSConfigData = db.readRows(medSSDataValidationQuery)

    # Print config id's if values are missing
    * print 'Recently Added/Modified Implementation Medication Related Supported Scopes With Missing Values'
    * print medSSConfigData
    * match medSSConfigData == []

@NoTouch @ValidProcSSConfigCheck
Scenario: Procedure-related supported scope data validation for recently implemented payers/networks

    # Radiation Oncology/Surgical Oncology/Cardiology supported configs involving procedures
    * def procSSDataValidationQuery = "SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, ss.carepro_supportedscopeid AS supportedscope_id, ss.carepro_name AS supportedscope_name, COALESCE(ss.createdon, ss.modifiedon) AS MostRecentDate FROM dbo.carepro_supportedscope AS ss JOIN dbo.carepro_payer AS p ON ss.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON ss.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(ss.createdon, ss.modifiedon) >= DATEADD(month, -1, GETDATE()) AND ss.carepro_EffectiveFrom >= DATEADD(month, -1, GETDATE()) AND ss.carepro_EffectiveTo > GETDATE() AND ss.carepro_ICDScope <> '725060000' AND ss.carepro_ProcedureScope <> '725060000' AND s.carepro_name in ('Radiation Oncology','Surgical Oncology', 'Cardiology') AND NOT EXISTS (SELECT 1 FROM carepro_supportedscopeprocedure ssp WHERE ssp.carepro_SupportedScopeId = ss.carepro_supportedscopeId) UNION ALL SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, ss.carepro_supportedscopeid AS supportedscope_id, ss.carepro_name AS supportedscope_name, COALESCE(ss.createdon, ss.modifiedon) AS MostRecentDate FROM dbo.carepro_supportedscope AS ss WITH (NOLOCK) JOIN dbo.carepro_payer AS p ON ss.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON ss.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(ss.createdon, ss.modifiedon) >= DATEADD(month, -1, GETDATE()) AND ss.carepro_EffectiveFrom <= DATEADD(month, 1, GETDATE()) AND ss.carepro_EffectiveTo > GETDATE() AND ss.carepro_ICDScope <> '725060000' AND ss.carepro_ProcedureScope <> '725060000' AND s.carepro_name in ('Radiation Oncology','Surgical Oncology', 'Cardiology') AND NOT EXISTS (SELECT 1 FROM carepro_icdeffective ie WHERE ie.carepro_SupportedScopeId = ss.carepro_supportedscopeId)"

    # Fetch rows from Sql
    * def procSSConfigData = db.readRows(procSSDataValidationQuery)

    # Print config id's if values are missing
    * print 'Recently Added/Modified Implementation Procedure Related Supported Scopes With Missing Values'
    * print procSSConfigData
    * match procSSConfigData == []

@NoTouch @ValidWFCConfigCheck
Scenario: Workflow config data validation for recently implemented payers/networks
    # Workflow configs
    * def wfcDataValidationQuery = "SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, wfc.carepro_workflowconfigid AS workflowconfig_id, wfc.carepro_name, COALESCE(wfc.createdon, wfc.modifiedon) AS MostRecentDate FROM dbo.carepro_workflowconfig AS wfc JOIN dbo.carepro_workflowconfigpayer AS wfcp ON wfc.carepro_workflowconfigId = wfcp.carepro_WorkflowConfigId JOIN dbo.carepro_workflowconfigspecialty AS wfcs ON wfcs.carepro_WorkflowConfigId = wfc.carepro_workflowconfigId JOIN dbo.carepro_payer AS p ON wfcp.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON wfcs.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(wfc.createdon, wfc.modifiedon) >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveFrom < DATEADD(month, 1, GETDATE()) AND wfc.carepro_EffectiveTo > GETDATE() AND wfc.carepro_RequestAccessType = '725060000' AND NOT EXISTS (SELECT 1 FROM dbo.carepro_duplicatelogic dl WHERE dl.carepro_WorkflowConfigId = wfc.carepro_WorkflowConfigId) UNION ALL SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, wfc.carepro_workflowconfigid AS workflowconfig_id, wfc.carepro_name, COALESCE(wfc.createdon, wfc.modifiedon) AS MostRecentDate FROM dbo.carepro_workflowconfig AS wfc JOIN dbo.carepro_workflowconfigpayer AS wfcp ON wfc.carepro_workflowconfigId = wfcp.carepro_WorkflowConfigId JOIN dbo.carepro_workflowconfigspecialty AS wfcs ON wfcs.carepro_WorkflowConfigId = wfc.carepro_workflowconfigId JOIN dbo.carepro_payer AS p ON wfcp.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON wfcs.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(wfc.createdon, wfc.modifiedon) >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveFrom >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveTo > GETDATE() AND wfc.carepro_RequestAccessType = '725060000' AND NOT EXISTS (SELECT 1 FROM dbo.carepro_availablepurchasetype apt WHERE apt.carepro_WorkflowConfigId = wfc.carepro_WorkflowConfigId) UNION ALL SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, wfc.carepro_workflowconfigid AS workflowconfig_id, wfc.carepro_name, COALESCE(wfc.createdon, wfc.modifiedon) AS MostRecentDate FROM dbo.carepro_workflowconfig AS wfc JOIN dbo.carepro_workflowconfigpayer AS wfcp ON wfc.carepro_workflowconfigId = wfcp.carepro_WorkflowConfigId JOIN dbo.carepro_workflowconfigspecialty AS wfcs ON wfcs.carepro_WorkflowConfigId = wfc.carepro_workflowconfigId JOIN dbo.carepro_payer AS p ON wfcp.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON wfcs.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(wfc.createdon, wfc.modifiedon) >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveFrom >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveTo > GETDATE() AND wfc.carepro_RequestAccessType = '725060000' AND NOT EXISTS (SELECT 1 FROM dbo.carepro_workflowconfigattribute wfca WHERE wfca.carepro_WorkflowConfigId = wfc.carepro_WorkflowConfigId) UNION ALL SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, wfc.carepro_workflowconfigid AS workflowconfig_id, wfc.carepro_name, COALESCE(wfc.createdon, wfc.modifiedon) AS MostRecentDate FROM dbo.carepro_workflowconfig AS wfc JOIN dbo.carepro_workflowconfigpayer AS wfcp ON wfc.carepro_workflowconfigId = wfcp.carepro_WorkflowConfigId JOIN dbo.carepro_workflowconfigspecialty AS wfcs ON wfcs.carepro_WorkflowConfigId = wfc.carepro_workflowconfigId JOIN dbo.carepro_payer AS p ON wfcp.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON wfcs.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(wfc.createdon, wfc.modifiedon) >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveFrom >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveTo > GETDATE() AND wfc.carepro_RequestAccessType = '725060000' AND NOT EXISTS (SELECT 1 FROM dbo.carepro_businessrulegroup brg WHERE brg.carepro_WorkflowConfigId = wfc.carepro_WorkflowConfigId) UNION ALL SELECT DISTINCT p.carepro_name AS Payer, s.carepro_name As Specialty, wfc.carepro_workflowconfigid AS workflowconfig_id, wfc.carepro_name, COALESCE(wfc.createdon, wfc.modifiedon) AS MostRecentDate FROM dbo.carepro_workflowconfig AS wfc JOIN dbo.carepro_workflowconfigpayer AS wfcp ON wfc.carepro_workflowconfigId = wfcp.carepro_WorkflowConfigId JOIN dbo.carepro_workflowconfigspecialty AS wfcs ON wfcs.carepro_WorkflowConfigId = wfc.carepro_workflowconfigId JOIN dbo.carepro_payer AS p ON wfcp.carepro_payerid = p.carepro_payerid JOIN dbo.carepro_specialty AS s ON wfcs.carepro_SpecialtyId = s.carepro_specialtyId WHERE COALESCE(wfc.createdon, wfc.modifiedon) >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveFrom >= DATEADD(month, -1, GETDATE()) AND wfc.carepro_EffectiveTo > GETDATE() AND wfc.carepro_RequestAccessType = '725060000' AND NOT EXISTS (SELECT 1 FROM dbo.carepro_workflowconfigqueue wfcq WHERE wfcq.carepro_WorkflowConfigId = wfc.carepro_WorkflowConfigId)"

    # Fetch rows from Sql
    * def wfcConfigData = db.readRows(wfcDataValidationQuery)

    # Print config id's if values are missing
    * print 'Recently Added/Modified Implementation Workflow Config With Missing Values'
    * print wfcConfigData
    * match wfcConfigData == []

@NoTouch @ValidNMDConfigCheck
Scenario: Notification metadata data validation for all implemented payers/networks

    # Notification Metadata Validation
    * def notificationMetadataValidationQuery = "SELECT R.carepro_reportId as Report_ID, RT.carepro_name AS ReportTracking_Name, N.carepro_name AS Network_Name, R.carepro_NotificationMetadataId AS NotificationMetadata_ID, NMD.carepro_name AS NotificationMetadata, R.CreatedOn AS Report_CreatedOn FROM [dbo].[carepro_reporttrackingBase] AS RT WITH (NOLOCK) JOIN [dbo].[carepro_reporttrackingauthrequestfilterBase] AS RTARF ON RT.carepro_reporttrackingid = RTARF.carepro_reporttrackingid JOIN [dbo].[carepro_reportactionBase] AS RA ON RTARF.carepro_reporttrackingauthrequestfilterid = RA.carepro_reporttrackingauthrequestfilterid JOIN [dbo].[carepro_reportBase] AS R ON RA.carepro_reportactionid = R.carepro_reportactionid LEFT JOIN [dbo].[carepro_notificationmetadataBase] AS NMD ON R.carepro_notificationmetadataid = NMD.carepro_notificationmetadataid JOIN [dbo].[carepro_networkBase] AS N ON RT.carepro_networkid = N.carepro_networkId WHERE R.carepro_NotificationMetadataId IS NULL ORDER BY Report_CreatedOn Desc"
    
    # Fetch rows from Sql
    * def nmConfigData = db.readRows(notificationMetadataValidationQuery)

    # Print config id's if values are missing
    * print 'Report Config With Missing Notification Metadata Values'
    * match nmConfigData == []




