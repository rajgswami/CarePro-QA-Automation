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

# flask?
# rework so we can list the columns from specific to broad order and dynamically create dictionary
setup_logging()

def compareDf(excelDf, sqlDf,configidtype):
    logging.debug("Start comparing the Excel DF to the SQL DF")
    if excelDf.shape != sqlDf.shape:
        # check if the dimensions are the same
        raise ValueError("The Excel and Sql results do not have the same # of rows.")
    # sort dataframe by configId and Requirement Name
    excelDf_sorted = excelDf.sort_values(by=excelDf.columns.tolist()).reset_index(drop=True)
    sqlDf_sorted = sqlDf.sort_values(by=sqlDf.columns.tolist()).reset_index(drop=True)
    # apply requirement name column as Excel and SQL dataframe index
    excelDf_sorted.set_index('Requirement Name', inplace=True)
    sqlDf_sorted.set_index('Requirement Name', inplace=True)
    excelDf_final = excelDf_sorted.sort_values(by=configidtype, axis=1)
    sqlDf_final = sqlDf_sorted.sort_values(by=configidtype, axis=1)
    sqlDf_final.columns = excelDf_final.columns
    excelDf_final = excelDf_final.sort_index(axis=1)
    sqlDf_final = sqlDf_final.sort_index(axis=1)

    excelDf_replaced = excelDf_final.fillna(value="Null")
    
    excelDf_reset = excelDf_replaced.reset_index()
    sqlDf_reset = sqlDf_final.reset_index()

    # logging filtered and sorted Excel/SQL dataframes prior to comparison
    logging.info('Filtered and Sorted Excel Dataframe:')
    logging.info(excelDf_reset)
    logging.info('Filtered and Sorted SQL Dataframe:')
    logging.info(sqlDf_reset)
    logging.info('\n')

    # check if SQL and Excel dataframes are the same, if not log differences as a warning
    are_configs_equal = sqlDf_reset.equals(excelDf_reset)
    if are_configs_equal:
        logging.info('EXCEL AND SQL CONFIGS ARE EQUAL')
        logging.info('\n')
    else:
        diff_df = sqlDf_reset.compare(excelDf_reset)
        logging.warning('EXCEL AND SQL CONFIGS ARE NOT EQUAL')
        logging.warning('Excel and SQL configs difference(s)')
        logging.warning(diff_df)
        logging.info('\n')

def cleanExcelDf(excelDf):
    logging.debug("cleanExcelDf formatting the Excel DF")
    # this function formats the Excel dataframe to match the format of the sql dataframe
    # index for the header row, used for later removing column(s) in which headers are blank
    header_row_index = 1
    # index for the header row, used for later removing column(s) in which the Implementation name is blank
    row_index_to_check = 2
    # identify columns with NaN in the implementation row as well as the first column with blank header and drop them
    cols_to_drop = (excelDf.columns[excelDf.loc[header_row_index].isna()].tolist() or excelDf.columns[excelDf.loc[row_index_to_check].isna()].tolist())
    updatedDf = excelDf.drop(columns=cols_to_drop)
    #drop options column
    finalDf = updatedDf.drop(columns=['Options'], axis=1)
    return finalDf

def getFilteredDfWcf(excelDf, specialtyname, filtername):
    # get list of requirements
    json_data =  load_json_from_file(filtername)
    requirement_string = json_data[specialtyname]
    requirement_list = requirement_string.split(',')
    print(requirement_list)
    filtered_requirements = excelDf['Requirement Name'].isin(requirement_list)
    excelDf_filtered = excelDf[filtered_requirements]
    print(excelDf_filtered)
    
    # Identify columns containing specialtyname
    columns_to_drop = [col for col in excelDf_filtered.columns if (excelDf_filtered[col] == specialtyname).any()]

    # Derive columns to keep
    all_columns = excelDf_filtered.columns.tolist()
    columns_to_keep = [col for col in all_columns if col not in columns_to_drop]

    # Drop the identified columns
    requirement_name_df = excelDf_filtered.iloc[:, [0]]
    excelDf_filtered.drop(columns=columns_to_keep, inplace=True)

    excelDF_filtered_reset = pd.concat([requirement_name_df, excelDf_filtered], axis=1)
    excelDF_filtered_reset = excelDF_filtered_reset.reset_index(drop=True)

    return excelDF_filtered_reset

