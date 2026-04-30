select carepro_payerId, carepro_PayerIdName from carepro_supportedscope
where {} between carepro_EffectiveFrom and carepro_EffectiveTo
and carepro_PayerId <> 'FBD37F07-82B0-EB11-A2E6-005056859D98' --Reconsideration
group by carepro_payerId, carepro_PayerIdName
order by carepro_PayerIdName;