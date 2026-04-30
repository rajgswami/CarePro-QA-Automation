SELECT DISTINCT
	WCFP.carepro_name AS 'Payer Name',
	WCFN.carepro_name AS 'Network Name',
	CASE
		WHEN RT.carepro_RiskType = '725060000'
			THEN 'Yes'
		WHEN RT.carepro_RiskType = '725060001'
			THEN 'No'
	END AS 'Risk',
	CASE
		WHEN PediatricTable.PedNotSupported = 'False'
			THEN 'Yes'
		WHEN PediatricTable.PedNotSupported = 'True'
			THEN 'No'
	END AS 'Pediatric',
	CAST(AdultMinAge.MinAgeValue  AS INTEGER) AS 'Adult Min Age In Years',
	CAST(MaxDuration.MaxDurationOverrideValue AS INTEGER) AS 'Auth Duration Months',
	WCFS.carepro_name AS Specialty,
	CASE
		WHEN SiteofAdmin.EnableSiteAdminName is null
			THEN 'Free Text'
		ELSE
			'Drop-Down'
	END AS 'POS facility',
	CASE
		WHEN DL.carepro_RequestingPracticeMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_RequestingPracticeMatchType = '725060001'
			THEN 'Matched'
		WHEN DL.carepro_RequestingPracticeMatchType = '725060002'
			THEN 'NotMatched'
	END AS 'Practice Match',
	CASE
		WHEN DL.carepro_RequestingProviderMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_RequestingProviderMatchType = '725060001'
			THEN 'Matched'
		WHEN DL.carepro_RequestingProviderMatchType = '725060002'
			THEN 'NotMatched'
	END AS 'Provider Match',
	CASE
		WHEN DL.carepro_DiagnosisCodeMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_DiagnosisCodeMatchType = '725060001'
			THEN 'Matched'
		WHEN DL.carepro_DiagnosisCodeMatchType = '725060002'
			THEN 'NotMatched'
	END AS 'Diagnosis Code Match',
	CASE
		WHEN DL.carepro_DoseMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_DoseMatchType = '725060001'
			THEN 'Matched'
		WHEN DL.carepro_DoseMatchType = '725060002'
			THEN 'NotMatched'
	END AS 'Dose Match',
	CASE
		WHEN DL.carepro_DFUMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_DFUMatchType = '725060001'
			THEN 'Matched'
		WHEN DL.carepro_DFUMatchType = '725060002'
			THEN 'NotMatched'
	END AS 'DFU Match',
	CASE
		WHEN DL.carepro_ProcedureMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_ProcedureMatchType = '725060001'
			THEN 'Subset'
		WHEN DL.carepro_ProcedureMatchType = '725060002'
			THEN 'ExactMatch'
		WHEN DL.carepro_ProcedureMatchType = '725060003'
			THEN 'CategoryMatch'
	END AS 'Procedure Match',
	CASE
		WHEN DL.carepro_MedicationMatchType = '725060000'
			THEN 'NA'
		WHEN DL.carepro_MedicationMatchType = '725060001'
			THEN 'Subset'
		WHEN DL.carepro_MedicationMatchType = '725060002'
			THEN 'ExactMatch'
		WHEN DL.carepro_MedicationMatchType = '725060003'
			THEN 'CategoryMatch'
	END AS 'Medication Match',
	UPPER(WCF.carepro_workflowconfigId) AS 'WorkflowConfigId'
	FROM [dbo].[carepro_workflowconfig] AS WCF WITH (NOLOCK)
	INNER JOIN [dbo].[carepro_workflowconfigpayer] AS WCFP ON WCFP.carepro_workflowconfigid = WCF.carepro_workflowconfigid
	INNER JOIN [dbo].[carepro_workflowconfigspecialty] AS WCFS ON WCFS.carepro_workflowconfigid = WCF.carepro_workflowconfigid
	INNER JOIN [dbo].[carepro_payer] AS P ON WCFP.carepro_PayerId = P.carepro_payerId
	LEFT JOIN [dbo].[carepro_workflowconfignetworkBase] WCFN ON WCFN.carepro_workflowconfigid = WCF.carepro_workflowconfigid
	INNER JOIN [dbo].[carepro_risktype] AS RT ON P.carepro_PayerId = RT.carepro_payerId   
	INNER JOIN [dbo].[carepro_duplicatelogic] AS DL ON DL.carepro_workflowconfigid = WCF.carepro_workflowconfigid
	INNER JOIN (
		SELECT carepro_workflowconfigid, carepro_value AS PedNotSupported
		FROM [dbo].[carepro_workflowconfigattribute] WITH (NOLOCK)
		WHERE carepro_attributetype = '725060000'
	) AS PediatricTable ON WCF.carepro_workflowconfigid = PediatricTable.carepro_workflowconfigid
	INNER JOIN (
		SELECT carepro_workflowconfigid, carepro_value AS MinAgeValue
		FROM [dbo].[carepro_workflowconfigattribute] WITH (NOLOCK)
		WHERE carepro_attributetype = '725060001'
	) AS AdultMinAge ON WCF.carepro_workflowconfigid = AdultMinAge.carepro_workflowconfigid
	LEFT JOIN (
		SELECT carepro_workflowconfigid, carepro_value AS MaxDurationOverrideValue
		FROM [dbo].[carepro_workflowconfigattribute] WITH (NOLOCK)
		WHERE carepro_attributetype = '725060005'
	) AS MaxDuration ON WCF.carepro_workflowconfigid = MaxDuration.carepro_workflowconfigid
	LEFT JOIN (
		SELECT carepro_featureaffiliationid, carepro_payerid, carepro_name AS EnableSiteAdminName
		FROM [dbo].[carepro_featureaffiliation] WITH (NOLOCK)
		WHERE carepro_Feature = '725060018'
	) AS SiteofAdmin ON P.carepro_payerid = SiteofAdmin.carepro_payerid
	WHERE WCF.carepro_EffectiveTo >= CAST(CURRENT_TIMESTAMP AS DATE)
	AND DL.carepro_duplicatetype = '725060001'
	AND WCF.carepro_workflowconfigId in ({})