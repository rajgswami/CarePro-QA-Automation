"""
Module Name: sla_validation.py (renamed from compareSLA.py)
Description: Compares SLA between a standard Excel requirement versus the Database
Documentation: https://confluence.evolent.com/x/UAMgJQ

Author: Marianne Lee
Created: 2025-02-25
"""

# using seleniumEnv conda environment 
import logging
import os
from pathlib import Path
import json
import sys
sys.path.append(os.path.abspath('.'))

import numpy as np
import pandas as pd

from tkinter import Tk
from tkinter.filedialog import askopenfilename

from util.python.logging_config import setup_logging 
import util.python.df_functions as df_func
from util.python.db_connect import get_db_cursor

# import pymssql
# from openpyxl import Workbook, load_workbook

# flask?
# rework so we can list the columns from specific to broad order and dynamically create dictionary

setup_logging()

def check_determination_sla_is_overrides(req_df):
    cond = (
        (req_df["Determination Unit"] == "Check Overrides") &
        (req_df["Determination SLA"] == "Check Overrides")
    )
    if not cond.all():
        # if this is not true of all rows
        return False, cond
    return True, cond


def check_all_specialty(req_df):
    # return True if all "All" specialty
    # return False if there is no "All" specialty
    # Throw error if there is mixed "All" specialty and something else
    cond = (
        (req_df["Sla Specialty"] == "All")
    )
    if cond.sum() >= 1:
        # there is at least one "All specialty"
        if cond.all():
            # all "All specialty"
            logging.debug("All rows have \"All\" specialty")
            return True
        else:
            logging.error("The SLA requirements have mixed \"All\" specialty and specific specialty rows.")
            raise Exception ("BadRequirementsError")
    else:
        # there is no "All specialty"
        logging.debug("No rows have \"All\" specialty")
        return False

    
def find_unique_composite_keys(df, keys):
    logging.info("Identify Unique SLA Groups of: Payer, State, Specialty, and SLACriteria. (Helpful info for QA)")
    # rows are 0 index
    # Combine the strings across these rows. Then form a set of them (only unique values allowed), and then transform into a list.
    compositeKeys = df[keys].astype(str).agg('^'.join, axis=1).tolist()
    uniqueCompositeKeys = sorted(set(compositeKeys))
    return uniqueCompositeKeys

def check_ip_medicaid(hasIPVersion, compKeys):
    logging.info("Checking for IPMedicaid in the sheet.")
    isIpIncluded = None
    for row in compKeys:
        splitRow = row.split('^')
        if splitRow[-1] in hasIPVersion:
            if isIpIncluded == None:
                # if there is Medicaid, but IPMedicaid has not been checked yet
                isIpIncluded = False
                # if the slacriteria (last index in comp key) has an IP version
        elif splitRow[-1][0:2].upper() == "IP":
            # if there is IPMedicaid, assuming all IPMedicaid values are accounted for in the Excel
            isIpIncluded = True
            return isIpIncluded
    return isIpIncluded

def clean_excel_df(excelDf, columnsToDrop, zerosCols):
    logging.debug("clean_excel_df formatting the Excel DF")
    # this function formats the Excel dataframe to match the format of the sql dataframe
    # can add different modes later like "SLA" mode 
    droppedColsExcelDf= excelDf.drop(labels=columnsToDrop, axis=1)
    # in this case, I'm dropping the effective date columns because these are always overwritten by the SLA job already 
    # if needed, can always update later to match exactly what is expected of the job
    updatedDf = droppedColsExcelDf.replace({np.nan: None})
    #update the integer values
    updatedDf = df_func.clean_df_decimal_zeros(updatedDf, zerosCols)
    updatedDf["Spec Type Unit"] = updatedDf["Spec Type Unit"].str.strip() # adding this line because requirement doc keeps adding spaces, and this is already handled by the Data Engineer script
    # update so that \n in the header is replaced by space
    excelDf.columns = excelDf.columns.str.replace('\n', ' ')
    return updatedDf


