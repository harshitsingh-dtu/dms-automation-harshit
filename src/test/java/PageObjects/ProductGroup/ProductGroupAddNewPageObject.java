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
public class ProductGroupAddNewPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String productgroupname="demo test";
    String AssetClass="FX";
    String ProductFamily="Exotic Options";
    String Product_1="Future";
    String Product_2="Swap";
    @FindBy(xpath = "//*[@placeholder='Search by product name']")
    private WebElementFacade productGroupSearch_bar;
    @FindBy(xpath = "//button[text()='Update']")
    private WebElementFacade productGroupUpdate_btn;
    @FindBy(xpath = "//*[@placeholder='Asset Class']")
    private WebElementFacade SelectAssetClass;
    @FindBy(xpath = "//*[@placeholder='Select Product Family']")
    private WebElementFacade SelectProductFamily;
    @FindBy(xpath = "//*[@placeholder='Select Product']")
    private WebElementFacade SelectProduct;
    @FindBy(xpath = "//button[text()='Add Product Line']")
    private WebElementFacade AddProductLine_btn;
    @FindBy(xpath = "//button[text()='Submit']")
    private WebElementFacade Submit_btn;
    public WebElementFacade getProductGroupSearch_bar() { return productGroupSearch_bar; }
    public WebElementFacade getProductGroupUpdate_btn() { return productGroupUpdate_btn; }
    public WebElementFacade getSelectAssetClass() { return SelectAssetClass; }
    public WebElementFacade getSelectProductFamily() { return SelectProductFamily; }
    public WebElementFacade getSelectProduct() { return SelectProduct; }
    public WebElementFacade getAddProductLine_btn() { return AddProductLine_btn; }
    public WebElementFacade getSubmit_btn() { return Submit_btn; }
    public void clickProductGroupSearch_bar() {
        try {
            Assert.assertTrue(productGroupSearch_bar.isVisible());
            act.moveToElement(productGroupSearch_bar).click().pause(Duration.ofSeconds(2)).sendKeys(productgroupname).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to input termination type-->" + e);
            Assert.fail();
        }
    }
    public void clickProductGroupUpdate_btn(){
        Assert.assertTrue(productGroupUpdate_btn.isVisible());
        productGroupUpdate_btn.waitUntilClickable().click();
    }
    public void clickAddNewProductGroup_AddProductLine() {
            try {
                SelectAssetClass.click();
                act.moveToElement(SelectAssetClass).click().pause(Duration.ofSeconds(2)).sendKeys(AssetClass).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
                SelectProductFamily.click();
                act.moveToElement(SelectProductFamily).click().pause(Duration.ofSeconds(2)).sendKeys(ProductFamily).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
                SelectProductFamily.click();
                act.moveToElement(SelectProduct).click().pause(Duration.ofSeconds(2)).sendKeys(Product_1).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
                act.moveToElement(SelectProduct).click().pause(Duration.ofSeconds(2)).sendKeys(Product_2).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
                Assert.assertTrue(AddProductLine_btn.isVisible());
                AddProductLine_btn.waitUntilClickable().click();
            } catch (Exception e) {
                log.error("Unable to add Product Group-->" + e);
                Assert.fail();
            }
        }
    public void submit_btn(){
        Submit_btn.waitUntilClickable().click();
    }
}