SELECT 
	SS.carepro_specialtyidname AS Specialty,
	CASE
		WHEN SS.carepro_ICDscope = '725060000'
			THEN 'None'
		WHEN SS.carepro_ICDscope = '725060001'
			THEN 'Master Grid'
	END AS 'ICD Restriction',
	CASE
		WHEN ICDActionTable.ICDAction is null
			THEN 'Null'
		WHEN ICDActionTable.ICDAction = '725060002'
			THEN 'Pop & Stop'
		ELSE
			'Forward'
	END AS 'ICD Action',
	CASE
		WHEN SS.carepro_ProcedureScope = '725060000'
			THEN 'None'
		WHEN SS.carepro_ProcedureScope = '725060001'
			THEN 'At Least 1 OOS'
		WHEN SS.carepro_ProcedureScope = '725060002'
			THEN 'All OOS'
	END AS 'Procedure Restrictions',
	CASE
		WHEN ProcedureActionTable.ICDAction is null
			THEN 'Null'
		WHEN ProcedureActionTable.ICDAction = '725060002'
			THEN 'Pop & Stop'
		ELSE
			'Forward'
	END AS 'Procedure Restriction Action',
	CASE
		WHEN SS.carepro_MedicationScope = '725060000'
			THEN 'None'
		WHEN SS.carepro_MedicationScope = '725060001'
			THEN 'At Least 1 OOS'
		WHEN SS.carepro_MedicationScope = '725060002'
			THEN 'All OOS'
	END AS 'Medication Restrictions',
	CASE
		WHEN MedicationActionTable.ICDAction is null
			THEN 'Null'
		WHEN MedicationActionTable.ICDAction = '725060002'
			THEN 'Pop & Stop'
		ELSE
			'Forward'
	END AS 'Medication Restriction Action',
	CASE
		WHEN SS.carepro_PartDScope = '725060000'
			THEN 'None'
		WHEN SS.carepro_PartDScope = '725060001'
			THEN 'At Least 1 PartD'
		WHEN SS.carepro_PartDScope = '725060002'
			THEN 'All PartD'
	END AS 'Part D Restrictions',
	CASE
		WHEN PartDTable.ICDAction is null
			THEN 'Null'
		WHEN PartDTable.ICDAction = '725060002'
			THEN 'Pop & Stop'
		ELSE
			'Forward'
	END AS 'Part D Action',
	UPPER(SS.carepro_supportedscopeId) AS 'SupportedScopeId'
	FROM [dbo].[carepro_supportedscope] AS SS WITH (NOLOCK)
	LEFT JOIN (
		SELECT carepro_supportedscopeId, carepro_action AS ICDAction
		FROM [dbo].[carepro_scopeactionBase] WITH (NOLOCK)
		WHERE carepro_entity = '725060000'
	) AS ICDActionTable ON SS.carepro_supportedscopeId = ICDActionTable.carepro_supportedscopeId
	LEFT JOIN (
		SELECT carepro_supportedscopeId, carepro_action AS ICDAction
		FROM [dbo].[carepro_scopeactionBase] WITH (NOLOCK)
		WHERE carepro_entity = '725060008'
	) AS ProcedureActionTable ON SS.carepro_supportedscopeId = ProcedureActionTable.carepro_supportedscopeId
	LEFT JOIN (
		SELECT carepro_supportedscopeId, carepro_action AS ICDAction
		FROM [dbo].[carepro_scopeactionBase] WITH (NOLOCK)
		WHERE carepro_entity = '725060001'
	) AS MedicationActionTable ON SS.carepro_supportedscopeId = MedicationActionTable.carepro_supportedscopeId
	LEFT JOIN (
		SELECT carepro_supportedscopeId, carepro_action AS ICDAction
		FROM [dbo].[carepro_scopeactionBase] WITH (NOLOCK)
		WHERE carepro_entity = '725060009'
	) AS PartDTable ON SS.carepro_supportedscopeId = PartDTable.carepro_supportedscopeId
	WHERE SS.carepro_EffectiveTo >= CAST(CURRENT_TIMESTAMP AS DATE)
	AND SS.carepro_supportedscopeId in ({})