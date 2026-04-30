@UMPortal @ProviderPortal @ignore
Feature:Background set up before executing each scenario


@ignore     
Scenario: Common Initial Background set up before executing each scenario

     * call read 'classpath:CarePro/globalLocators.json'
     * call read 'classpath:CarePro/UMPortal/locators.json'
     * call read('classpath:CarePro/Common/utility.feature')
     *  call read 'classpath:CarePro/Common/CommonSQLQueries.json'
     * driver appUrl
     * url crmApiUrl
     * def Ele = new locators(driver).getEle
     * waitUntil("document.readyState == 'complete'")  
     * maximize()

     # Call respective environment SQL file for data sets UM Portal
     * def UMLoop = 
     """
        function()
        {
            var UMSQLData = ""
           
            if(env =='qa')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UMQASQLQueries.json')
            }
            if(env =='pte')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UMPTESQLQueries.json')
            }
              if(env =='gqa')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UM_GQA_SQLQueries.json')
            } 
            if(env =='shdev')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UM_SHDEV_SQLQueries.json')
            }
            if(env =='ut')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UM_UT_SQLQueries.json')
            }
            if(env =='data')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UMDATASQLQueries.json')
            }
            else if(env =='prod')
            {
                UMSQLData = karate.read('classpath:CarePro/UMPortal/UMPRODSQLQueries.json')
            }
            return UMSQLData
        }

     """
    * def UMSQLData = call UMLoop


    # Call respective environment SQL file for data sets UM Portal
    * def PPLoop = 
    """
       function()
       {
           var PPSQLData = ""
          
           if(env =='qa')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PPQASQLQueries.json')
           }
           if(env =='pte')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PPPTESQLQueries.json')
           }
             if(env =='gqa')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PP_GQA_SQLQueries.json')
           }
              if(env =='shdev')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PP_SHDEV_SQLQueries.json')
           }
            if(env =='ut')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PP_UT_SQLQueries.json')
           }
           if(env =='data')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PPDATASQLQueries.json')
           }
           else if(env =='prod')
           {
               PPSQLData = karate.read('classpath:CarePro/ProviderPortal/PPPRODSQLQueries.json')
           }
           return PPSQLData
       }

    """
   * def PPSQLData = call PPLoop
     
@ignore @analytics
Scenario: Initial Background set up before executing each scenario in Analytics

     * call read 'classpath:CarePro/globalLocators.json'
     * call read('classpath:CarePro/Common/utility.feature')
     * call read 'classpath:CarePro/Common/CommonSQLQueries.json'
     * driver "http://"+username+":"+password+"@"+analyticsUrl
     * def Ele = new locators(driver).getEle
     * waitUntil("document.readyState == 'complete'")  
     * maximize()
