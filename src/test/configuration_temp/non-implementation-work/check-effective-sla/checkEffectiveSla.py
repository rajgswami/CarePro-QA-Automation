# using seleniumEnv conda environment 
import logging
import sys
# import pymssql
import pyodbc
import os
import json
import pandas as pd
import numpy as np
from tkinter import Tk
from tkinter.filedialog import askopenfilename

# flask?
# rework so we can list the columns from specific to broad order and dynamically create dictionary
logging.basicConfig(filename= 'effectiveSla.log',
                    filemode='w',
                    format='[%(asctime)s] %(levelname)s - %(message)s',
                    level=logging.INFO,
                    # level=logging.DEBUG,
                    )


def getSqlDf(cursor, vars, query, queryName):
    # vars needs to be an array (or at least an iterable item)
    logging.info(f"Query Info: {queryName}; Create Sql DF for vars: {vars}")
    # after code gets the query reqsults
    updatedQuery = query.format(*vars)
    # unpack values! try it out
    logging.debug(f"Execute the query for variables: {vars}")
    cursor.execute(updatedQuery)
    rows = cursor.fetchall()
    cols = [column[0] for column in cursor.description]
    # sqlDf = pd.DataFrame(rows, columns = cols)
    sqlDf = pd.DataFrame.from_records(rows, columns = cols)
    # print(sqlDf)
    # sqlDf.columns = cols
    logging.debug(sqlDf)
    return sqlDf


