package PageObjects.ProductGroup;

import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
@Slf4j
public class ProductGroupDeletePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String productgroupname="demo test";
    @FindBy(xpath = "//*[@placeholder='Search by product name']")
    private WebElementFacade productGroupSearch_bar;
    @FindBy(xpath = "//button[text()='Update']")
    private WebElementFacade productGroupUpdate_btn;
    @FindBy(xpath = "(//img[@alt='delete-line'])[1]")
    private WebElementFacade productGroupDelete_btn;
    @FindBy(xpath = "//button[text()='Submit']")
    private WebElementFacade Submit_btn;
    public WebElementFacade getProductGroupSearch_bar() { return productGroupSearch_bar; }
    public WebElementFacade getProductGroupUpdate_btn() { return productGroupUpdate_btn; }
    public WebElementFacade getProductGroupDelete_btn() { return productGroupDelete_btn; }
    public WebElementFacade getSubmit_btn() { return Submit_btn; }
    public void clickProductGroupSearch_bar(){
        try{
            Assert.assertTrue(productGroupSearch_bar.isVisible());
            act.moveToElement(productGroupSearch_bar).click().pause(Duration.ofSeconds(2)).sendKeys(productgroupname).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to click search bar-->"+e);
            Assert.fail();
        }
    }
    public void clickProductGroupUpdate_btn(){
        Assert.assertTrue(productGroupUpdate_btn.isVisible());
        productGroupUpdate_btn.waitUntilClickable().click();
    }
    public void clickUpdateProductGroup_DeleteProductLine(){
        try{
            Assert.assertTrue(productGroupDelete_btn.isVisible());
            productGroupDelete_btn.waitUntilClickable().click();
        }catch (Exception e){
            log.error("Unable to delete Product Group-->"+e);
            Assert.fail();
        }
    }
    public void submit_btn(){
        Submit_btn.waitUntilClickable().click();
    }
}