def load_json_from_file(filename):
    #Loads JSON data from a file in the same directory.
    #Returns: A Python dictionary or list representing the JSON data, or None if an error occurs.
    try:
        # Construct the full file path
        filepath = os.path.join("carepro", "test-inputs", filename)
    
        with open(filepath, 'r') as f:
            data = json.load(f)
        return data
    except FileNotFoundError:
        print(f"Error: File '{filename}' not found.")
        return None
    except json.JSONDecodeError:
        print(f"Error: Invalid JSON format in '{filename}'.")
        return None
    except Exception as e:
         print(f"An unexpected error occurred: {e}")
         return None

def get_config_id(excelDf,configname):
    workflowconfig_id_string = ""
    workflowconfig_id_index = excelDf[excelDf['Requirement Name'] == configname].index.tolist()
    workflowconfig_id_row_values = excelDf.loc[workflowconfig_id_index, :]
    workflowconfig_id_list = workflowconfig_id_row_values.to_string(header=False,index=False,index_names=False).split('\n')
    workflowconfig_id_string = workflowconfig_id_string.join(workflowconfig_id_list)
    quoted_workflowconfig_id_string = f"'{workflowconfig_id_string}'"  
    quoted_workflowconfig_id_string = quoted_workflowconfig_id_string.replace(f"{configname} ", "")
    quoted_workflowconfig_id_string = quoted_workflowconfig_id_string.replace(" ", "','")
    final_list = [quoted_workflowconfig_id_string]
    return final_list