def main():
    # Assumptions: All workflow configs have specialty. (The few exceptions to this are some older Oncology payers.)
    # Limitations: Cannot do by LoB (only checking that one SLAObligation exists with spec/spec values for a particular SLA and Specialty)
        # Reasoning: Cannot run an efficient query for Affiliations due to the lack of indexing in the table
        # For example, one query for one payer runs 9 minutes long just to gather specialties and fails to run for the production environment.  
    workingDirectory = 'C:/QaAutomation/CarePro-QA-Automation/src/test/configuration_temp/DataValidation/ExcelToSqlValidation/'

    logging.info("Start script")
    ## user options
    env = "qa" # qa, preprod, or prod 
    credsFileName = "config/db_credentials.json"
    lastModifiedOnly = False 

    # Connect to the database
    logging.debug("Connect to database")
    try:
        with open(workingDirectory + credsFileName, 'r') as f:
            logging.debug("Open file for sql creds")
            cred = json.load(f)
    except FileNotFoundError as e:
        logging.error(f"File {credsFileName} not found in the working directory {os.getcwd()}!")
        raise Exception(e)
    except Exception as e1:
        logging.error(f"{e1}")
        raise Exception(e1)
    try:
        with open(workingDirectory + 'config/db_connections.json', 'r') as f:
            logging.debug("Open file for sql creds")
            sqlConfig = json.load(f)
    except FileNotFoundError as e:
        logging.error(F"File 'sqlConfig.json' not found in the working directory {os.getcwd()}!")
        raise Exception(e)
    except Exception as e1:
        logging.error(f"{e1}")
        raise Exception(e1)
    
    server = sqlConfig[env]["server"]
    user = cred["user"]
    pw = cred["password"]
    db = sqlConfig[env]["db"]
    driver = cred["sqlDriver"]

    # sql connection
    # conn = pymssql.connect(server, user, pw, db)
    # cursor = conn.cursor(as_dict=True)
    # pymssql

    # new sql connection method
    connStrParam = f"SERVER={server};DATABASE={db};UID={user};PWD={pw};Trusted_Connection=yes;"
    # need to use your local driver
    conn = pyodbc.connect("DRIVER={" + driver + "};" + connStrParam)
    cursor = conn.cursor()

    # end

    logging.debug("Created cursor for SQL queries")
    # info needs to be updated if using a different format
    # slaDateWanted = ["GETDATE()"]
    sqlQueriesPath = 'sql-queries/'
    slaDateWanted = ["'5/1/2025'"] 
    effectivePayersQuery = sqlQueriesPath + 'get_effective_supported_scope_payers.sql'
    # effectiveAffiliationsSpecialtyQuery = 'sqlQueries/sqlQuery_effectiveAffiliationsSpecialtyByPayer.txt'
    effectiveWorkflowConfigSpecialtyQuery = sqlQueriesPath + 'get_effective_workflow_config_specialty.sql'
    effectiveSlaQuery = sqlQueriesPath + 'get_all_effective_sla.sql'
    with open(workingDirectory + effectivePayersQuery, 'r') as f:
        logging.debug("Read in query for effective Payers by supported scope.")
        query = f.read()
    with open(workingDirectory + effectiveWorkflowConfigSpecialtyQuery, 'r') as f:
        logging.debug("Read in query for workflow config specialties of effective Payers.")
        queryWC = f.read()
    with open(workingDirectory + effectiveSlaQuery, 'r') as f:
        logging.debug("Read in query for effective SLAs by payer and specialty")
        querySla = f.read()
    logging.info("Collecting effective payers by supported scope")
    effectivePayers = getSqlDf(cursor, slaDateWanted, query, "Effective Payers from Supported Scope")
    logging.debug(effectivePayers)
    # print(effectivePayers)
    # print(effectivePayers["carepro_payerId"][0])
    # rows: 
    r = effectivePayers.shape[0]
    # new df with payer and specialty
    headers = ['PayerId', 'PayerIdName', 'Specialty']
    payerSpecialtyDf = pd.DataFrame(columns=headers)
    logging.info("Collecting specialty by active workflow config and payer")
    for i in range(0, r):
        # go through all effective payers
        # affVars = [slaDateWanted[0], slaDateWanted[0], effectivePayers["carepro_payerId"][i]]
        workflowConfigVars = [effectivePayers["carepro_payerId"][i], slaDateWanted[0]]
        specialty = getSqlDf(cursor, workflowConfigVars, queryWC, "Specialty from Workflow Config")
        for ind, row in specialty.iterrows():
            # only 5 specialties at most so not terrible to iterate through the Df
            newDfRow = pd.DataFrame({
                        headers[0]: [effectivePayers["carepro_payerId"][i]],
                        headers[1]: [effectivePayers["carepro_PayerIdName"][i]],
                        headers[2]: [specialty["carepro_SpecialtyIdName"][ind]]
                        })
            # print(newDfRow)
            payerSpecialtyDf = pd.concat([payerSpecialtyDf, newDfRow], ignore_index=True)
    # print(payerSpecialtyDf)
    r1 = payerSpecialtyDf.shape[0]
    logging.info("Identifying effective Any state SLAs")
    missingPayerSpecialtyKarateOutput = {}
    for i in range(0, r1):
        # is there an effective SLA with state Any? 
        slaVars = [payerSpecialtyDf["PayerId"][i], payerSpecialtyDf["Specialty"][i], slaDateWanted[0], slaDateWanted[0], slaDateWanted[0]]
        slaResult = getSqlDf(cursor, slaVars, querySla, "Effective SLA")
        if slaResult.empty:
            payerName = payerSpecialtyDf['PayerIdName'][i]
            specialtyName = payerSpecialtyDf['Specialty'][i]
            # if there are no SLA results with Obligation spec
            logging.warning(f"Missing SLA for payer: {payerName} = {payerSpecialtyDf['PayerId'][i]} and specialty: {specialtyName}")
            missingPayerSpecialtyKarateOutput[str(payerName) + " - " +str(specialtyName)] = f"test{i}" 
    logging.info("Script completed.")        
    logging.info(missingPayerSpecialtyKarateOutput)
    return missingPayerSpecialtyKarateOutput
if __name__ == "__main__":
    # main()
    # arg = sys.argv[1]
    # result = main(arg)
    # currentDir = os.getcwd()
    # print(currentDir)
    result = main()
    print(result) # needed for sending to Karate
