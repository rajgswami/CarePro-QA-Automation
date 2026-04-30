"""
Author: Marianne Lee
Date: 2024-11-19
Description: This is a python script used to verify all production reason codes are represented in the QA environment, 
including all the ones refactored from "All Payer" and/or "All Specialty" into specific Payers/Specialties.
(For example, if a reason code had "All Specialty", then the same reason codes need to repeated for all available 
specialties that we support in Auth Request submissions. This code will be refactored for general reason code validations in the future.

"""
# using seleniumEnv conda environment 
import logging
import pymssql
import json


logging.basicConfig(filename= 'reasonCodeCompare.log',
                    filemode='w',
                    format='[%(asctime)s] %(levelname)s - %(message)s',
                    # level=logging.DEBUG,
                    level=logging.INFO,
)

def isExist(myRow, myDiction, level):
    myCols = ["Payers","Specialty","AvailableAction"]
    if level == 2:
        try:
            blah = myDiction[myRow[myCols[0]]][myRow[myCols[1]]][myRow[myCols[2]]] 
            return True
        except KeyError:
            return False
    elif level == 1:
        try:
            blah = myDiction[myRow[myCols[0]]][myRow[myCols[1]]] 
            return True
        except KeyError:
            return False
    elif level == 0:
        try:
            blah = myDiction[myRow[myCols[0]]]
            return True
        except KeyError:
            return False

def addPayerSpecialty(row, myDict, myCols):
    logging.debug("Start addPayerSpecialty")
    logging.debug(row)
    if isExist(row, myDict, 0):
        if isExist(row, myDict, 1):
            # does not matter if 2nd level key already exists
            myDict[row[myCols[0]]][row[myCols[1]]][row[myCols[2]]] = 0
        else:
            # specialty key does not exist yet
            myDict[row[myCols[0]]][row[myCols[1]]] = {}
            myDict[row[myCols[0]]][row[myCols[1]]][row[myCols[2]]] = 0
    else:
        # payer key does not exist yet
        myDict[row[myCols[0]]] = {}
        myDict[row[myCols[0]]][row[myCols[1]]] = {}
        myDict[row[myCols[0]]][row[myCols[1]]][row[myCols[2]]] = 0
    return myDict

def collectVariables(cursor, table, payerList, specialtyList):
# def collectVariables(cursor, col, table):
    # logging.info(f"Collect \"{col}\" variables from {table}")
    # work on this later. This is lower priority. I'm thinking of making a nested dictionary from the query result (so instead of all specialty or all payer, replace with the "all value")
    # can get the all specialty or all payer values from sql query  (get all distinct from payer column / specialty column)
    myDict = {}
    #TODO: can have a list of exceptions instead
    query = '''
        select Payers, Specialty, AvailableAction
    from {}
    where Payers not in ('Nebraska Total Care', 'Health Net')
    group by Payers, Specialty, AvailableAction
    order by Payers, Specialty, AvailableAction;

    '''
    updateQuery = query.format(table)
    cursor.execute(updateQuery)
    varArr = list(cursor.fetchall())
    # create nested dictionary (Payer: Specialty : AvailableAction)
    myCols = ["Payers","Specialty","AvailableAction"]

    for row in varArr:
        #  row would have structure of {"Payers": , "Specialty":, "AvailableAction":}
        # need to add all combinations any time there is All Payer and/or All Specialty
        # TODO: make a better version of this later that dynamically does the same thing as long as you provide list of keys (also requires updating isExist)
            # since this is also used in the medication list checker py script
        # TODO: consider refactor later
        if row[myCols[0]] == "All Payer" and row[myCols[1]] == "All Specialties":
            logging.debug("Row with All Payer and Specialty")
            for p in payerList:
                for s in specialtyList:
                    newRow = {}
                    newRow = {myCols[0]: p, myCols[1]: s, myCols[2]: row[myCols[2]]}
                    myDict = addPayerSpecialty(newRow, myDict, myCols)
        elif row[myCols[0]] == "All Payer":
            logging.debug("Row with All Payer")
            for p in payerList:
                    newRow = {}
                    newRow = {myCols[0]: p, myCols[1]: row[myCols[1]], myCols[2]: row[myCols[2]]}
                    myDict = addPayerSpecialty(newRow, myDict, myCols)
                    
        elif row[myCols[1]] == "All Specialties":
            logging.debug("Row with All Specialties")
            for s in specialtyList:
                    newRow = {}
                    newRow = {myCols[0]: row[myCols[0]], myCols[1]: s, myCols[2]: row[myCols[2]]}
                    myDict = addPayerSpecialty(newRow, myDict, myCols)
        else:
            logging.debug("Row with specific payer")
            newRow = {}
            newRow = {myCols[0]: row[myCols[0]], myCols[1]: row[myCols[1]], myCols[2]: row[myCols[2]]}
            myDict = addPayerSpecialty(newRow, myDict, myCols)

    with open("variableDict.json", "w") as f:
        json.dump(myDict, f, indent=4)
    return myDict
                   

