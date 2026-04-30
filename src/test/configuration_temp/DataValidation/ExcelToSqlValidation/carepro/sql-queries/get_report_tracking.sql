select 
rt.carepro_name as ReportTrackingName
, rt.carepro_payername
, rt.carepro_networkidname
, rt.carepro_specialtyname
--, rt.carepro_eligibilitytypename
, rt.carepro_outputname
, rt.carepro_reporttypename
--, rt.carepro_statename
, rt.carepro_uselettertemplateconfigsname
, rt.carepro_processmedicationlistsname
, rt.carepro_processpartbdtypename
--, rt.CreatedByName
, rt.createdon
, rtfilter.carepro_reporttrackingauthrequestfilterid
, rtfilter.carepro_name as RTFilterName
, rtfilter.carepro_EntityName
, rtentity.carepro_attributeidname
, rtentity.carepro_attributevalueidname
, rtentity.carepro_foreignkeyname
, ra.carepro_reportactionid
, ra.carepro_actiontypename as [Action Type]
, ra.carepro_subject as [Subject]
, ra.carepro_routetoqueue
, ra.carepro_attachalldocuments
, ra.carepro_dynamicsubjectline
, dest.carepro_name as [Action Destination Name]
, dest.carepro_destinationname
, dest.carepro_destinationothername
--, r.carepro_name as [Report-Name]
--, r.carepro_outputfilename as [Report-Output File Name]
--, r.carepro_notificationmetadataidname as [Report-NotificationMetadata]
from Filteredcarepro_reporttracking rt
LEFT JOIN carepro_reporttrackingauthrequestfilter rtfilter on rtfilter.carepro_reporttrackingid = rt.carepro_reporttrackingid
LEFT JOIN Filteredcarepro_entityattributevalue rtentity on rtentity.carepro_reporttrackingauthrequestfilterid = rtfilter.carepro_reporttrackingauthrequestfilterid
INNER JOIN Filteredcarepro_reportaction ra on ra.carepro_reporttrackingauthrequestfilterid = rtfilter.carepro_reporttrackingauthrequestfilterId 
INNER JOIN Filteredcarepro_actiondestination dest on dest.carepro_reportactionid = ra.carepro_reportactionid
--INNER JOIN Filteredcarepro_report r on r.carepro_reportactionid = ra.carepro_reportactionid
where {} between rt.carepro_effectivefrom and rt.carepro_effectiveto
and rt.carepro_payername = '{}'
and rt.carepro_networkidname = '{}'
--and rt.carepro_specialtyname = 'Oncology'
and (dest.carepro_destinationname = 'Payer Fax' or dest.carepro_destinationname = 'Payer Email')
and rt.carepro_networkid is not null
--and ((rtentity.carepro_attributeidname = 'carepro_haspartboral' and rtentity.carepro_attributevalueidname = 'false')
--	and (rtentity.carepro_attributeidname = 'carepro_haspartbnonoral' and rtentity.carepro_attributevalueidname = 'false'))
-- CTR Report,ClinicalTrialReport, CTR Transfer Notification, OOS Transfer Notification, CreateRADTask, MRA Report, NotifyPayerTSD, Discontinue Treatment, Manual Forward, NotifyPayerTSD
order by ra.carepro_actiontypename, rtentity.carepro_attributeidname
;