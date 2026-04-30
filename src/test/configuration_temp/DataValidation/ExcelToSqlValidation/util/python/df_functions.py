"""
Module Name: df_functions.py
Description: This script provides shared DataFrame functions commonly used throughout the project. 
See sla_validation.py for an example on how to use this file.

Author: Marianne Lee
Created: 2025-08-13
Last Modified: 2025-08-28
"""

import logging
import os 
import numpy as np
import pandas as pd

logger = logging.getLogger(__name__)


def remove_trailing_zeros(x):
    """
    Helper function for clean_df_decimal_zeros
    """
    if isinstance(x, float):
        return ('%f' % x).rstrip('0').rstrip('.')
    return x

def clean_df_decimal_zeros(df, cols):
    """
    Formats a given DataFrame's columns to float type and removes trailing zeros/decimals

    :param DataFrame df: The DataFrame to be formatted
    :param list(str) cols: The list of columns for formatting
    :return: The formatted DataFrame
    :rtype: DataFrame

    """
    # Casting as float did not work in SQL query. SQL query output itself (for transforming to just integer was ok in SQL, but when using DF, it added a .0 anyway)
    # Also cleans zeros for the excel DF too
    for col in cols:
        df[col] = df[col].astype(float)
        df[col] = df[col].apply(remove_trailing_zeros)
    return df

def excel_to_df(file_path, sheet, header_row):
    """
    Imports an Excel sheet as a DataFrame and catches exceptions. 

    :param str file_path: The file path of the Excel from the working directory
    :param str sheet: The sheet name to be imported.
    :param int header_row: The header row (0 index)
    """

    # initialize
    df = pd.DataFrame()
    try:
        logging.info(f"Reading the file: {file_path}")
        df = pd.read_excel(file_path, sheet_name=sheet, header=header_row)
    except FileNotFoundError as e:
        logging.error(f"The file {file_path} could not be found inside {os.getcwd()} \n {e}")
        raise Exception(e)
    except KeyError as e1:
        logging.error(f"Could not find '{file_path}' worksheet in {sheet} \n {e1}")
        raise Exception(e1)
    except Exception as e2:
        logging.error(e2)
        logging.info("If getting permission denied, make sure the excel file is closed.")
        raise Exception(e2)
    return df


def df_to_csv(df, file_name, directory, log_cols=[], log_prepend =""):
    """
    Output entire DataFrame object to a CSV file and add additional logs if log_prepend specified.

    :param DataFrame df: The DataFrame object.
    :param str file_name: The name of the file, including the .csv extension.
    :param str directory: The directory path of the .csv location from the Working Directory. Include "/" at the end.
    :param list(str) log_cols: The list of column names to output in the log 
    :param str log_prepend: Helpful String prepended in the log. e.g. "Invalid_Action_Type". By default, this is empty.
    """
    if log_prepend:
        if len(log_cols)>0:
            logger.info(log_prepend + ": \n%s", df[log_cols])
        else:
            logger.info(log_prepend + ": \n%s", df)
    logger.info(f"File name: {file_name} outputted to {directory}")
    df.to_csv(directory + file_name)

def get_sql_df(cursor, vars, query, query_name):
    """
    Get a DataFrame object with a SQL query. 

    :param cursor cursor: Cursor object from pyodbc package.
    :param list vars: The list of string variables to use in a SQL query.
    :param str query: The SQL query 
    :param str query_name: The SQL query's name for logging purposes.
    :return: The data frame
    :rtype: DataFrame
    """
    # vars needs to be an array (or at least an iterable item)
    logger.info(f"Query Info: {query_name}; Create Sql DF for vars: {vars}")
    # after code gets the query results
    updated_query = query.format(*vars)
    # unpack values! try it out
    logging.debug(f"Execute the query for variables: {vars}")
    cursor.execute(updated_query)
    rows = cursor.fetchall()
    cols = [column[0] for column in cursor.description]
    sql_df = pd.DataFrame.from_records(rows, columns = cols)
    logging.debug(sql_df)
    return sql_df


def compare_df(df1, df2, sort_df, directory, file_name, log_cols = [], scenario_id = ""):
    """
    Compare two DataFrames, optionally sort by all columns, and output a .csv file if not matching, where "self" is df1 and "other" is df2. Returns a boolean for whether the DataFrames were equal.

    :param DataFrame df1: First DataFrame
    :param DataFrame df2: Second DataFrame
    :param boolean sort_df: If True, sorts both dataframes by their columns.
    :param str directory: Directory from the Working Directory (including \)
    :param str file_name: Name of the .csv file to output if the DFs are not equal
    :param list(str) log_cols: Optional list of column names to output in the log 
    :param str scenario_id: Optional scenario id for the logs. 
    """

    logger.debug("Start comparing the two DataFrames provided.")
    if df1.shape != df2.shape:
        # check if the dimensions are the same
        logging.error(f"df1 ({df1.shape}) and df2 ({df2.shape}) results do not have the same # of rows.")
        raise ValueError(f"df1 ({df1.shape}) and df2 ({df2.shape}) results do not have the same # of rows.")
    
    # sort first then compare
    if sort_df:
        logging.debug("Sort both DataFrames by their columns.")
        sorted_df1 = df1.sort_values(by=df1.columns.tolist()).reset_index(drop=True)
        sorted_df2 = df2.sort_values(by=df2.columns.tolist()).reset_index(drop=True)
        logging.debug(f"First DataFrame: \n {sorted_df1}")
        logging.debug(f"Second DataFrame: \n {sorted_df2}")
        # check if DFs are equal
        is_equal = sorted_df1.equals(sorted_df2)
    else:
        # check if DFs are equal
        is_equal = df1.equals(df2)

    if not is_equal: 
        # if not equal, output a csv file highlighting thd difference
        # logging.warning(f"The DataFrames were not equal for scenario: {scenario_id}.")
        # if not equal, show difference
        try:
            if sort_df:
                comparison_df = sorted_df1.compare(sorted_df2, keep_shape=True)
            else:
                comparison_df = df1.compare(df2, keep_shape=True)
            pd.set_option('display.max_rows', None)
            pd.set_option('display.max_columns', None)
            # comparison_df.set_option("display.width", 1000)
            # if not equal, all values are blank except for the ones that did not match. This can be changed through different input for the compare function
            # however, that is what the log is for. If there is an issue here, then user should check the last set of variables used for the SQL query. 
            logging.error(f"DataFrames were unequal. \n {scenario_id}")
            df_to_csv(comparison_df, file_name, directory, log_cols, f"Unequal_DataFrames_{scenario_id}")
        except Exception as e:
            logging.error(f"Error: {e}")
            raise Exception(e)
    return is_equal