def getReasonCodes(cursor, table, payer, specialty, action):
    logging.debug(f"Start useSQLQuery for payer {payer}, specialty {specialty}, action {action}, and for table {table}")
    newArr = []
    # TODO: move opening this file and reading the query out into a global variable. 
    # just need to update each time in this function instead of opening the file every time
    ## Important query note: order of columns must match order of sorting (ascending) from the query because the algorithm is designed based on that assumption

    with open('reasonsQuery.txt', 'r') as f:
        logging.debug("Open file for sql query")
        query = f.read()
    updatedQuery = query.format(table, payer, specialty, action)
    logging.debug("Execute the query")
    cursor.execute(updatedQuery)
    # this design needs improving
    newArr = list(cursor.fetchall())
    return newArr

def updateStr(s):
    return "" if s is None else str(s)

def compareArrays(qa, prod, logText):
    logging.debug("Start comparing the two arrays")
    # Because I am constrained by time, using brute force method (sorting EVERY column except for the main variables used for getting the Reason Codes)
    # TODO: Refactor code later

    # this is added each time there is a discrepancy, so that way we can compare other rows
    qaIndex = 0 
    prodIndex = 0
    isQaOutOfIndex = False
    isProdOutOfIndex = False
    trackIssueProdRow = []
    trackIssueQaRow = []
    numberOfIssues = 0
        # add index or entire row?  why not both *shrugs*  (will be an arr holding a duplex)
        # will have index (which probably doesn't matter at all) and then all the rows, including the guids that data engineer wants
    
    if len(prod) != len(qa): 
        logging.warning("The number of rows do not match.")
        if len(qa) == 0:
            logging.debug("QA database had 0 reason codes with this combination.")
            # if length = 0 in qa query, add everything to trackIssueProdRow
            isQaOutOfIndex = True
            # code later will add all "remaining" prod codes
        elif len(prod) == 0:
            # impossible with how the code is set up, but I will leave this here in case I think of anything
            # maybe needs to change for eventual excel vs database compare
            pass

    while prodIndex < len(prod) and qaIndex < len(qa):
        logging.debug(f"Prod Row {prodIndex} with info:\n {prod[prodIndex]}")

        for k in prod[prodIndex]:
            if k == "carepro_availableactionstatusreasoncodeId":
                # this is the first column that does not need to be compared
                # if k is the guid header, then move on because this means we've matched everything???                
                # alternatively, I can count the rows and just have a for k in range([index of guid]) instead of this if 
                # break out of k loop so we don't compare unnecessary headers
                prodIndex += 1
                qaIndex += 1
                # what if we ended on a match, but there's still more to compare? 
                if prodIndex == len(prod):
                    isProdOutOfIndex = True
                if qaIndex == len(qa):
                    isQaOutOfIndex = True
                break

            if prod[prodIndex][k] is None and qa[qaIndex][k] is None:
                logging.debug(f"Column {k} is NoneType in both Prod and QA")
                # check for null matches because > < does not work with string and None (TypeError)
                # don't really need this now with the updateStr function, but I can refactor later
                    # actually, what if there is a string value that is literally "None" rather than NoneType? 
                prod[prodIndex]["isMatched"] = True
                qa[qaIndex]["isMatched"] = True
            elif updateStr(prod[prodIndex][k]).lower() > updateStr(qa[qaIndex][k]).lower():
                # this needs to be turned to all lower case for both because python string comparison IS case sensitive, while SQL's is not
                logging.debug(f"Prod value is greater than QA value for column {k}, extra QA reason code: \n Prod val: {prod[prodIndex][k]} vs {qa[qaIndex][k]}")
                # if value of prod is greater than qa, this means that it's possible some extra qa entry got added in 
                # add issue qa row
                trackIssueQaRow.append((qaIndex, qa[qaIndex]["ReasonCode"], qa[qaIndex]["carepro_availableactionstatusreasoncodeId"], qa[qaIndex]["carepro_AvailableActionToStatusReasonCodeId"] ))
                qaIndex += 1
                numberOfIssues += 1
                if qaIndex == len(qa):
                    isQaOutOfIndex = True
                # stop current comparison - break out of k
                break
            elif updateStr(prod[prodIndex][k]).lower() < updateStr(qa[qaIndex][k]).lower():
                logging.debug(f"Prod value is less than QA value for column {k}, prod reason code missing from QA: \n Prod val: {prod[prodIndex][k]} vs {qa[qaIndex][k]}")
                # if value of prod is less than qa, then it's possible a qa entry is missing. Add to log and skip to next prod row. also add to the additional qaIndex rows
                # need to add the issue prod reason code to tracking arr before moving on
                # trackIssueProdRow.append((prodIndex, prod[prodIndex]))
                trackIssueProdRow.append((prodIndex, prod[prodIndex]["ReasonCode"], prod[prodIndex]["carepro_availableactionstatusreasoncodeId"], prod[prodIndex]["carepro_AvailableActionToStatusReasonCodeId"] ))
                prodIndex += 1
                numberOfIssues += 1
                if prodIndex == len(prod):
                    isProdOutOfIndex = True
                # stop current comparison - break out of k
                break
            else:
                logging.debug(f"Values are equal")
                # TODO Goal 3: prevent any duplicates? maybe add some additional key before all of this logic to both dictionaries (isMatched)
                # prod[prodIndex]["isMatched"] = True
                # qa[qaIndex]["isMatched"] = True
                # the reason I don't have the if case for prod/qa out of index here is because the length checking in the while loop would break out anyway.
                # the only time I care about out of index is if only one list has reached out of index
    if isQaOutOfIndex:
        # reached end of Qa but not Prod
        # record rest of prod list
        for i in range(prodIndex, len(prod)):
            trackIssueProdRow.append((i, prod[i]["ReasonCode"], prod[i]["carepro_availableactionstatusreasoncodeId"], prod[i]["carepro_AvailableActionToStatusReasonCodeId"] ))
            numberOfIssues += 1
    if isProdOutOfIndex:
        # reached end of Prod but not Qa
        # record rest of qa list
        for j in range(qaIndex, len(qa)):
            trackIssueQaRow.append((j, qa[j]["ReasonCode"], qa[j]["carepro_availableactionstatusreasoncodeId"], qa[j]["carepro_AvailableActionToStatusReasonCodeId"]))
            numberOfIssues += 1
    if len(trackIssueProdRow) > 0: 
        prodTotal = len(trackIssueProdRow)
        # logging.error(f"Prod Codes Missing for {logText} - {prodTotal} total: \n {trackIssueProdRow}")
        logging.error(f"Prod Codes Missing for {logText} - {prodTotal} total: \n")
        for t in trackIssueProdRow:
            logging.info(t)
    if len(trackIssueQaRow) > 0:
        qaTotal = len(trackIssueQaRow)
        # logging.error(f"Extra QA Codes for {logText} - {qaTotal} total: \n {trackIssueQaRow}")
        logging.error(f"Extra QA Codes for {logText} - {qaTotal} total: \n")
        for u in trackIssueQaRow:
            logging.info(u)
    return numberOfIssues


