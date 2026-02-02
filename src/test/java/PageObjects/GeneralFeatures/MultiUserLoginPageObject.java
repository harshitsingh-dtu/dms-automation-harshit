package PageObjects.GeneralFeatures;

import Utilities.ConfigFileReader;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import net.serenitybdd.screenplay.actions.Open;
import net.thucydides.core.annotations.findby.By;
import org.junit.Assert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;

@Slf4j
@Data
public class MultiUserLoginPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    ConfigFileReader configfileReader;

    @FindBy(xpath = "//div[@class='table-row']")
    private WebElementFacade AccountLogoutPopUp;


    public void AccountLogoutPopUp(){
        AccountLogoutPopUp.waitUntilVisible();
        AccountLogoutPopUp.click();
    }
//    public void clickOnTExt(String text){
//        searchText = getDriver().findElement(By.xpath("//*[text() = '"+text+"']"));
//        Assert.assertTrue(searchText.isDisplayed());
//        searchText.click();
//    }
    public void AccountLoginAsDifferentUser(){
        Open.url(configfileReader.getDataFromConfigFile("webdriver.base.url"));

    }

}
