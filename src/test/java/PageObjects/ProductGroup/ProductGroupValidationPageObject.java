package PageObjects.ProductGroup;

import lombok.Data;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import net.thucydides.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
@Data
public class ProductGroupValidationPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//*[text()='Groups & template']")
    private WebElementFacade groupAndTemplate_tab;
    @FindBy(xpath = "//*[text()='Product Group']")
    private WebElementFacade productGroup_tab;
    @FindBy(xpath = "//*[text()='Product Groups']")
    private WebElementFacade productGroup_text;
    public void clickProductGroupTab(){
        Assert.assertTrue(groupAndTemplate_tab.isVisible());
        groupAndTemplate_tab.waitUntilVisible().click();
        act.pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(productGroup_tab.isVisible());
        productGroup_tab.waitUntilClickable().click();
    }
    public void verifyProductGroupText(){
        Assert.assertTrue(productGroup_text.isVisible());
    }
}