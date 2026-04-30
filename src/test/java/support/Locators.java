package support;

import com.intuit.karate.driver.Driver;
import com.intuit.karate.driver.Element;

import java.util.Objects;

/**
 * @author azope
 */
public class Locators {
    private final Driver driver ;

    public Locators(Driver driver){
        this.driver = driver;
    }

    /***
     * Get UI element using globalLocators.json file
     * @param attrVal - Value need to replace
     * @param loc - key from globalLocators.json file
     * @return Element
     *
     * It can be used for chaining the methods like below:-
     * And Ele("{div}<replace>","Patient Roster").waitFor().click()
     */
    public Element getEle(String loc,String attrVal){
        loc = loc.replaceAll("<replace>",attrVal);
        driver.waitUntil("document.readyState == 'complete'");
        return driver.waitFor(loc);
       // return DriverElement.locatorExists(driver,loc);
    }

    /***
     * Get UI element using globalLocators.json file
     * @param attrVal - Value need to replace
     * @param loc - key from globalLocators.json file
     * @param all - String for locateAll,exists element
     * @return Object
     *
     */
    public Object getEle(String loc,String attrVal, String typ){
        loc = loc.replaceAll("<replace>",attrVal);
        driver.waitUntil("document.readyState == 'complete'");
        switch(typ){
            case "locateAll":
                driver.waitFor(loc);
                return driver.locateAll(loc);
            case "isExists":
                return driver.exists(loc);
            case "waitUntilDisappear":
                return driver.waitForResultCount(loc, 0);
            case "getText":
                return driver.text(loc).trim();
            default:
                driver.waitFor(loc);
                return driver.attribute(loc, typ);             
        }
       // return DriverElement.locatorExists(driver,loc);
    }

    /***
     * Get locator form globalLocators.json file which you can use to identify the element on UI
     * @param attrVal - Value need to replace
     * @param loc -key  from globalLocators.json file
     * @return key after replacing <replace> with actual value
     */
    public static String getLoc(String loc, String attrVal){
        if(!Objects.equals(attrVal, "")) {
            return loc.replaceAll("<replace>", attrVal);
        }
        else return loc;
    }
}