def main():
    logging.info("Start script")
    howMany = 0
    qaHowMany = 0
    # Connect to the database
    logging.debug("Connect to database")
    with open('sqlCreds.json', 'r') as f:
        # move this out later so it only loads once
        logging.debug("Open file for sql creds")
        cred = json.load(f)
    dbInfo = {
        "server": "qasqlcore.headquarters.newcenturyhealth.com",
        "user": cred["user"],
        "password": cred["password"]
    }
    server = dbInfo['server']
    user = dbInfo['user']
    pw = dbInfo['password']
    conn = pymssql.connect(server, user, pw, "NCH_QA_MSCRM")
    cursor = conn.cursor(as_dict=True)
    logging.debug("Created cursor for SQL queries")
    
    # can replace this later with dynamic script for collecting all options
    specialtyList = ["Cardiology", "Imaging", "Oncology", "Radiation Oncology", "Surgical Oncology"]
    # get all Payers
    payerQuery = '''
    select distinct Payers from AllReasoncodes_fromProd
    where Payers not in ('All Payer', 'Nebraska Total Care', 'Health Net')
    group by Payers
    order by Payers;
    '''
    cursor.execute(payerQuery)
    rawProdPayersList = list(cursor.fetchall())
    # need to make this a list of payer strings. Right now this is a list of dict of payers
    prodPayersList = []
    for d in rawProdPayersList:
        prodPayersList.append(d["Payers"])

    # headers = ["AvailableAction", "Specialty", "Payers"]
    varDict = {}
    ## comment out when not running loop
    varDict = collectVariables(cursor, "AllReasoncodes_fromProd", prodPayersList, specialtyList)
    
    # comment out when running loop
    # prodArray = getReasonCodes(cursor, "AllReasoncodes_fromProd", "Health Net",  "Cardiology", "Change Status - FLR To CR")
    # qaArray = getReasonCodes(cursor, "AllReasoncodes_fromQA", "Health Net",  "Cardiology", "Change Status - FLR To CR")
    # easierToReadInLogs = "Health Net | Cardiology | Change Status - FLR To CR"
    # compareArrays(qaArray, prodArray, easierToReadInLogs)
    # next, loop through all variables
    countVariables = 0
    issuesDict = {} # issues by payer
    for p in varDict:
        for s in varDict[p]:
            for a in varDict[p][s]:
                logging.debug(f"Start variable combo for payer {p}, specialty {s}, action {a}")
                prodArray = getReasonCodes(cursor, "AllReasoncodes_fromProd", p, s, a)
                howMany += len(prodArray)
                qaArray = getReasonCodes(cursor, "AllReasoncodes_fromQA", p, s, a)
                qaHowMany += len(qaArray)
                easierToReadInLogs = f"{p} | {s} | {a}"
                totalIssues = compareArrays(qaArray, prodArray, easierToReadInLogs)
                countVariables += 1
                if totalIssues > 0:
                    try:
                        issuesDict[p] = issuesDict[p] + totalIssues
                    except:
                        issuesDict[p] = totalIssues


                # pass


    logging.info(f"Total number of variable combinations: {countVariables}")
    logging.info(f"Total of {howMany} prod rows fetched")
    logging.info(f"Total of {qaHowMany} qa rows fetched")
    logging.info(f"Total issues found by payer: {issuesDict}")


    logging.info("Completed script")


if __name__ == "__main__":
    main()