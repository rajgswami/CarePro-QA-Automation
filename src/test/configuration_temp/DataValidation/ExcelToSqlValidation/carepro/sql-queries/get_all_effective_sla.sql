select s.carepro_name, s.carepro_slaid from Filteredcarepro_sla s
LEFT JOIN Filteredcarepro_slaspecialty ss ON ss.carepro_slaid = s.carepro_slaid
INNER JOIN Filteredcarepro_slaobligation so ON so.carepro_slaId = s.carepro_slaid
where s.carepro_payerid = '{}'
and s.carepro_statename = 'Any'
and (ss.carepro_specialtyidname = '{}' or ss.carepro_specialtyidname is NULL)
and (({} between ss.carepro_effectivefrom and ss.carepro_effectiveto) OR (ss.carepro_effectivefrom is null and ss.carepro_effectiveto is null))
and {} between s.carepro_effectivefrom and s.carepro_effectiveto
/*
and exists(
	select 1 from carepro_obligationspecmap specmap
	where specmap.carepro_slaobligationid = so.carepro_slaobligationid
	and specmap.carepro_ObligationSpecId is not null
	and {} between specmap.carepro_EffectiveFrom and specmap.carepro_EffectiveTo
)
*/
;