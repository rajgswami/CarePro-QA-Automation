"""
Module Name: db_connect.py
Description: This script provides a common method to connect to the SQL databases for data validation projects.
See sla_validation.py for an example on how to use this file.

Author: Marianne Lee
Created: 2025-08-13
"""

import inspect
import json
import logging
import os 
import pyodbc

logger = logging.getLogger(__name__)

def get_db_cursor(env):

    # Get caller script file path
    caller_frame = inspect.stack()[1]
    caller_file = caller_frame.filename
    caller_directory = os.path.dirname(caller_file)

# Connect to the database
    logger.debug("Connect to database")
    creds_file_name = f"{caller_directory}/config/db_credentials.json"
    env_file_name = f"{caller_directory}/config/db_connections.json"

    try:
        with open(creds_file_name, 'r') as f:
            logging.debug("Open file for sql creds")
            cred = json.load(f)
    except FileNotFoundError as e:
        logging.error(f"File path {creds_file_name} not found!")
        raise Exception(e)
    except Exception as e1:
        logging.error(f"{e1}")
        raise Exception(e1)
    try:
        with open(env_file_name, 'r') as f:
            logging.debug("Open file for environment configurations")
            sqlConfig = json.load(f)
    except FileNotFoundError as e:
        logging.error(F"File path '{env_file_name}' not found!")
        raise Exception(e)
    except Exception as e1:
        logging.error(f"{e1}")
        raise Exception(e1)
    
    server = sqlConfig[env]["server"]
    user = cred["user"]
    pw = cred["password"]
    db = sqlConfig[env]["db"]
    driver = cred["sqlDriver"]

    # sql connection via pymssql (slightly different from pyodbc)
    # conn = pymssql.connect(server, user, pw, db)
    # cursor = conn.cursor(as_dict=True)

    # new sql connection method
    if env == "qa":
        connStrParam = f"SERVER={server};DATABASE={db};UID={user};PWD={pw};Trusted_Connection=yes;"
    else:
        connStrParam = f"SERVER={server};DATABASE={db};UID={user};PWD={pw};Trusted_Connection=yes;ApplicationIntent=ReadOnly;"
    # need to use your local driver
    # Go to Control Panel > Search ODBC > Set up ODBC data sources (64-bit) > Drivers tab > copy the ODBC Driver into the credentials
    conn = pyodbc.connect("DRIVER={" + driver + "};" + connStrParam)
    cursor = conn.cursor()

    logging.debug("Created cursor for SQL queries")
    logging.info(f"Connected to DB: {db}")
    return cursor




