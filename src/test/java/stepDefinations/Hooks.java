package stepDefinations;

import PageObjects.Login.LoginPageObject;
import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import Utilities.CookieReader;
import io.cucumber.java.After;
import io.cucumber.java.Before;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Cookie;
import org.openqa.selenium.interactions.Actions;

import java.io.IOException;
import java.time.Duration;
import java.util.List;

@Slf4j
@Data
public class Hooks extends PageObject {
    LoginPageObject loginPageObject;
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

    public WebElementFacade getUsername() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return username;
    }
    public WebElementFacade getSubmit() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return submit;
    }

@FindBy(xpath = "//input[@placeholder='Enter Email']")
private WebElementFacade mail;
    @Before("@smoke")
    public void beforeHook() throws IOException {

        open();
        List<Cookie> cookies = CookieReader.readCookie();

        getDriver().manage().deleteAllCookies();
        for (Cookie cookie : cookies) {
            getDriver().manage().addCookie(cookie);
        }
        act.pause(Duration.ofSeconds(3)).build().perform();
        getDriver().navigate().refresh();


        typeInto(username,configfileReader.getDataFromConfigFile("username"));
        $(pass).sendKeys(configfileReader.getDataFromConfigFile("password"));
        $(submit).click();
        log.info("User is able to log into the website");



    }
    @Before("@bulkedit")
    public void beforeHook_bulkedit() throws IOException {

        open();
        List<Cookie> cookies = CookieReader.readCookie();

        getDriver().manage().deleteAllCookies();
        for (Cookie cookie : cookies) {
            getDriver().manage().addCookie(cookie);
        }
        act.pause(Duration.ofSeconds(3)).build().perform();
        getDriver().navigate().refresh();


        typeInto(username,configfileReader.getDataFromConfigFile("usernamebulkedit"));
        $(pass).sendKeys(configfileReader.getDataFromConfigFile("passwordbulkedit"));
        $(submit).click();
        log.info("User is able to log into the website");



    }


    }
