<h3 align="center">NCH Automation</h3>

<div align="center">

[![Status](https://img.shields.io/badge/status-active-success.svg)]()
[![GitHub Issues](https://img.shields.io/github/issues/kylelobo/The-Documentation-Compendium.svg)](https://github.com/kylelobo/The-Documentation-Compendium/issues)
[![GitHub Pull Requests](https://img.shields.io/github/issues-pr/kylelobo/The-Documentation-Compendium.svg)](https://github.com/kylelobo/The-Documentation-Compendium/pulls)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](/LICENSE)

</div>

---

<p align="center"> NCH Automation using Karate Framework
    <br> 
</p>

## 📝 Table of Contents

- [About](#about)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting_started)


## About <a name = "about"></a>

This automation framework is capable of UI, API automation with minimum or no coding knowledge required. This automation framework is developed using karate DSL, java 20 and javascript. You can use any IDE which supports java to develop test scripts. Most favorable IDE is Visual Studio code or IntelliJ. Visual studio code is come with Karate runner plugin to run and debug test. As it is simple maven project, we can run tests using maven command from command line and easily integrate with any CI/CD pipeline like Jenkins, Azure DevOps. We can also integrate this framework with testrail using API. This framework is come up with test reporting features using karate and cucumber.This project is hosted under NCH_Engineering/CarePro/Repos on TFS  with name CarePro-QA-Automation. Git is the command line utility we are using to connect to project.

### Prerequisites <a name = "Prerequisites"></a>

List of Software and required setup
1.	Required Software:- Java 20 JDK, Git for Window, VS code, apache-maven-3.10.1-bin.zip
2.	Set up JAVA_HOME as an environment variable
3.	Extract apache-maven-3.10.1-bin.zip into D:/Users and add maven path(D:\Users\apache-maven-3.10.1-bin\bin) to PATH
4.	TFS repository access:- http://tfsnv1:8080/tfs/NCH_Engineering/CarePro/_git/CarePro-QA-Automation
5.	Generate SSH key. http://tfsnv1:8080/tfs/NCH_Engineering/_usersSettings/keys
6.	Clone the repository into your local machine.


## 🏁 Getting Started <a name = "getting_started"></a>

1.	Download Visual Studio code and install
https://code.visualstudio.com/download

2.	Create folder in your local machine like “NCHAutomation” on d drive and open cmd in that folder. Clone the NCHAutomation project in same folder you created from TFS server(NCH_Engineering/CarePro/Repos) using below command.
“Git clone http://tfsnv1:8080/tfs/NCH_Engineering/CarePro/_git/CarePro-QA-Automation .”

3.	Open Visual Studio code. Go to File>Open Folder. Browse the same folder you created in step 3.2.
4.	You can see project in explorer like below
 

5.	Go to View > Extensions. Search and install below extensions
  1.	Extension Pack for Java
  2.	Karate Runner
  3.	Material icon theme
  4.	Visual Studio IntelliCode
 
6.	From left side side menu bar, click on the “Run and Debug”
7.	From “Run and Debug” dropdown, select “Add configuration”
8.	Search for “Karate (debug): Maven” and select
 
9.	Change value -Dexec.mainClass to "support.Debug" into the karateCli key.


10.	Click on the Karate Runner from side menu
 
11.	Click on the gear icon under Tests section of karate runner
 
12.	Uncheck the checkbox “Karate Runner>Karate Cli:Override karate runner”
 
13.	Change “Karate Runner > Karate Runner:Default” to “TestRunner”
 
14.	Karate Runner > Karate Runner: Command Line Args – Add below line 
"-Dkarate.config.dir=classpath:CarePro/" -Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true
 
15.	Go to Terminal> New Terminal. Click on downward arrow of + icon of opened terminal and select “Select default profile”. Select Command line as a default profile.

16.	You can run and debug your tests using Karate runner. You can run from file itself or from the action pane like below: -
 





