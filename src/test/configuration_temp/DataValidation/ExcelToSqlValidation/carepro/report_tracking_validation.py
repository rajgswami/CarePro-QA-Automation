"""
Module Name: report_tracking_validation.py (renamed from checkReportTracking.py)
Description: Compares Report Tracking between a standard Excel requirement versus the Database
Documentation: https://confluence.evolent.com/x/jIO9K

Author: Marianne Lee
Created: 2025-05-18
"""

import inspect # this may be moved to util later
import logging
import os
from pathlib import Path
import json
import sys
sys.path.append(os.path.abspath('.'))

import pandas as pd
import numpy as np
from tkinter import Tk
from tkinter.filedialog import askopenfilename

from util.python.logging_config import setup_logging 
import util.python.df_functions as df_func
from util.python.db_connect import get_db_cursor


# rework so we can list the columns from specific to broad order and dynamically create dictionary
setup_logging()


def getFilteredDfReportTracking(excelDf, vars):
    # this could be refactored for general excel vs sql comparison later
    # conditions
    cols = ["carepro_reporttypename","RTFilterName", "carepro_specialtyname"]#,"Action Type", "carepro_destinationname"]
    reportType = excelDf[cols[0]] == vars[0] #MRA Report
    filterName = excelDf[cols[1]].str.contains(vars[1], case=False, na=False) #Pharmacy
    specialtyName = excelDf[cols[2]] == vars[2]
    # filterName = excelDf[cols[1]].str.contains("", case=False, na=False) #Pharmacy
    #actionType
    #destinationName = excelDf[]

    # filtered form
    if vars[2] == "":
        # used for general checks prior to going through each specialty's destinations
        filteredDf = excelDf[reportType & filterName]
    else:
        if vars[2] == "Oncology":
            # Oncology with specific purchase type
            filteredDf = excelDf[reportType & filterName & specialtyName]
        else:
            # Non-Oncology (no purchase type filter)
            filteredDf = excelDf[reportType & specialtyName]
    filteredDf_reset = filteredDf.reset_index(drop=True)
    # cannot compare if indices are not reset because they keep the indices (so you'd be comparing row 39 index in the Excel DF to 0 index for the sql DF)
    return filteredDf_reset


def getSubjectLine(vars, baseSubject, destination, env):
    # can get vars because value from that row is comma separated. vars = *(that cell) to get list of those values
    # for manual forward, there is no eligibility (but they use the same integers for the first three subject line variable options)
    subjectVarDict = {"Network": "0",
                    "Request Type": "1",
                    "Payer": "2",
                    "Eligibility": "3"}
    qaSubjectLineString = "- QA Only -"
    varStr = ""
    for v in vars:
        varStr += f"{{{subjectVarDict[v]}}} "

    if env == "qa":
        finalSubject = f"{varStr}{baseSubject} {qaSubjectLineString} {destination}"
    else:
        #TODO: double check this later also can turn into ternary
        finalSubject = f"{varStr}{baseSubject} {destination}"
    return finalSubject


def update_qa_create_and_store_subject_line(subject):
    # need to repeat until 100 characters total
    # can remove when bug fixed
    qa_string = " - QA Only - "
    char_needed = 100 - len(subject)
    repeat_times = char_needed // len(qa_string) + 1
    updated_subject = subject + (qa_string * repeat_times)
    return updated_subject[:100]
    

