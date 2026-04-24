package PageObjects.ProductGroup;

import PageObjects.DocumentTemplate.DocumentTemplateCreatePageObject;
import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.By;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.apache.commons.lang3.RandomStringUtils;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class ProductGroupCreatePageObject extends PageObject {
    public static String lastGeneratedProductName;
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//button[text()='+ Create Product Group']")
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
    @FindBy(xpath = "//div[contains(text(),'Product Group created successfully')]")
    private WebElementFacade Notification_popUp;
    @FindBy(xpath = "//div[contains(text(),'No attributes available')]")
    private WebElementFacade FXCashFuture;
    @FindBy(xpath = "//div[contains(text(),'Settlement Type')]")
    private WebElementFacade FXCashSpot;
    @FindBy(xpath = "//span[normalize-space()='FX Exotic Options European Digital']")
    private WebElementFacade EuropeanDigital;
    @FindBy(xpath = "//div[contains(text(),'Product Group deleted successfully!')]")
    private WebElementFacade PG_dlt_popUp;
    @FindBy(xpath = "//div[contains(text(),'At least one product line is required. ')]")
    private WebElementFacade alert_popUp;
    @FindBy(xpath="//div[contains(@class,'header-wrapper')]//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;
    @FindBy(xpath ="//div[normalize-space()='Groups & template']")
    private WebElementFacade groupstemplate_btn;
    @FindBy(xpath ="//div[text()='Product Group']")//div[text()='Currencies Group']
    private WebElementFacade ProductGrp_Btn;
    @FindBy(xpath = "//button[@class='button' and @data-testid='delete-button']//img[@alt='delete-line']")
    private WebElementFacade ProductLine_Delete_Btn;
    @FindBy(xpath = "//div[contains(@class, 'Toastify__toast-container') and contains(., 'There should be at least one line to create this product group')]")
    private WebElementFacade lastLineDeletionAlert;
    @FindBy(xpath = "//button[@data-testid='copy-button']")
    private WebElementFacade copyButton;

    public void createNewProductGroupFromFeature(DataTable table) {
        clickCreateProductGroup();
        
        List<Map<String, String>> dataList = table.asMaps(String.class, String.class);
        
        // Loop over each row in the datatable and enter details. Add product line after each.
        for(int i = 0; i < dataList.size(); i++) {
            Map<String, String> row = dataList.get(i);
            
            // Set Product Group Name only for the first row
            if(i == 0) {
                 try {
                    productGroupName.waitUntilVisible();
                    lastGeneratedProductName = row.get("Product Group Name");
                    act.moveToElement(productGroupName).click().sendKeys(lastGeneratedProductName).pause(Duration.ofSeconds(2)).build().perform();
                }catch (Exception e){
                    log.error("Unable to input product name-->"+e);
                    Assert.fail();
                }
            }
            
            // Set Organisation
             try{
                organisation.waitUntilClickable().click();
                act.moveToElement(organisation).click().sendKeys(row.get("Organisation Name")).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input organisation-->"+e);
                Assert.fail();
            }
            
            // Set Asset Class
             try{
                SelectAssetClass.click();
                act.moveToElement(SelectAssetClass).click().sendKeys(row.get("Asset Class")).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input Asset class-->"+e);
                Assert.fail();
            }
            
            // Set Product Family
            try{
                SelectProductFamily.click();
                act.moveToElement(SelectProductFamily).click().sendKeys(row.get("Product Family")).pause(Duration.ofSeconds(5)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input product family-->"+e);
                Assert.fail();
            }
            
            // Set Product
            try{
                SelectProduct.click();
                act.moveToElement(SelectProduct).click().sendKeys(row.get("Product")).pause(Duration.ofSeconds(5)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to select Product-->"+e);
                Assert.fail();
            }
            
            AddProductLine();
        }
        Submit_btn();
    }
    
    public void enterProductGroupDetails(DataTable table) {
        List<Map<String, String>> dataList = table.asMaps(String.class, String.class);
        
        // Loop over each row in the datatable and enter details. Add product line after each.
        for(int i = 0; i < dataList.size(); i++) {
            Map<String, String> row = dataList.get(i);
            
            // Set Product Group Name only for the first row
            if(i == 0) {
                 try {
                    productGroupName.waitUntilVisible();
                    lastGeneratedProductName = row.get("Product Group Name");
                    act.moveToElement(productGroupName).click().sendKeys(lastGeneratedProductName).pause(Duration.ofSeconds(2)).build().perform();
                }catch (Exception e){
                    log.error("Unable to input product name-->"+e);
                    Assert.fail();
                }
            }
            
            // Set Organisation
             try{
                organisation.waitUntilClickable().click();
                act.moveToElement(organisation).click().sendKeys(row.get("Organisation Name")).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input organisation-->"+e);
                Assert.fail();
            }
            
            // Set Asset Class
             try{
                SelectAssetClass.click();
                act.moveToElement(SelectAssetClass).click().sendKeys(row.get("Asset Class")).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input Asset class-->"+e);
                Assert.fail();
            }
            
            // Set Product Family
            try{
                SelectProductFamily.click();
                act.moveToElement(SelectProductFamily).click().sendKeys(row.get("Product Family")).pause(Duration.ofSeconds(5)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input product family-->"+e);
                Assert.fail();
            }
            
            // Set Product
            try{
                SelectProduct.click();
                act.moveToElement(SelectProduct).click().sendKeys(row.get("Product")).pause(Duration.ofSeconds(5)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to select Product-->"+e);
                Assert.fail();
            }
            
            AddProductLine();
        }
    }


    public void updateProductGroupDetails(DataTable table) {
        List<Map<String, String>> dataList = table.asMaps(String.class, String.class);
        
        // Loop over each row in the datatable and enter details. Add product line after each.
        for(int i = 0; i < dataList.size(); i++) {
            Map<String, String> row = dataList.get(i);
            
            // Set Product Group Name only for the first row
            if(i == 0) {
                 try {
                    productGroupName.waitUntilVisible();
                    lastGeneratedProductName = row.get("Product Group Name");
                    act.moveToElement(productGroupName).click().sendKeys(lastGeneratedProductName).pause(Duration.ofSeconds(2)).build().perform();
                }catch (Exception e){
                    log.error("Unable to input product name-->"+e);
                    Assert.fail();
                }
            }
            
            // Set Asset Class
             try{
                SelectAssetClass.click();
                act.moveToElement(SelectAssetClass).click().sendKeys(row.get("Asset Class")).pause(Duration.ofSeconds(2)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input Asset class-->"+e);
                Assert.fail();
            }
            
            // Set Product Family
            try{
                SelectProductFamily.click();
                act.moveToElement(SelectProductFamily).click().sendKeys(row.get("Product Family")).pause(Duration.ofSeconds(5)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to input product family-->"+e);
                Assert.fail();
            }
            
            // Set Product
            try{
                SelectProduct.click();
                act.moveToElement(SelectProduct).click().sendKeys(row.get("Product")).pause(Duration.ofSeconds(5)).build().perform();
                act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }catch (Exception e){
                log.error("Unable to select Product-->"+e);
                Assert.fail();
            }
            
            AddProductLine();
        }
    }


    public void clickProductLineDeleteBtn() {
        ProductLine_Delete_Btn.waitUntilClickable().click();
    }

    public void validateLastLineDeletionAlert() {
        Assert.assertTrue("Last line deletion alert is not displayed", lastLineDeletionAlert.isVisible());
    }

    public void clickCopyButton() {
        copyButton.waitUntilClickable().click();
    }


    public void clickCreateProductGroup(){
        Assert.assertTrue( createProductGroup.isVisible());
        createProductGroup.waitUntilVisible().click();
    }
    public void productGroupName(DataTable productgroupname){
       StringBuilder random =  DocumentTemplateCreatePageObject.randomStringGenerator();
        List<Map<String, String>> data = productgroupname.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            productGroupName.waitUntilVisible();
            lastGeneratedProductName = dataTable.get("Product Group Name")+random;
            act.moveToElement(productGroupName).click().sendKeys(lastGeneratedProductName).pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to input product name-->"+e);
            Assert.fail();
        }
    }
    public void Organisation(DataTable organizationname){
        List<Map<String, String>> data = organizationname.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try{
            organisation.waitUntilClickable().click();
            act.moveToElement(organisation).click().sendKeys(dataTable.get("Organisation Name")).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to input organisation-->"+e);
            Assert.fail();
        }
    }
    public void AssetClass(DataTable assetClass){
        List<Map<String, String>> data = assetClass.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try{
            SelectAssetClass.click();
            act.moveToElement(SelectAssetClass).click().sendKeys(dataTable.get("Asset Class")).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to input Asset class-->"+e);
            Assert.fail();
        }
    }
    public void ProductFamily(DataTable ProductFamily){
        List<Map<String, String>> data = ProductFamily.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try{
            SelectProductFamily.click();
            act.moveToElement(SelectProductFamily).click().sendKeys(dataTable.get("Product Family")).pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to input product family-->"+e);
            Assert.fail();
        }
    }
    public void Product(DataTable Product){
        List<Map<String, String>> data = Product.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try{
            SelectProduct.click();
            act.moveToElement(SelectProduct).click().sendKeys(dataTable.get("Product")).pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to select Product-->"+e);
            Assert.fail();
        }
    }
    public void AddProductLine(){
        Assert.assertTrue( AddProductLine_btn.isVisible());
        AddProductLine_btn.waitUntilPresent().click();
    }
    public void Submit_btn(){
        Submit_btn.waitUntilClickable().click();
    }
    
    public void submitAndVerify() {
        Submit_btn();
        try {
            act.pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue("Notification popup not visible", Notification_popUp.isVisible());
        } catch (Exception e) {
             log.error("Unable to find notification popup-->"+e);
        }
        ProductGroupText();
    }
    
    public void ProductGroupText(){
        Assert.assertTrue( createProductGroup.isVisible());
    }
    public void ProductGroupNotificationPopUp(){
        Assert.assertTrue( Notification_popUp.isVisible());
    }

    public void ProductGroupAlertPopUp(){
        Assert.assertTrue( alert_popUp.isVisible());
    }
    public void ProductGroupDeleteNotificationPopUp(){
        Assert.assertTrue( PG_dlt_popUp.isVisible());
    }
    public void ProductLinesExpanded(DataTable table){
        List<String> products = table.asList(String.class);
        for(int i = 1; i < products.size(); i++) { // Start at 1 to skip header
            String productName = products.get(i).trim();
            try {
                String dynamicXpath = "//span[contains(translate(normalize-space(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + productName.toLowerCase() + "')]";
                WebElementFacade productElement = find(By.xpath(dynamicXpath));
                productElement.waitUntilVisible();
                Assert.assertTrue("Product line for " + productName + " is not expanded/visible", productElement.isVisible());
            } catch (Exception e) {
                log.error("Error finding expanded product line for: " + productName, e);
                Assert.fail("Failed to validate expanded product line for: " + productName);
            }
        }
    }

    public void productGroup(DataTable productgroupname){
//        StringBuilder random =  DocumentTemplateCreatePageObject.randomStringGenerator();
        List<Map<String, String>> data = productgroupname.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            productGroupName.waitUntilVisible();
//            lastGeneratedProductName = dataTable.get("Product Group Name")+random;
            lastGeneratedProductName = dataTable.get("Product Group Name");
            act.moveToElement(productGroupName).click().sendKeys(lastGeneratedProductName).pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to input product name-->"+e);
            Assert.fail();
        }
    }

    public void navigateToProductGrpPage(){
        try {
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            navigation_btn.waitUntilClickable().click();
            if (ProductGrp_Btn.isVisible()) {
                ProductGrp_Btn.waitUntilClickable().click();
            }
            else{
                groupstemplate_btn.waitUntilClickable().click();
                ProductGrp_Btn.click();
            }
            withAction().pause(Duration.ofSeconds(4)).build().perform();
        }
        catch (Exception e){
            log.error("Service not found in the navigation menu -->"+e);
            Assert.fail();
        }
    }

    public void validateProductGroupNameMaxLength() {
        WebElementFacade groupNameInput = find(By.xpath("//input[@data-testid=\"product-group-name-input\"]"));
        groupNameInput.waitUntilVisible();
        groupNameInput.clear();
        groupNameInput.sendKeys(RandomStringUtils.randomAlphabetic(256));
        int actualLength = groupNameInput.getValue().length();
        if (actualLength > 255) {
            throw new AssertionError("Product group name field accepts more than 255 characters.");
        } else {
            log.info("Product group name field correctly restricts input to 255 characters.");
        }
    }
}