@SlaCheck
Feature: Effective SLA Check

Background: Set Background and Supply Data to the created scenario
   
    * call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature')


@NoTouch @ValidSlaCheck
Scenario: Validate that Any state SLA Obligations exist for all effective payers/specialties  

    # Create SQL Query for Valid Payers by Supported Scope (One off Sql queries - no need to add to Common)
    * def tempDate = "DATEADD(day, 7, GETDATE())"
    * def tempSupportedScopeQuery = "select carepro_payerId, carepro_PayerIdName from carepro_supportedscope where " + tempDate + " between carepro_EffectiveFrom and carepro_EffectiveTo and carepro_PayerId <> 'FBD37F07-82B0-EB11-A2E6-005056859D98' group by carepro_payerId, carepro_PayerIdName order by carepro_PayerIdName;"

    # Fetch rows from Sql
    * def effectivePayersData = db.readRows(tempSupportedScopeQuery)

    # Define function for identifying Valid Payer-Specialty combinations and call it
    * def findSpecialties = 
    """
        function(data, effectiveDate){
            let payerSpecialtyArray = []
            for(let i = 0; i < data.length; i ++){
                let workflowConfigQuery = `select distinct wcP.carepro_PayerId,wcP.carepro_PayerIdName,wcS.carepro_SpecialtyIdName from carepro_workflowconfig wc INNER JOIN carepro_workflowconfigpayer wcP on wcP.carepro_workflowconfigid = wc.carepro_workflowconfigid INNER JOIN carepro_workflowconfigspecialty wcS on wcS.carepro_workflowconfigid = wc.carepro_workflowconfigid where wcP.carepro_payerId = '${data[i].carepro_payerId}' and ${effectiveDate} BETWEEN wc.carepro_EffectiveFrom and wc.carepro_EffectiveTo;`;
                let specialtiesData = db.readRows(workflowConfigQuery);
                for(let j = 0; j < specialtiesData.length; j ++){
                    payerSpecialtyArray.push(specialtiesData[j]);
                }
            }
            return payerSpecialtyArray
        }
    """
    * def payerSpecialtiesData = findSpecialties(effectivePayersData, tempDate)

    # Define function for checking that all Payer-Specialty combinations have at least one valid Any state SLA configured and call it
    * def checkSla = 
    """
        function(specData, effectiveDate){
            let output = [];
            for(let i = 0; i < specData.length; i ++){
                    let slaQuery = `select s.carepro_name, s.carepro_slaid from carepro_sla s LEFT JOIN Filteredcarepro_slaspecialty ss ON ss.carepro_slaid = s.carepro_slaid INNER JOIN carepro_slaobligation so ON so.carepro_slaId = s.carepro_slaid where s.carepro_payerid = '${specData[i].carepro_PayerId}' and s.carepro_state = '725060000' and (ss.carepro_specialtyidname = '${specData[i].carepro_SpecialtyIdName}' or ss.carepro_specialtyidname is NULL) and ((${tempDate} between ss.carepro_effectivefrom and ss.carepro_effectiveto) OR (ss.carepro_effectivefrom is null and ss.carepro_effectiveto is null)) and ${tempDate} between s.carepro_effectivefrom and s.carepro_effectiveto;`;
                    let slaResult = db.readRows(slaQuery);
                    if (!(slaResult.length)) {
                        output.push({
                            "PayerId": specData[i].carepro_PayerId,
                            "PayerIdName": specData[i].carepro_PayerIdName,
                            "Specialty": specData[i].carepro_SpecialtyIdName
                        });
                    }
            }
            return output
        }
    """
    * def anySla = checkSla(payerSpecialtiesData, tempDate)

    # If this assertion fails, output is a list of the PayerId, PayerIdName, Specialty that failed. (No PHI)
    * match anySla == []