def get_filtered_df_sla(excelDf, vars, cols):
    # this could be refactored for general excel vs sql comparison later
    # conditions
    payer = excelDf[cols[0]] == vars[0]
    state = excelDf[cols[1]] == vars[1]
    specialty = excelDf[cols[2]] == vars[2]
    slaCriteria = excelDf[cols[3]] == vars[3]

    # filtered form
    filteredDf = excelDf[payer & state & specialty & slaCriteria]
    filteredDf_reset = filteredDf.reset_index(drop=True)
    # cannot compare if indices are not reset because they keep the indices (so you'd be comparing row 39 index in the Excel DF to 0 index for the sql DF)
    return filteredDf_reset


def main():
    script_path = os.path.abspath(__file__)
    script_directory = os.path.dirname(script_path)
    input_folder = f"{script_directory}/test-inputs/"
    output_folder = f"{script_directory}/sla-validation-output/"
    Path(output_folder).mkdir(parents=False, exist_ok=True)
    logging.info("Start script")
    ## user options
    user_input_file_name = "sla_validation_user_variables.json"
    try:
        with open(input_folder + user_input_file_name, 'r') as f:
            logging.debug("Open file for user-defined variables.")
            user_vars = json.load(f)
    except FileNotFoundError as e:
        logging.error(f"File {input_folder + user_input_file_name} not found in the working directory {os.getcwd()}!")
        raise Exception(e)
    except Exception as e1:
        logging.error(f"{e1}")
        raise Exception(e1)
    env = user_vars["env"] # qa, preprod, or prod 
    useFileDialogWindow =  user_vars["use_file_selector"] # True if you want the file select window
    slaReqExcelName = user_vars["requirement_file"]
    skip_data_comparison = user_vars["skip_data_comparison"] # False if you want to do the data comparison
    ## end of user options

    # Connect to the database
    cursor = get_db_cursor(env)

    # info needs to be updated if using a different format
    if useFileDialogWindow:
        slaReqExcelName = ""
        logging.debug("Select file")
        Tk().withdraw()
        filename = askopenfilename()
        logging.info(f"Selected the filename: {filename}")
        slaReqExcelPath = filename
    else:
        slaReqExcelPath = input_folder + slaReqExcelName
        
    slaReqSheetName = "SLA"
    keys = ["Payer Name", "State Name", "Sla Specialty", "SLACriteria Name"]
    columnsToDrop = ["Effective From", "Effective To", "Determination SLA", "Determination Unit", "Obligation Effective From", "Obligation Effective To"]
    zerosColsExcel = ["Spec Type Value"]
    # need to do this for Sql too instead of just casting to float because upon changing into DF, .0 is added
    zerosColsSql = ["Spec Type Value"]
    hasIPVersion = {"MedicaidPartDExpedited":"1", "MedicaidPartDStandard":"2", "MedicaidPartBExpedited":"3", "MedicaidPartBStandard":"4"}
    hasIP = None
    groupCount = 0

    # I can pull this out into modes later like drop down = "SLA" then automatically have this
    # 1 = header row for the usual SLA sheet (0 index)
    excelDf = df_func.excel_to_df(slaReqExcelPath, slaReqSheetName, 1)

    is_all_all_specialty = check_all_specialty(excelDf)
    is_all_overrides, override_cond = check_determination_sla_is_overrides(excelDf)

    if not is_all_overrides:
        # if not all overrides
        # As of an update with EP-47132, checking for non-override is no longer needed. 
        non_override_req_df = excelDf[~override_cond]
        override_excelDf = excelDf[override_cond]
        non_override_keys = find_unique_composite_keys(non_override_req_df, keys)
        logging.debug(f"Non-override SLA Criteria in order of {keys}: ")
        for k in non_override_keys:
            logging.debug(f"Non-override key: {k}")
    else:
        override_excelDf = excelDf

    excelCompKeys = find_unique_composite_keys(override_excelDf, keys)
    if not is_all_overrides:
        # are there shared keys between the non-override and override values?
        set_override = set(excelCompKeys)
        set_non_override = set(non_override_keys)
        overlapping_key = set_override.intersection(set_non_override)
        if len(list(overlapping_key)) >= 1: 
            logging.warning(f"There are non-override values with override spec values for keys: {list(overlapping_key)}")

    # loop through override values only. We will handle the non_override_req_df outside of the original SLA loop

    updatedExcelDf = clean_excel_df(override_excelDf, columnsToDrop, zerosColsExcel)
    hasIP = check_ip_medicaid(hasIPVersion, excelCompKeys)
    #hasIP should be None if there is no Medicaid and no IPMedicaid in the Excel
    #hasIP should be True if there is IPMedicaid in the Excel - we are assuming that if there is IPMedicaid, there is Medicaid (otherwise, invalid input for SLA job)
    ## also that IP is there for all Medicaid if true
    #hasIP should be False if there is Medicaid but no IPMedicaid

    logging.info(f"Final keys from the Excel (excluding IP if not in the Excel) are \n {excelCompKeys}")

    # next part logic relies on making sure the SQL query has the columns in the same order as the Excel sheet because I don't want to update dataframe headers
    #TODO have a header check in excel in case the formatting is wrong or has been updated
    sqlQueriesDir = f"{script_directory}/sql-queries/"
    queryFileName = sqlQueriesDir + 'get_sla.sql'
    with open(queryFileName, 'r') as f:
        query = f.read()

    if skip_data_comparison:
        logging.info("Skipping data comparison as per user request.")
    else:
        logging.info("Start loop for comparing Excel vs SQL")

    if is_all_all_specialty: 
        # if all all specialty, adjust the query so that specialty is null
        old_line = "and ss.carepro_specialtyidname = '{}'"
        new_line = r"and ss.carepro_specialtyidname is null"
        query = query.replace(old_line, new_line)

    for k in excelCompKeys:
        groupCount += 1
        isEqual = None
        logging.debug(f"In Comparion loop: Keys: {k}")
        vars = k.split('^')
        if skip_data_comparison:
            filteredExcelDf = get_filtered_df_sla(updatedExcelDf, vars, keys)
            logging.info(f"Excel DF had a total of {filteredExcelDf.shape[0]} rows.")
            continue
        if is_all_all_specialty:
            # need logic for All specialty here. (remove specialty variable for the sql query)
            modified_vars = vars[:]
            modified_vars.pop(2)
            sqlDf = df_func.get_sql_df(cursor, modified_vars, query, "get_sla")
        else:
            sqlDf = df_func.get_sql_df(cursor, vars, query, "get_sla")
        if sqlDf.empty:
            logging.warning("No SQL result! Empty DataFrame.")
            print (f"No SQL for key: {k}. \n Skipping comparison in code.")
            # caveat: this also assumes that the IP version is not in if it is Medicaid
            continue
        updatedSqlDf = df_func.clean_df_decimal_zeros(sqlDf, zerosColsSql)
        # print(sqlDf)
        filteredExcelDf = get_filtered_df_sla(updatedExcelDf, vars, keys)
        logging.info(f"Excel DF had a total of {filteredExcelDf.shape[0]} rows.")
        # Check for duplicated rows
        duplicatedExcelRows = filteredExcelDf.duplicated().sum()
        if duplicatedExcelRows > 0:
            logging.warning(f"Excel DF has {duplicatedExcelRows} duplicated rows. If this is unexpected, please double check requirements.")
            # updated filteredExcelDf with no duplicates
            filteredExcelDf = filteredExcelDf.drop_duplicates().reset_index(drop=True)
            logging.info(f"Excel DF had a total of {filteredExcelDf.shape[0]} rows after removing duplicates.")


        logging.debug(f"Excel DF: \n {filteredExcelDf}")
        logging.debug(f"Sql DF: \n {updatedSqlDf}")

        file_tag = "_".join(vars)
        try:
            isEqual = df_func.compare_df(filteredExcelDf, updatedSqlDf, True, output_folder, f"comparison_output_{file_tag}.csv", [], k)
        except Exception as e:
            logging.error(f"Error during comparison for key: {k}. Exception: {e}")
            isEqual = False
            # Continuing to next key instead of stopping the whole script
        # isEqual = compareDf(filteredExcelDf, updatedSqlDf, k, output_folder)
        logging.debug(f"Are they equal?: {isEqual}")
        print(f"{k}: {isEqual}")

        if vars[3] in hasIPVersion: 
            # if the SLACriteria (which can be Medicaid-- not IPMedicaid--)
            if hasIP == False:
                # if there is Medicaid but no IPMedicaid in the Excel
                groupCount += 1
                isEqual = None
                newVars = []
                logging.info(f"Extra IPMedicaid check for original key: {k}")
                newVars = vars[0:3]
                newVars.append("IP"+vars[-1])
                logging.debug(f"New key: {newVars}")
                #refactor because this is just copying code now..
                # or maybe I Can add to for loop? 
                # this code will be missed if the original Medicaid version is also not in the excel (because of continue)
                ipSqlDf = df_func.get_sql_df(cursor, newVars, query, "get_sla")
                ipK = '^'.join(newVars)
                if ipSqlDf.empty:
                    logging.warning("No SQL result! Empty DataFrame.")
                    print (f"No SQL for key: {ipK}. \n Skipping comparison in code.")
                    continue
                ipUpdatedSqlDf = df_func.clean_df_decimal_zeros(ipSqlDf, zerosColsSql)
                # update the previous filteredExcelDf so that it has IPMedicaid sla criteria instead
                filteredExcelDf[keys[3]] = newVars[3]
                logging.debug(f"Excel DF: \n {filteredExcelDf}")
                logging.debug(f"Sql DF: \n {ipUpdatedSqlDf}")
                ip_file_tag = "_".join(newVars)
                try:
                    isEqual = df_func.compare_df(filteredExcelDf, ipUpdatedSqlDf, True, output_folder, f"comparison_output_{ip_file_tag}.csv", [], ipK)
                except Exception as e:
                    logging.error(f"Error during comparison for key: {ipK}. Exception: {e}")
                    isEqual = False
                logging.debug(f"Are the IP vals equal?: {isEqual}")
                print(f"{ipK}: {isEqual}")

            elif hasIP == True:
                logging.debug(f"hasIP==True on key: {k}")
            elif hasIP == None:
                logging.error("How did you get here? Impossible to have hasIP==None with a Medicaid value")
                # catching this error because I'm paranoid

        # print("headers")
        # xlHeaders = list(filteredExcelDf.columns.values)
        # sqlHeaders = list(updatedSqlDf.columns.values)
        # for i, h in enumerate(xlHeaders):
        #     if xlHeaders[i] != sqlHeaders[i]:
        #         print(xlHeaders[i])
    logging.info(f"Total SLA groups: {groupCount}")
    print("end of script")    
    #TODODone: need to account for when columns are NOT NAN... like the AJCodes. What are the values used in SQL vs in Excel? 
        # in SQL, values = Yes or No or NULL
        # in Excel? values = Yes, n/a (need to make this a lower maybe) , or No ? Oh wait. n/a was automatically converted to NaN, which is handled
        # we should be good here then
    #TODODone: Medicaid IP - how to add extra rows if Medicaid IP is not represented? (So that they are duplicates of Medicaid)
    #TODO: need to consider case for open specialty SLA

    # known caveat: need columns in same order and name as in excel input




if __name__ == "__main__":
    main()