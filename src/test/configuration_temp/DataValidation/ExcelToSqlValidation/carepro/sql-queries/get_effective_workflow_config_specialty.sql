select distinct wcS.carepro_SpecialtyIdName from carepro_workflowconfig wc
INNER JOIN carepro_workflowconfigpayer wcP on wcP.carepro_workflowconfigid = wc.carepro_workflowconfigid
INNER JOIN carepro_workflowconfigspecialty wcS on wcS.carepro_workflowconfigid = wc.carepro_workflowconfigid
where wcP.carepro_payerId = '{}'
and {} BETWEEN wc.carepro_EffectiveFrom and wc.carepro_EffectiveTo;