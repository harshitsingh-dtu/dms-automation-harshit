package stepDefinations;

import PageObjects.Login.LoginPageObject;
import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import io.cucumber.java.Before;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.interactions.Actions;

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


    @Before("@smoke")
    public void beforeHook()  {
        open();
        typeInto(username,configfileReader.getDataFromConfigFile("username"));
        $(pass).sendKeys(configfileReader.getDataFromConfigFile("password"));
        $(submit).click();
        log.info("User is able to log into the website");

    }


}
