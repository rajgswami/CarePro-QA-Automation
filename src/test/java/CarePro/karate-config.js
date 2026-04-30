function fn() {
    var config = {
      dateTime: new dateUtils(),
      actionUrl: "http://tempuri.org/IServiceRequestService/"
    }
      if(env.includes('qa')){
        config.interOpPasClaim =  'https://qa-cindrr-carepro.corp.evolent.com/v0.91'
        config.appcrmurl = 'qacrmca1.headquarters.newcenturyhealth.com/'
        config.analyticsUrl = 'qabidataca2.headquarters.newcenturyhealth.com/reports/browse/'
        config.dbConfig = {url:'jdbc:sqlserver://qasqlcore.headquarters.newcenturyhealth.com:1433;databaseName=NCH_QA_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').qa
        config.careProPlusApiKey = '56056_eb23227861a7d187438fbaa2a53b7ea80ba0a13d7719f09b63964f661e369f61'
        config.careProPlusBaseUrl = 'https://qaapp_careproplusvip.newcenturyhealth.com'
        switch (env) {
          case 'qa1':
            config.appUrl = 'https://qawebhost1.newcenturyhealth.com/';
            config.crmApiUrl = 'http://qaappintvip.headquarters.newcenturyhealth.com:8092/CarePro.Services.CRM.ServiceRequestService.svc'
            break;
          case 'qa3':
            config.appUrl = 'https://qawebhost3.newcenturyhealth.com/';
            config.crmApiUrl = 'http://qaappintvip0.headquarters.newcenturyhealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
            break;
          case 'qa4':
            config.appUrl = 'https://qawebhost4.newcenturyhealth.com/';
            config.crmApiUrl = 'http://qaappintvip0.headquarters.newcenturyhealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
            break;
          default:
            config.appUrl = 'https://qa-my.newcenturyhealth.com/';
            config.crmApiUrl = 'http://qaappintvip0.headquarters.newcenturyhealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        }
        config.env = 'qa'
      }
      if (env == 'dev'){
        config.appUrl = 'http://itgdevweb1.headquarters.newcenturyhealth.com/';
        config.appcrmurl = '';
        config.crmApiUrl = ''
        config.dbConfig = {url:'jdbc:sqlserver://ITGQASQLCORECA1:1433;databaseName=NCH_QA_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'__DbDevUser__', password:'__DbDevPwd__',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').dev
        config.careProPlusApiKey = '56056_eb23227861a7d187438fbaa2a53b7ea80ba0a13d7719f09b63964f661e369f61'
        config.careProPlusBaseUrl = 'http://itgappint1.headquarters.newcenturyhealth.com:8080'
        config.env = 'dev'
      }
      if (env == 'prod'){
        config.appUrl = 'https://carepro.evolent.com/';
        config.appcrmurl = 'crmca1.headquarters.newcenturyhealth.com/'
        config.crmApiUrl = 'http://appintvip.headquarters.newcenturyhealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        config.dbConfig = {url:'jdbc:sqlserver://SQLCORE.specialtycare.corp.evolenthealth.com:1433;databaseName=Carepro_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').prod
        config.careProPlusApiKey = ''
        config.careProPlusBaseUrl = ''
        config.env = 'prod'
      }
      if (env == 'pte'){
        config.appUrl = 'https://ptecarepro.specialtycare.corp.evolenthealth.com/';
        config.appcrmurl = 'pt-vm-cprocm-01.specialtycare.corp.evolenthealth.com/'
        config.crmApiUrl = 'http://ptcproapp.specialtycare.corp.evolenthealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        config.dbConfig = {url:'jdbc:sqlserver://PTSQLCORE.specialtycare.corp.evolenthealth.com:1433;databaseName=Carepro_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').pte
        config.careProPlusApiKey = ''
        config.careProPlusBaseUrl = ''
        config.env = 'pte'
      }
      if (env == 'gqa'){
        config.appUrl = 'https://qacarepro.specialtycare.corp.evolenthealth.com/';
        config.appcrmurl = 'qa-vm-cprocm-01.specialtycare.corp.evolenthealth.com/'
        config.crmApiUrl = 'http://qacproapp.specialtycare.corp.evolenthealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        config.dbConfig = {url:'jdbc:sqlserver://qasqlcore.specialtycare.corp.evolenthealth.com:1433;databaseName=NCH_QA_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').gqa
        config.careProPlusApiKey = ''
        config.careProPlusBaseUrl = ''
        config.env = 'gqa'
      }
      if (env == 'shdev'){
        config.appUrl = 'https://dvcarepro.specialtycare.corp.evolenthealth.com/';
        config.appcrmurl = 'dv-vm-cprocm-01.specialtycare.corp.evolenthealth.com/'
        config.crmApiUrl = 'http://dvcproapp.specialtycare.corp.evolenthealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        config.dbConfig = {url:'jdbc:sqlserver://dvsqlcore.specialtycare.corp.evolenthealth.com:1433;databaseName=NCH_QA_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').shdev
        config.careProPlusApiKey = ''
        config.careProPlusBaseUrl = ''
        config.env = 'shdev'
      }
        if (env == 'ut'){
        config.appUrl = 'https://utcarepro.specialtycare.corp.evolenthealth.com/';
        config.appcrmurl = 'ut-vm-cprocm-01.specialtycare.corp.evolenthealth.com/'
        config.crmApiUrl = 'http://utcproapp.specialtycare.corp.evolenthealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        config.dbConfig = {url:'jdbc:sqlserver://utsqlcore.specialtycare.corp.evolenthealth.com:1433;databaseName=NCH_QA_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').ut
        config.careProPlusApiKey = ''
        config.careProPlusBaseUrl = ''
        config.env = 'ut'
      }
      if (env == 'data'){
        config.appUrl = 'https://qa-my.newcenturyhealth.com/';
        config.appUrl = 'https://qa-my.newcenturyhealth.com/';
        config.crmApiUrl = 'http://qaappintvip0.headquarters.newcenturyhealth.com/CarePro.Services.CRM.ServiceRequestService.svc'
        config.dbConfig = {url:'jdbc:sqlserver://qasqlcore.headquarters.newcenturyhealth.com:1433;databaseName=NCH_QA_MSCRM;integratedSecurity=false;encrypt=true;trustServerCertificate=true', username:'CareProPortalReader', password:'h8tUVpul2#z8',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').data
        config.careProPlusApiKey = '56056_eb23227861a7d187438fbaa2a53b7ea80ba0a13d7719f09b63964f661e369f61'
        config.careProPlusBaseUrl = 'https://qaapp_careproplusvip.newcenturyhealth.com'
        config.env = 'data'
      }
      else if (env == 'uat'){
        config.appUrl = '';
        config.appcrmurl = '';
        config.crmApiUrl = ''
        config.dbConfig = {url:'', username:'__DbUATUser__', password:'__DbUATPwd__',driverClassName:'com.microsoft.sqlserver.jdbc.SQLServerDriver'}
        config.db = new dbUtils(config.dbConfig)
        config.VAR = read('classpath:./CarePro/globalVariables.json').uat
        config.env = 'uat'
      }
    return config;
  }