def main():
    logging.info("Start script")
    script_path = os.path.abspath(__file__)
    script_directory = os.path.dirname(script_path)
    input_folder = f"{script_directory}/test-inputs/"
    ## user options
    env = "qa" # qa, preprod, or prod 
    useFileDialogWindow = False # True if you want the file select window
    # NewImplementationSetup.xlsx versions for any given implementation can be found in the following sharefolder: 
    # \\pitgcrmca3.headquarters.newcenturyhealth.com\Shared\AdhocJobs\ImplementationSetup\NewImplementationConfig
    ## end of user options

    # Connect to the database
    cursor = get_db_cursor(env)

    # variables and constants (some are reserved for later improvements)
    SPECIALTY_NAME = ""
    WORKFLOWCONFIG_REQUIREMENT_NAME = "WorkflowConfigId"
    SUPPORTEDSCOPE_REQUIREMENT_NAME = "SupportedScopeId"
    WORKFLOWCONFIG_FILTER_FILE = "workflowconfig_requirement_names_filter.json"
    SUPPORTEDSCOPE_FILTER_FILE = "supportedscope_requirement_names_filter.json"

    # reading NewImplementationSetup.xlsx file into dataframe
    # na values list is used to prevent NaN values being read into dataframes 
    # which causes difficulty performing comparisons
    na_values_list = ["", 
             "#N/A", 
             "#N/A N/A", 
             "#NA", 
             "-1.#IND", 
             "-1.#QNAN", 
             "-NaN", 
             "-nan", 
             "1.#IND", 
             "1.#QNAN", 
             "<NA>", 
             "N/A", 
#              "NA", 
             "NULL", 
             "NaN", 
             "n/a", 
             "nan", 
             "null"]
    # if implementationSetup Excel file name is different from what is listed below, either update the file or the code so that the names match
    testInputDir = "carepro/test-inputs/"
    excelFileName = testInputDir + 'NewImplementationSetup.xlsx'
    excelDf = pd.read_excel(excelFileName,na_values=na_values_list,keep_default_na=False)
    #excelDf = pd.read_excel(excelFileName,na_values=na_values_list,keep_default_na=False)

    # drop blank columns or columns with no implementation name
    # create excel Df with requirement name as index for later usage 
    excelDf_cleaned = cleanExcelDf(excelDf)
    excelDf_requirement_name_index = excelDf_cleaned.set_index('Requirement Name', inplace=False) 

    # logging cleaned Excel dataframe with requirement names and implementation values
    logging.info('\n')
    logging.info('Raw Excel Dataframe:')
    logging.info(excelDf_cleaned)
    logging.info('\n')

    # get list of workflowconfigids and supportedscopeids to be used in SQL query
    workflowconfigID = get_config_id(excelDf_cleaned,WORKFLOWCONFIG_REQUIREMENT_NAME)
    print(f"Workflow config ID(s): {workflowconfigID}")
    supportedscopeID = get_config_id(excelDf_cleaned,SUPPORTEDSCOPE_REQUIREMENT_NAME)
    print(f"Supported Scope config ID(s): {supportedscopeID}")

    # workflow config comparison, possibly combine with supported scope using a common function later on

    sqlQueriesDir = "carepro/sql-queries/"
    queryFileName = sqlQueriesDir + 'get_standardsetup_workflowconfig.sql'
    with open(queryFileName, 'r') as f:
        query = f.read()

    sqlDf = df_func.get_sql_df(cursor, workflowconfigID, query, 'get_standardsetup_workflowconfig.sql')

    # transposing SQL dataframe to more closely match Excel dataframe in terms of structure
    sqlDf_transposed = sqlDf.T
    sqlDf_indexed = sqlDf_transposed.reset_index()
    logging.info('Raw transposed SQL Dataframe:')
    logging.info(sqlDf_indexed)
    logging.info('\n')

    # set common headers for SQL and Excel dataframes
    sqlDf_indexed.columns = excelDf_cleaned.columns

    # get list of specialties from requirements for filtering
    specialty_row_list = excelDf_requirement_name_index.loc['Specialty'].tolist()
    unique_specialty_list = list(set(specialty_row_list))
    logging.info('Specialty list:')
    logging.info(unique_specialty_list)
    logging.info('\n')

    logging.info("Starting Workflow Config portion of Standard Setup validation")
    for item in unique_specialty_list:
        
        logging.info(f"Specialty: {item}")
        logging.info('\n')

        # filter both excelDf and sqlDf by requirement names relating to specialty
        excelDf_filtered_reset = getFilteredDfWcf(excelDf_cleaned, item, WORKFLOWCONFIG_FILTER_FILE)
        sqlDf_filtered_reset = getFilteredDfWcf(sqlDf_indexed, item, WORKFLOWCONFIG_FILTER_FILE)
        
        compareDf(excelDf_filtered_reset,sqlDf_filtered_reset,WORKFLOWCONFIG_REQUIREMENT_NAME)

    #-------------------------------------------------------------------------------------------------------------
    # supported scope config comparison, possibly combine with workflow using a common function later on

    queryFileName = sqlQueriesDir + 'get_standardsetup_supportedscope.sql'
    with open(queryFileName, 'r') as f:
        query = f.read()

    sqlDf = df_func.get_sql_df(cursor, supportedscopeID, query, 'get_standardsetup_supportedscope.sql')

    # logging cleaned Excel dataframe with requirement names and implementation values
    logging.info('\n')
    logging.info('Raw Excel Dataframe:')
    logging.info(excelDf_cleaned)
    logging.info('\n')

    # transposing SQL dataframe to more closely match Excel dataframe in terms of structure
    sqlDf_transposed = sqlDf.T
    sqlDf_indexed = sqlDf_transposed.reset_index()
    logging.info('Raw transposed SQL Dataframe:')
    logging.info(sqlDf_indexed)
    logging.info('\n')

    # set common headers for SQL and Excel dataframes
    sqlDf_indexed.columns = excelDf_cleaned.columns

    # get list of specialties from requirements for filtering
    specialty_row_list = excelDf_requirement_name_index.loc['Specialty'].tolist()
    unique_specialty_list = list(set(specialty_row_list))
    logging.info('Specialty list:')
    logging.info(unique_specialty_list)
    logging.info('\n')

    logging.info("Starting Supported Scope Config portion of Standard Setup validation")
    for item in unique_specialty_list:
        
        logging.info(f"Specialty: {item}")
        logging.info('\n')

        # filter both excelDf and sqlDf by requirement names relating to specialty
        excelDf_filtered_reset = getFilteredDfWcf(excelDf_cleaned, item, SUPPORTEDSCOPE_FILTER_FILE)
        sqlDf_filtered_reset = getFilteredDfWcf(sqlDf_indexed, item, SUPPORTEDSCOPE_FILTER_FILE)
            
        compareDf(excelDf_filtered_reset,sqlDf_filtered_reset,SUPPORTEDSCOPE_REQUIREMENT_NAME)

    print("end of script")   

if __name__ == "__main__":
    main()