package PageObjects.GeneralFeatures;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class HeaderSectionObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//div[text()='qa']")
    private WebElementFacade env;
    @FindBy(xpath = "//span[text()='Messages']")
    private WebElementFacade message;
    @FindBy(xpath = "//div[@class='thumbnail']")
    private WebElementFacade userIcon;
    @FindBy(xpath = "//div[@class='user-details']/b")
    private WebElementFacade userName;
    @FindBy(xpath = "//span[text()='Help']")
    private WebElementFacade HelpSection;
    @FindBy(xpath = "//img[@alt='logo']")
    private WebElementFacade Applogo;

    public void validateEnv(){
        env.waitUntilVisible();
    }
    public void validateAppLogo(){
        Applogo.waitUntilVisible();
        Assert.assertTrue(Applogo.isDisplayed());
    }
    public void validateMessage(){
        message.waitUntilVisible();
        Assert.assertTrue(message.isDisplayed());
    }
    public void validateUserDetails(){
        userIcon.waitUntilVisible();
        Assert.assertTrue(userIcon.isDisplayed());
        Assert.assertTrue(userName.isDisplayed());
    }
    public void validateHelpSection(){
        HelpSection.waitUntilVisible();
        Assert.assertTrue(HelpSection.isDisplayed());
    }
}
