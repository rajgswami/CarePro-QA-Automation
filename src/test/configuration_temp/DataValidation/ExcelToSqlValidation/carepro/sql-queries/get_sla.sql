select s.carepro_payeridname [Payer Name],s.carepro_statename [State Name]
,ISNULL(ss.carepro_specialtyidname,'All') [Sla Specialty]
,so.carepro_intakechannelname [Intake Channel]
,so.carepro_slacriteriaidname [SLACriteria Name]
,so.carepro_clockbehaviorname Clock,
	CASE WHEN osm.carepro_obligationtypename = 'Determination' 
		THEN 'End To End SLA' 
		ELSE osm.carepro_obligationtypename
	END as [Obligation Type]
,osm.carepro_spectypename [Spec Type Name]
,osm.carepro_hasajmedname [AJCode Status], osm.carepro_placeofservicetypename [Place Of Service], osm.carepro_daytypename [Day Type], osm.carepro_recipienttypename [Recipient Type], osm.carepro_hasbothpartbandpartdname [Has Both Part BPart D]
,osm.carepro_isoutofnetworkrequestingprovidername [Is OON Requesting Provider], osm.carepro_isoutofnetworkservicingprovidername [Is OON Servicing Provider], osm.carepro_isoutofnetworkfacilityname [Is OON Facility], osm.carepro_eligibilitytypename [Eligibility Type]
,osm.carepro_preferredmedicationtypename [Preferred Type (Preferred/NonPreferred/Undefined/Combo/na)], osm.carepro_plantypename [Plan Type]
,os.carepro_value [Spec Type Value],os.carepro_unitname [Spec Type Unit]
from Filteredcarepro_obligationspecmap osm
INNER JOIN Filteredcarepro_slaobligation as so ON so.carepro_slaobligationid = osm.carepro_slaobligationid
INNER JOIN Filteredcarepro_sla as s ON s.carepro_slaid = so.carepro_slaid
INNER JOIN Filteredcarepro_obligationspec as os ON os.carepro_obligationspecid = osm.carepro_obligationspecid
LEFT JOIN Filteredcarepro_slaspecialty ss ON ss.carepro_slaid = s.carepro_slaid
where s.carepro_payeridname = '{}'
and s.carepro_statename = '{}'
and ss.carepro_specialtyidname = '{}'
and so.carepro_slacriteriaidname = '{}'
and osm.carepro_effectiveto > = '1/1/2099'
and s.carepro_effectiveto >= '1/1/2099'
order by ss.carepro_specialtyidname, so.carepro_slacriteriaidname--, osm.carepro_spectypename, osm.carepro_obligationtypename, s.carepro_statename
;