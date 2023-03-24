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
public class ProductGroupCreatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//*[text()='+ Create Product Group']")
    private WebElementFacade createProductGroup;
    @FindBy(xpath = "//input[@placeholder='Enter product group name']")
    private WebElementFacade productGroupName;
    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organisation;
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
    public WebElementFacade getCreateProductGroup() { return createProductGroup; }
    public WebElementFacade getProductGroupName() { return productGroupName; }
    public WebElementFacade getOrganisation() { return organisation; }
    public WebElementFacade getSelectAssetClass() { return SelectAssetClass; }
    public WebElementFacade getSelectProductFamily() { return SelectProductFamily; }
    public WebElementFacade getSelectProduct() { return SelectProduct; }
    public WebElementFacade getAddProductLine_btn() { return AddProductLine_btn; }
    public WebElementFacade getSubmit_btn() { return Submit_btn; }
    public void clickCreateProductGroup(){
        Assert.assertTrue( createProductGroup.isVisible());
        createProductGroup.waitUntilClickable().click();
    }
    public void productGroupName(String productgroupname){
        try {
            productGroupName.sendKeys(productgroupname);
        }catch (Exception e){
            log.error("Unable to input product name-->"+e);
            Assert.fail();
        }
    }
    public void Organisation(String organizationname){
        try{
            organisation.click();
            act.moveToElement(organisation).click().pause(Duration.ofSeconds(2)).sendKeys(organizationname).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to input organisation-->"+e);
            Assert.fail();
        }
    }
    public void AssetClass(String assetClass){
        try{
            SelectAssetClass.click();
            act.moveToElement(SelectAssetClass).click().pause(Duration.ofSeconds(2)).sendKeys(assetClass).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to input Asset class-->"+e);
            Assert.fail();
        }
    }
    public void ProductFamily(String ProductFamily){
        try{
            SelectProductFamily.click();
            act.moveToElement(SelectProductFamily).click().pause(Duration.ofSeconds(5)).sendKeys(ProductFamily).pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to input product family-->"+e);
            Assert.fail();
        }
    }
    public void Product(String Product){
        try{
            SelectProduct.click();
            act.moveToElement(SelectProduct).click().pause(Duration.ofSeconds(5)).sendKeys(Product).pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to select Product-->"+e);
            Assert.fail();
        }
    }
    public void AddProductLine(){
        Assert.assertTrue( AddProductLine_btn.isVisible());
        AddProductLine_btn.waitUntilClickable().click();
    }
    public void Submit_btn(){
        Submit_btn.waitUntilClickable().click();
    }
    public void ProductGroupText(){
        Assert.assertTrue( createProductGroup.isVisible());
    }
}