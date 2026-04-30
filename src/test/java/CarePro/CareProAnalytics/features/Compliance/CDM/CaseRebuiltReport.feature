@CDMReports-NoTouch 
Feature: BI Portal Report Validation

Background: Initial set up before executing each scenario
* call read('classpath:CarePro/Common/features/CommonFeatures/BackgroundSetUp.feature@analytics') {username: #(VAR.CDMUser),password:#(VAR.CDMPassword)}

@CaseRebuiltReport
Scenario: BI Portal Report- Case Rebuilt Report
  * Ele(span.partTxt,"BI Portal Reports").click()
  * Ele(span.partTxt,"Compliance").waitFor().click()
  * Ele(span.partTxt,"CDM").waitFor().click()
  * Ele(span.partTxt,"CDM REPORT PORTAL").waitFor().click()
  * switchFrame("iframe[title='Report Viewer']")
  * Ele(span.partTxt,"Case Rebuilt Report").waitFor().click()
  * switchPage("https://qabidataca2/")
  # * def newUrl = driver.url
  * driver "http://"+VAR.CDMUser+":"+VAR.CDMPassword+"@qabidataca2/ReportServer/Pages/ReportViewer.aspx?/BI%20Portal%20Reports/Compliance/CDM/Auth+ODAG/Case+Rebuilt+Report&rs:Command=Render&rc:Parameters=true&runid=0&reportid=CaseRebuiltRpt&StartDate=09/01/2025&EndDate=09/30/2025&Payer=ALL&Network=ALL&reportdatasetid1=221"
  * waitUntil("div[id='ReportViewerControl_AsyncWait_Wait']","_.getAttribute('style').includes('display: none;')")
  * if(!Ele(role.option,'presentation',"isExists")) karate.fail("Report not generated and error occured")
  * print "Case Rebuilt Report generated successfully"