def main():
    logging.info("Start script")

    caller_frame = inspect.stack()[1]
    caller_file = caller_frame.filename
    caller_directory = os.path.dirname(caller_file)

    user_input_file_name = "report_tracking_validation_user_variables.json"
    input_folder = f"{caller_directory}/test-inputs/"
    special_prefix = r"\\?\\" # needed for long path names on windows
    output_folder = special_prefix + f"{caller_directory}\\validation-output\\"
    Path(output_folder).mkdir(parents=False, exist_ok=True)
    ## user options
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
    verify_multiple_networks = user_vars["multiple_networks"] # False if only want to verify one payer/network combo, otherwise, list them in payer_network_list.xlsx
    reportTrackingReqExcel = user_vars["requirement_file"]
    useFileDialogWindow = user_vars["use_file_selector"] # True if you want the file select window (may get used later)
    effectiveDate = f"'{user_vars["effective_date"]}'" #TODO: what do?
    module = "ReportTracking"
    has_cardio = user_vars["specialty"]["cardiology"]
    has_radonc = user_vars["specialty"]["radiation_oncology"]
    has_medonc = user_vars["specialty"]["oncology"]

    # Adding this log to clearly show user options in the log
    logging.info("Specialty selections for verification per user settings:")
    if has_cardio:
        logging.info("Cardiology specialty will be included in the verification.")
    else:
        logging.info("Cardiology specialty will NOT be included in the verification.")
    
    if has_radonc:
        logging.info("Radiation Oncology specialty will be included in the verification.")
    else:
        logging.info("Radiation Oncology specialty will NOT be included in the verification.")
    
    if has_medonc:
        logging.info("Oncology specialty will be included in the verification.")
    else:
        logging.info("Oncology specialty will NOT be included in the verification.")

    ## end of user options

    cursor = get_db_cursor(env)
    
    with open(caller_directory+ '/sql-queries/get_report_tracking.sql', 'r') as f:
        reportTrackingQuery = f.read()
    


    # need to update this for specialty specific report type labels? # TODO
    excelToSqlReportDict = {
        "Approvals": "MRA Report",
        "Clinical Trials": "ClinicalTrialReport",
        "Discontinue Treatment Requests": "Discontinue Treatment",
        "Voided Treatment Requests": "Discontinue Treatment",
        "Cancelled Treatment Requests": "Discontinue Treatment",
        "Treatment Start Date Change": "NotifyPayerTSD",
        "Withdraw Treatment Request": "Withdrawal Letter",
        "ProviderWithdrawal": "Provider Withdrawal Letter",
        "RAD": "CreateRADTask",
        "TPR": "CreateRADTask",
        "CTR Transfer Notification (Out of Scope, all conditions)": "CTR Transfer Notification",
        "OOSTransferNotification": "OOS Transfer Notification",
        "Manual Forward (Out of Scope)": "Manual Forward"
    }

    # create dataframe with index as report type and columns as specialty
    # value is the subject line for create and store
    index_excel_create_and_store_subject = ["Approvals", "Clinical Trials", "Discontinue Treatment Requests", "Voided Treatment Requests", "Cancelled Treatment Requests", "Treatment Start Date Change", "Withdraw Treatment Request", "ProviderWithdrawal", "RAD", "TPR", "CTR Transfer Notification (Out of Scope, all conditions)", "OOSTransferNotification", "Manual Forward (Out of Scope)"]
    columns_excel_create_and_store_subject = ["Oncology", "Radiation Oncology", "Cardiology"]
    data_excel_create_and_store_subject = np.array([["APPROVAL NOTIFICATION -", "APPROVAL NOTIFICATION -", "APPROVAL NOTIFICATION"],
                                                    ["CLINICAL TRIAL -", "CLINICAL TRIAL", ""],
                                                    ["Discontinue Treatment", "Discontinue Treatment", "Discontinue Treatment"],
                                                    ["Void Treatment", "Void Treatment", "Void Treatment"],
                                                    ["Cancel  Treatment", "Cancel Treatment", "Cancel Treatment"],
                                                    ["Treatment Start Date Has Been Changed", "Treatment Start Date Has Been Changed", "Treatment Start Date Has Been Changed"],
                                                    ["WITHDRAW NOTIFICATION", "WITHDRAW NOTIFICATION", "WITHDRAW NOTIFICATION"],
                                                    ["WITHDRAW NOTIFICATION", "WITHDRAW NOTIFICATION", "WITHDRAW NOTIFICATION"],
                                                    ["RECOMMENDED ADVERSE DETERMINATION", "RECOMMENDED ADVERSE DETERMINATION", "RECOMMENDED ADVERSE DETERMINATION"],
                                                    ["TREATMENT PLAN REVIEW", "TREATMENT PLAN REVIEW", "TREATMENT PLAN REVIEW"],
                                                    ["OUT OF SCOPE REQUEST -", "OUT OF SCOPE REQUEST -", "OUT OF SCOPE REQUEST -"],
                                                    ["OUT OF SCOPE REQUEST -", "OUT OF SCOPE REQUEST -", "OUT OF SCOPE REQUEST -"],
                                                    ["OUT OF SCOPE REQUEST", "OUT OF SCOPE REQUEST -", "OUT OF SCOPE REQUEST -"]])
    # print(data_excel_create_and_store_subject.shape)
    df_excel_create_and_store_subject = pd.DataFrame(data=data_excel_create_and_store_subject,index=index_excel_create_and_store_subject, columns=columns_excel_create_and_store_subject)
    # there seems to be a bug where -QA Only- is appended until character limit hits 100

    # below dictionary is needed for rows that have duplicate SqlReportTypes 
    excelToFilterDict = {
        "Discontinue Treatment Requests": "Discontinue",
        "Voided Treatment Requests": "Void",
        "Cancelled Treatment Requests": "Cancel",
        "RAD": "RAD",
        "TPR": "TPR"
    }
    
    
    # Read in requirements and update the Dataframe to loop through all report types
    logging.info(f"Read in report tracking requirements from Excel file: {reportTrackingReqExcel}")
    dfReportTrackingReq = pd.read_excel(input_folder + reportTrackingReqExcel, sheet_name="Report Tracking", header=1)
    dfReportTrackingReq.index = dfReportTrackingReq["Report Type"] 
    # now duplicate the rows that have multiple sql report types
    dfReportTrackingReq.loc["OOSTransferNotification"] = dfReportTrackingReq.loc["CTR Transfer Notification (Out of Scope, all conditions)"]
    dfReportTrackingReq.loc["ProviderWithdrawal"] = dfReportTrackingReq.loc["Withdraw Treatment Request"]

    # Add sql report types column
    dfReportTrackingReq["SqlReportType"] = dfReportTrackingReq.index.map(excelToSqlReportDict)
    dfReportTrackingReq.to_csv(output_folder + "reportTrackingReq.csv")

    destinationColumnNames = dfReportTrackingReq.columns.tolist()[5:10]

    filterCategory = ("Pharmacy", "Medical", "Combo")
    # pharmacyDef = {"carepro_haspartboral": "false", "carepro_haspartbnonoral": "false", "carepro_haspartd": "true"}
    pharmacyList = [("carepro_haspartboral", "false"),("carepro_haspartbnonoral", "false"),("carepro_haspartd", "true")]
    medicationList = [("carepro_haspartd", "false")]

    validActionTypesList = ["Create and Store", "Email", "Fax"]

    if verify_multiple_networks == False:
        # then get the payer/network from the excel report tracking requirement file
        req_payer = [dfReportTrackingReq["Payer"].iloc[0].strip()]
        req_network = [dfReportTrackingReq["Network"].iloc[0].strip()]
    else:
        # then get the payer/network from the payer_network_list.xlsx file
        payerNetworkExcel= "payer_network_list.xlsx"
        payerNetworkSheetName = "Sheet1"
        dfPayerNetwork = pd.DataFrame()
        dfPayerNetwork = pd.read_excel(input_folder + payerNetworkExcel, sheet_name=payerNetworkSheetName, header=0)
        # print(dfPayerNetwork)
        # 'Payer Name' , 'Network Name'
        req_payer = dfPayerNetwork[" Payer Name"].tolist()
        req_network = dfPayerNetwork[" Network Name"].tolist()
        logging.debug(f"Payer list: {req_payer}")
        logging.debug(f"Network list: {req_network}")
        if len(req_payer) != len(req_network):
            logging.error("The number of payers and networks in the payer_network_list.xlsx file do not match! Update the file so they match.")
            raise Exception("The number of payers and networks in the payer_network_list.xlsx file do not match!")


    for i in range(0, len(req_network)):
        # cycle through payer/network
        payer = req_payer[i].strip()
        network = req_network[i].strip()
        logPayerNetworkFileName = f"{payer}_{network}_"
        # effectiveDate = "GETDATE()"
        logging.info(f"Starting verification for payer: {payer} and network: {network} and effective date: {effectiveDate}")
        reportTrackingQueryDf = pd.DataFrame() #initiate
        df_func.get_sql_df
        reportTrackingQueryDf = df_func.get_sql_df(cursor, [effectiveDate, payer,network], reportTrackingQuery, "ReportTrackingQuery")
        # outputCsv(reportTrackingQueryDf, "sql_result.csv", output_folder)
        if reportTrackingQueryDf.empty:
            logging.error("No SQL result! Empty DataFrame.")
            continue
        
        # check action types are only Create and Store, Email, or Fax
        if not reportTrackingQueryDf["Action Type"].isin(validActionTypesList).all():
            logging.error(f"There is an invalid action type that is not in the list: {validActionTypesList}")
        
        # check Create and Store only has dynamic subject line = 0 , and all others are 1
        # assuming that whenever there is a report tracking destination, there is also a dynamic subject line
        # createAndStoreDf = reportTrackingQueryDf[(reportTrackingQueryDf["Action Type"] == "Create and Store")]

        # in this case, any action type with email/fax has dynamic subject line = 1 and destination = Payer Email or Payer Fax
        # and Create and Store has dynamic subject line = 0 and payer email destination (for some reason?)
        # the below condition checks that for all rows, these cases are true
        actionTypeCond = (
            ((reportTrackingQueryDf["Action Type"] == "Create and Store") & (reportTrackingQueryDf["carepro_dynamicsubjectline"] == 0) & (reportTrackingQueryDf["carepro_destinationname"] == "Payer Email")) | 
            ((reportTrackingQueryDf["Action Type"] == "Email") & (reportTrackingQueryDf["carepro_dynamicsubjectline"] == 1) & (reportTrackingQueryDf["carepro_destinationname"] == "Payer Email")) |
            ((reportTrackingQueryDf["Action Type"] == "Fax") & (reportTrackingQueryDf["carepro_dynamicsubjectline"] == 1) & (reportTrackingQueryDf["carepro_destinationname"] == "Payer Fax"))
        )
        if not actionTypeCond.all():
            # TODO: update eventually? Refactor 
            invalid_rows = reportTrackingQueryDf[~actionTypeCond]
            cols = ["carepro_specialtyname","carepro_reporttypename", "Action Type", "carepro_dynamicsubjectline", "carepro_destinationname"]
            err = "Invalid_ActionType-DynamicSubjectLine-DestinationName"
            fname = logPayerNetworkFileName + err + f"_{module}.csv" 
            logging.error(f"Action Type, Dynamic Subject Line, or Destination Name is incorrect for some rows in {payer}, {network}.")
            df_func.df_to_csv(invalid_rows, fname, output_folder, cols, err)
            # outputCsv(invalid_rows, fname, output_folder, cols, err)

        for xlReportType in dfReportTrackingReq.index:
        # for xlReportType in ["Approvals"]:
        # for xlReportType in ["Cancelled Treatment Requests"]:
        # for xlReportType in ["OOSTransferNotification"]:
        # for xlReportType in ["Manual Forward (Out of Scope)"]:
            # cycles through each of the excel requirement rows
            logging.info(f"{payer}, {network}: Check report {xlReportType}")
            report = dfReportTrackingReq["SqlReportType"][xlReportType]
            reportLogName = xlReportType.split("(")[0]
            subjectVars = [var.strip() for var in dfReportTrackingReq["Subject Line Variables"][xlReportType].split(",")]

            reportFilt = ""
            # filt works for separating by purchase type (medical for example) or for reports that need further separation like void/cancel/discontinue
            if dfReportTrackingReq["SqlReportType"][xlReportType] == "Discontinue Treatment" or dfReportTrackingReq["SqlReportType"][xlReportType] == "CreateRADTask":
                # filtering for the sql entries related to current row of report tracking
                reportFilt = excelToFilterDict[xlReportType]
            originalDf = getFilteredDfReportTracking(reportTrackingQueryDf, [report, reportFilt, ""])
            # can use this to check attributes later
            # df.to_csv("temp/og.csv")
            
            df = originalDf.drop_duplicates(subset=["carepro_reporttrackingauthrequestfilterid", "carepro_reportactionid"])
            # reducedDf.to_csv("temp/new.csv")

            # non-specialty-specific but report-specific checks
            # check route to queue/attach all documents (same across entire report level)
            isRouteToQueue = 0
            isAttachAllDocuments = 0
            if report in ["CreateRADTask", "Manual Forward", "CTR Transfer Notification", "OOS Transfer Notification"]:
                isAttachAllDocuments = 1
            cond = (
                (df["carepro_routetoqueue"] == isRouteToQueue) &
                (df["carepro_attachalldocuments"] == isAttachAllDocuments)
            )
            if not cond.all(): 
                invalid_rows = df[~cond]
                cols = ["carepro_specialtyname","carepro_reporttypename", "carepro_routetoqueue", "carepro_attachalldocuments"]
                # logging.error(f"Route To Queue or Attach All Documents is incorrect for some rows in {payer}, {network}, Report {reportLogName}")
                err = f"Invalid_{reportLogName}-RouteToQueue-AttachAllDocuments"
                fname = logPayerNetworkFileName + err + f"_{module}.csv"
                # logging.info(f"File name: {fname}")
                # .to_csv(outputFolder + fname)
                # outputCsv(invalid_rows, fname, output_folder, cols, err)
                df_func.df_to_csv(invalid_rows, fname, output_folder, cols, err)


            for destinationCol in destinationColumnNames:
                # TODO:  Double check how create and store works for the data package 
                # observation: no records for empty cardio/radonc; but for empty Medical Benefit, there is create and store

                cat = destinationCol.split()[0]
                specialty = ""
                if cat in filterCategory:
                    specialty = "Oncology"
                    if not has_medonc:
                        logging.debug(f"Skipping Oncology specialty as per user input.")
                        continue
                    if report == "Manual Forward":
                        if cat == "Medical":
                            cat = ""
                            # filter is "" because Manual Forward does not split by purchase type
                        else:
                            continue # only need to evaluate manual forward once under oncology since purchase types are not recorded in Manual Forward
                elif cat == "Cardio":
                    specialty = "Cardiology"
                    if not has_cardio:
                        logging.debug(f"Skipping Cardiology specialty as per user input.")
                        continue
                elif cat == "RadOnc":
                    specialty = "Radiation Oncology"
                    if not has_radonc:
                        logging.debug(f"Skipping Radiation Oncology specialty as per user input.")
                        continue

                logging.debug(
                    f"Start verification for report {xlReportType}, specialty {specialty}"
                    + (f", purchase type {cat}" if cat else "")
                    )
                
                # filters further for purchase type and specialty from specific report 
                catDf = getFilteredDfReportTracking(df, [report, cat, specialty])

                # assumption is that the destinations are separated by \n
                # TODO: fix whenenver Create and Store behavior by data package is clear. For now, this is coded for the user story
                actions = []
                subjectLines = []
                if pd.isna(dfReportTrackingReq[destinationCol][xlReportType]):
                    # if the requirements destination cell is empty
                    actions.append("Create and Store")
                    create_and_store_subject = df_excel_create_and_store_subject.at[xlReportType, specialty]
                    if env == "qa":
                        create_and_store_subject = update_qa_create_and_store_subject_line(create_and_store_subject)
                    subjectLines.append(create_and_store_subject)
                    # subjectLines.append(excelToCreateAndStoreSubjectDict[xlReportType]) # update dict to have specialty-specific Create and Store
                    # subjectLines will also remain empty
                    logging.debug(f"{payer}, {network}, {reportLogName}, {cat}, {actions}")
                else:
                    # get actions list and destinations list
                    requirementDests = [d.strip() for d in str(dfReportTrackingReq[destinationCol][xlReportType]).split("\n")]
                    for r, dest in enumerate(requirementDests):
                        if dest[-2:] == ".0":
                            requirementDests[r] = dest.rstrip('0').rstrip('.')
                            dest = requirementDests[r]
                        subjectLines.append(getSubjectLine(subjectVars, dfReportTrackingReq["Subject Line"][xlReportType], dest, env))
                        if "@" in dest:
                            actions.append("Email")
                        else:
                            actions.append("Fax")
                    logging.debug(f"{payer}, {network}, {reportLogName}, {cat}, total destinations: {len(requirementDests)}, and destination result: {requirementDests}")
                    # print(actions)
                    # print(subjectLines)

                # if report == "Manual Forward" or 1==1: # lol 
                    #ordered by actiontypename, attributeidname 
                if (catDf.shape[0] != len(actions)): 
                    # number of destinations should be equal to number of rows
                    logging.warning(f"{xlReportType} was expecting {len(actions)} rows for Payer: {payer}, Network: {network}, Category: {cat}. Instead, it has: {catDf.shape[0]} rows.")
                    errLog = f"{cat}_{reportLogName}-NonMatchingNumberOfDestinationsRows"
                    fname = logPayerNetworkFileName + errLog + f"_{module}.csv"
                    df_func.df_to_csv(catDf, fname, output_folder,log_prepend=errLog)
                else:
                    # Verify 1 row for each destination
                    # mfComb = []
                    for i in range(0, len(actions)):
                    #     mfComb.append((subjectLines[i], actions[i]))
                    # for s, a in mfComb:
                        # count = ((catDf["Subject"] == subjectLines[i]) &
                        #         (catDf["Action Type"] == actions[i]) &
                        #         (catDf["carepro_attributeidname"].isnull())).sum()
                        count = ((catDf["Subject"] == subjectLines[i]) &
                                (catDf["Action Type"] == actions[i])).sum()
                        if count != 1: # or "lol" != "lmao":
                            # reportTypeDf.to_csv(f'temp/{report}_tempFilteredDf.csv')
                            logging.error(f"For {xlReportType}, in {payer}, {network}, {cat}, requirements expected 1 row for the action {actions[i]} and subject: {subjectLines[i]} but found {count} rows.")
                            errLog = f"{cat}_{reportLogName}-{actions[i]}-{i}-ExpectingOneRowPerDestination"
                            fname = f"{payer}_{network}_{errLog}.csv"
                            df_func.df_to_csv(catDf, fname, output_folder, ["carepro_specialtyname","carepro_reporttypename", "RTFilterName","Action Type", "Subject"], errLog)
            
                # check attributes?
                # all manual forward attribute ids should be null


                # else:
                    # All other reports aside from Manual Forward are split by Pharmacy/Combo/Medical 

                    # check correct subject line for each report
                    # for each report type
                    # have case for action type = Email, subject line = xyz email

                    # catDf.to_csv(f"temp/{payer}_{network}_{reportLogName}_noCat_FilteredDf.csv")
                    
    logging.info("End of script")

    



if __name__ == "__main__":
    main()