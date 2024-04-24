package PageObjects.ProductGroup;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class ProductGroupAddNewPageObject extends PageObject {
    Actions act=new Actions(getDriver());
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
    public void clickProductGroupSearch_bar(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            Assert.assertTrue(productGroupSearch_bar.isVisible());
            act.moveToElement(productGroupSearch_bar).click().sendKeys(dataTable.get("Product group")).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to search Product group-->" + e);
            Assert.fail();
        }
    }
    public void clickAddNewProductGroup_AddAssetClass(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            ((JavascriptExecutor) getDriver()).executeScript("window.scrollTo(0, 0)");
            SelectAssetClass.waitUntilClickable().click();
            act.moveToElement(SelectAssetClass).click().sendKeys(dataTable.get("Asset Class")).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to add Product Group-->" + e);
            Assert.fail();
        }
    }
    public void clickAddNewProductGroup_AddProductFamily(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            SelectProductFamily.waitUntilClickable().click();
            act.moveToElement(SelectProductFamily).click().sendKeys(dataTable.get("Product Family")).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to add Product Group-->" + e);
            Assert.fail();
        }
    }
    public void clickAddNewProductGroup_AddProduct(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            SelectProduct.waitUntilClickable().click();
            act.moveToElement(SelectProduct).click().sendKeys(dataTable.get("Product")).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to add Product Group-->" + e);
            Assert.fail();
        }
    }
    public void addProductLine_btn(){
        Assert.assertTrue(AddProductLine_btn.isVisible());
        AddProductLine_btn.waitUntilClickable().click();
    }
}