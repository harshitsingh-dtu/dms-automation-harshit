package PageObjects.ProductGroup;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import net.thucydides.core.pages.PageObject;
import org.junit.Assert;
import java.time.Duration;

@Slf4j
@Data
public class ProductGroupValidationPageObject extends PageObject {
    @FindBy(xpath = "//*[text()='Groups & template']")
    private WebElementFacade groupAndTemplate_tab;
    @FindBy(xpath = "//*[text()='Product Group']")
    private WebElementFacade productGroup_tab;
    @FindBy(xpath = "//div[@class='heading' or text()='Product groups']")
    private WebElementFacade productGroup_text;
    public void clickProductGroupTab(){
        Assert.assertTrue(groupAndTemplate_tab.isVisible());
        groupAndTemplate_tab.waitUntilVisible().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(productGroup_tab.isVisible());
        productGroup_tab.waitUntilClickable().click();
    }
    public void verifyProductGroupText(){
        Assert.assertTrue(productGroup_text.isVisible());
    }
}