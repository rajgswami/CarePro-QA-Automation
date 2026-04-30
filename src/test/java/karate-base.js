function fn() {
  var env = karate.env || 'qa';
  var browser =  karate.properties['browser'] || 'chrome';
  var remote =  karate.properties['remote'] || false;
  karate.log('Tests running on Env: ', env);
  karate.configure('retry',{ count:20, interval:3000});
  karate.configure('abortedStepsShouldPass',true)
  var config = {
    env: env,
    locators: Java.type('support.Locators'),
    loc: Java.type('support.Locators').getLoc,
    //readExlFile: Java.type('support.ReadFile').readExlFile,
    dbUtils: Java.type('support.DbUtils'),
    randomAlphanumeric: Java.type('org.apache.commons.lang3.RandomStringUtils').randomAlphanumeric,
    randomNumeric: Java.type('org.apache.commons.lang3.RandomStringUtils').randomNumeric,
    randomAlphabetic: Java.type('org.apache.commons.lang3.RandomStringUtils').randomAlphabetic,
    randomNumInRange: function(min,max){return Math.floor(Math.random() * (max - min + 1) + min);},
    dateUtils: Java.type('support.DateTimeUtils'),
    driverExecutable: karate.properties['driverExecutable']
  }

  if(browser == 'chrome'){
    if(remote){
      karate.configure('driver', { type: 'chromedriver', executable: config.driverExecutable,httpConfig: { readTimeout: 240000 },webDriverSession: { "capabilities": {"alwaysMatch":{"browserName":"chrome","goog:chromeOptions": { "args": ["--headless","window-size=1280,720","user-agent=Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36"] }}} }});
      karate.configure('printEnabled',true)
    }
    else{
      karate.configure('driver', { type: 'chromedriver', executable: config.driverExecutable,httpConfig: { readTimeout: 240000 }})
      
    }
  }
  else if(browser == 'firefox'){
      karate.configure('driver', { type: 'geckodriver', executable: config.driverExecutable,httpConfig: { readTimeout: 240000 }});
  }

  return config;
}