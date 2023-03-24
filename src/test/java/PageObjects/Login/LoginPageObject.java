package PageObjects.Login;

import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;
import java.awt.*;
import java.awt.event.KeyEvent;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
@Slf4j
@Data
public class LoginPageObject extends PageObject {
    Robot robot = new Robot();
    ConfigFileReader configfileReader=new ConfigFileReader();
    private String Email;
    private String Password;
    OrgManagementPageObject orgManagementPageObject;
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//input[@placeholder='Enter registered email id']")
    private WebElementFacade username;
    @FindBy(xpath = "//input[@id='mui-2']")
    private WebElementFacade pass;
    @FindBy(xpath = "//button[@type='submit']")
    private WebElementFacade submit;
    @FindBy(xpath = "//div[@class='profile-icon']")
    private WebElementFacade profile;
    @FindBy(xpath = "//div[@class='Toastify']//div[@role='alert']")
    private WebElementFacade usernotfound_alert;
    @FindBy(xpath = "//div[@class='profile-icon']//*[text()='Logout']")
    private WebElementFacade logout_btn;

    public LoginPageObject() throws AWTException {
    }


    public void typesmail(List<String> email){
        try {
            open();
            typeInto(username,email.get(1));
            log.info("Types in the username");
        }catch (Exception e){
            Assert.fail("Not able to type username");
            log.error("Not able to type username : {}",e);
        }
    }
    public void typePassword(List<String> Password){
        try{
            pass.sendKeys(Password.get(1));
            log.info("types in the password");
        }catch (Exception e){
            log.error("Not able to type password");
        }
    }
    public void clicksubmit(){
        try {
            submit.click();
        }catch (Exception e){
            log.error("Not able to log in");
        }
    }
    public void checkifprofilevisible(){
        try {
            Assert.assertTrue(profile.isVisible());
            log.info("On the homepage");
        }catch (AssertionError e){
            log.error("Not able to view user profile");
            Assert.fail();
        }
    }
public void checkifUsernotFoundAlert(){
        try {
            act.pause(Duration.ofSeconds(2)).build().perform();
            usernotfound_alert.waitUntilPresent();
            log.info("Alert was found");
        }catch (AssertionError e){
            log.error("Not able to capture the Alert");
            Assert.fail();
        }
}
public void clickLogout(){
        try {
            profile.click();
            logout_btn.waitUntilVisible().click();
            act.pause(Duration.ofSeconds(3)).build().perform();
        }catch (Exception e){
            log.error("Not able to logout -->"+e);
            Assert.fail();
        }
}
public void checkifonLoginscreen(){
        try {
            //url check
            String url=getDriver().getCurrentUrl();
            waitOnPage();
            Assert.assertEquals("https://qa.docs.osttra.com/login",url);
            log.info("Back on login screen");

        }catch (Exception e){
            log.error("unable to confirm -->"+e);
            Assert.fail();
        }
}
public void redirectTonewtab(){
        //new tab open
try {
    robot.keyPress(KeyEvent.VK_CONTROL);
    robot.keyPress(KeyEvent.VK_T);
    robot.keyRelease(KeyEvent.VK_CONTROL);
    robot.keyRelease(KeyEvent.VK_T);
    act.pause(Duration.ofSeconds(4)).build().perform();
    ArrayList<String> tabs = new ArrayList (getDriver().getWindowHandles());
    getDriver().switchTo().window(tabs.get(1));
    open();//paste the url of the site
    //url check of login should not be present
}catch (Exception e){
    log.error("Not able to confirm");
    Assert.fail();
}

}
public void backbutton(){
        try {
            getDriver().navigate().back();
            log.info("clicked back button");
            waitOnPage();
        }catch (Exception e){
            log.error("not able to go back-->"+e);
            Assert.fail();
        }
}
}
