package PageObjects.QueryBuilder;

import PageObjects.ApprovalAgreement.ApprovalAgreementCreatePageObject;
import PageObjects.DocumentTemplate.DocumentTemplateCreatePageObject;
import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;

import java.time.Duration;
import java.util.*;

@Data
@Slf4j
public class QueryBuilderPageObject extends PageObject {
    @FindBy(xpath = "//button[text()='+ Add/Edit query']")
    private WebElementFacade AddEditQuery_btn;
    @FindBy(xpath = "//button[text()='+ Apply more filters']")
    private WebElementFacade ApplyMoreFilters_btn;
    @FindBy(xpath = "//div[contains(text(),'No options')]")
    private WebElementFacade noOptions;
    @FindBy(xpath = "//header[text()='Advance filters']")
    private WebElementFacade AdvFiltersScreen;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//header")
    private  WebElementFacade AddEdit_title;
    @FindBy(xpath = "//input[@placeholder='Select query']")
    private WebElementFacade AddEdit_selectquery_dropdown;
    @FindBy(xpath = "//input[@placeholder='Select query' and @value='']")
    private WebElementFacade Blank_selectquery_dropdown;
    @FindBy(xpath = "//div[@class='report-action']//button[@title='Clear']")
    private WebElementFacade clear_selectquery_dropdown;
    @FindBy(xpath = "//span[contains(text(),'enforced')]")
    private WebElementFacade enforced_document;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//input[@placeholder='Enter query name']")
    private WebElementFacade queryname;
    @FindBy(xpath = "//input[@placeholder='Select field']")
    private WebElementFacade AddEdit_Documentfield;
    @FindBy(xpath = "//input[@placeholder='Operators']")
    private WebElementFacade AddEdit_Documentoperator;
    @FindBy(xpath = "//input[@placeholder='Select value']")
    private  WebElementFacade AddEdit_Documentvalue;
    @FindBy(xpath = "//input[@placeholder='Enter value']")
    private  WebElementFacade AddEdit_DocumentIDValue;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//button[text()='+ Add query block']")
    private  WebElementFacade addquery_btn;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//button[text()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//button[text()='Save & Apply']")
    private WebElementFacade save_and_apply_btn;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//button[text()='Apply']")
    private WebElementFacade apply_btn;
    @FindBy(xpath = " //div[@class='qb-actions']//*[name()='svg'][1]")
    private WebElementFacade remove_queryblock;
    @FindBy(xpath = "//div[@class='qb-actions']//*[name()='svg'][2]")
    private WebElementFacade add_queryblock;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Please enter query name']")
    private  WebElementFacade AddEdit_error_msg_queryname;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Please select Query fields']")
    private  WebElementFacade AddEdit_error_msg;
    @FindBy(xpath = "//div[@role='alert']")
    private WebElementFacade Alert_addEdit;

    @FindBy(xpath = "//input[@placeholder='Select family']")
    private WebElementFacade auth_ProductFamily;
    @FindBy(xpath = "//input[@placeholder='Select product']")
    private WebElementFacade auth_Product;
    @FindBy(xpath = "//input[@placeholder='Enter value']")
    private WebElementFacade auth_Tenor;
    @FindBy(xpath = "//input[@placeholder='Select tenor']")
    private WebElementFacade auth_SelectTenor;
    @FindBy(xpath = "//div[@class='select-filter']//div[@role='presentation']//ul/li")
    private WebElement auth_TenorValues;
    @FindBy(xpath = "//div[@class='auth-header']//div[@class='btn-clear clear-disabled']")
    private WebElementFacade clearFilter;
    @FindBy(xpath = "//h4[text()='Auth Currencies']")
    private WebElementFacade authCurrencies;
    @FindBy(xpath = "//button[text()='Currencies']")
    private WebElementFacade currenciesTab;
    @FindBy(xpath = "//button[text()='Currencies pair']")
    private WebElementFacade currenciesPairTab;
    @FindBy(xpath = "//div[text()='All currencies']")
    private WebElementFacade AllCurrencies;
    @FindBy(xpath = "//div[text()='Both - Deliverable & Non Deliverable']")
    private WebElementFacade BothCurrencies;
    @FindBy(xpath = "//h4[text()='Limit Scope']")
    private WebElementFacade limitScope;
    @FindBy(xpath = "//label[text()='Calculation type']")
    private WebElementFacade calculationTypeLabel;
    @FindBy(xpath = "//*[text() = 'Calculation type']//parent::div//input[@placeholder='Select']")
    private WebElementFacade calculationType;
    @FindBy(xpath = "//div[@role = 'presentation' and @data-popper-placement = 'bottom']//div/ul[@id = 'calc-type-select-listbox']/li/p")
    private WebElementFacade calculationTypeValues;
    @FindBy(xpath = "//input[@placeholder='$ Limit value']")
    private WebElementFacade limitValue;
    @FindBy(xpath = "//*[text() = 'Netting type']//parent::div//input[@placeholder='Select']")
    private WebElementFacade NettingType;
    @FindBy(xpath = "//div[@role = 'presentation' and @data-popper-placement = 'top']//div/ul[@id = 'netting-type-select-listbox']/li/p")
    private WebElementFacade NettingTypeValues;
    @FindBy(xpath = "//*[text() = 'Bullion Trades']//parent::div//input[@placeholder='Select']")
    private WebElementFacade bullionTrades;
    @FindBy(xpath = "//label[text()='Bullion Trades']//parent::div//div[@role='presentation']//div/ul[@id = 'bullion-trades-select-listbox']/li/p")
    private WebElementFacade bullionTradesValues;
    @FindBy(xpath = "//label[text()='Delta']//parent::div//input[@placeholder='Select']")
    private WebElementFacade delta;
    @FindBy(xpath = "//label[text()='Delta']//parent::div//div[@role='presentation']//div/ul[@id = 'delta-select-listbox']/li/p")
    private WebElementFacade deltaValues;
    @FindBy(xpath = "//label[text()='Exclude CLS from calculation']//parent::div//input[@placeholder='Select']")
    private WebElementFacade excludeCLS;
    @FindBy(xpath = "//label[text()='Exclude CLS from calculation']//parent::div//div[@role='presentation']//div/ul[@id = 'cls-select-listbox']/li/p")
    private WebElementFacade excludeCLSValues;
    @FindBy(xpath = "//button[text()='Apply filters']")
    private WebElementFacade ApplyFilters;
    @FindBy(xpath = "//input[@value='Select Date']")
    private WebElementFacade DateFilter;

    public void select_existing_query(DataTable table){
        try {
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String,String> dataTable_map= data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            withAction().moveToElement(AddEdit_selectquery_dropdown).click().sendKeys(dataTable.get("query block")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            withAction().pause(Duration.ofSeconds(4)).build().perform();
        }catch (Exception e){
            log.error("Unable to select the existing query");
        }
    }
    public void select_existing_query_ADDEditScreen(DataTable table) {
        try {
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String, String> dataTable_map = data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            withAction().moveToElement(AddEdit_selectquery_dropdown).click().sendKeys(dataTable.get("query block")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to select the existing query");
        }
    }
    public void AddEdit_remove_existing_queryblock(DataTable table){
        try {
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String, String> dataTable_map = data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            if (AddEdit_Documentfield.getText().equalsIgnoreCase(dataTable.get("field"))){
                remove_queryblock.click();
                withAction().pause(Duration.ofSeconds(3)).build().perform();
            }
        }
        catch (Exception e) {
            log.error("Unable to remove the existing queryblock");
        }
    }
    public void AddEdit_queryname(DataTable table){
        StringBuilder random =  DocumentTemplateCreatePageObject.randomStringGenerator();
        try {
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String, String> dataTable_map = data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            withAction().moveToElement(queryname).click().sendKeys(dataTable.get("query name")+random).build().perform();
        }catch (Exception e) {
            log.error("Unable to name query");
        }
    }
    public void AddEdit_queryblock_details(DataTable table){
        try {
            Calendar cal= Calendar.getInstance();
            String Month = ApprovalAgreementCreatePageObject.theMonth(cal.get(Calendar.MONTH));
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String, String> dataTable_map = data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            AddEdit_Documentfield.waitUntilVisible();
            withAction().moveToElement(AddEdit_Documentfield).click().sendKeys(dataTable.get("field")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            AddEdit_Documentoperator.waitUntilVisible();
            withAction().moveToElement(AddEdit_Documentoperator).click().sendKeys(dataTable.get("operator")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            if((dataTable.get("field").equalsIgnoreCase("Document Version ID")) ||(dataTable.get("field").equalsIgnoreCase("Limit Value"))||(dataTable.get("field").equalsIgnoreCase("Document ID"))||(dataTable.get("field").equalsIgnoreCase("Client-2 Funds")) )
            {
                withAction().moveToElement(AddEdit_DocumentIDValue).click().sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }
            else if((dataTable.get("value").equalsIgnoreCase("Current Date")))
            {
                DateFilter.waitUntilVisible().click();
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                System.out.println("Current Dates are :-"+ cal.get(Calendar.DATE) + "Month" + Month);
                System.out.println("Xpath Created is :- "+"//div[contains(text(),'" + Month+ "')]/../following-sibling::div//div//div[text()='"+cal.get(Calendar.DATE)+"']");
                WebElementFacade currentDate = find(By.xpath("//div[contains(text(),'" + Month+ "')]/../following-sibling::div//div//div[text()='"+cal.get(Calendar.DATE)+"']"));
                currentDate.waitUntilVisible().click();
                withAction().pause(Duration.ofSeconds(1)).build().perform();
            }
            else {
                withAction().moveToElement(AddEdit_Documentvalue).click().sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }

        }catch (Exception e) {
            log.error("Unable to make query"+e);
        }
    }
    public void AddEdit_multiple_queryblock_details(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
//        Map<String, String> dataTable_map = data.get(0);
//        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        int no_of_row_data=data.size();
        int block=1;
        for (Map<String, String> row :data){

                AddEdit_Documentfield.waitUntilVisible();
                withAction().moveToElement(find(By.xpath("//div[@class='query-builder-rule']["+block+"]//input[@placeholder='Select field']"))).click().sendKeys(row.get("field")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
                AddEdit_Documentoperator.waitUntilVisible();
                withAction().moveToElement(find(By.xpath("//div[@class='query-builder-rule']["+block+"]//input[@placeholder='Operators']"))).click().sendKeys(row.get("operator")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
                withAction().moveToElement(find(By.xpath("//div[@class='query-builder-rule']["+block+"]//div[3]//input"))).click().sendKeys(row.get("value")).pause(Duration.ofSeconds(2)).build().perform();
                WebElementFacade valueOnListingScreen = find(By.xpath("//div[@role='presentation']//*[text()='" + row.get("value") + "']"));
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                valueOnListingScreen.waitUntilVisible().click();
                withAction().pause(Duration.ofSeconds(2)).build().perform();

            if (row.get("condition").equalsIgnoreCase("and")){
                add_queryblock.click();
                 block++;
            } else if (row.get("condition").equalsIgnoreCase("or")) {
                add_queryblock.click();
                //add or
                withAction().moveToElement(find(By.xpath("//div[@role='group']["+block+"]//button[text()='OR']"))).click().build().perform();
                block++;
            }
            else {
                log.info("Query blocks added");
            }
        }
    }
    public void verifyAdvanceFilterFields(){
        //Auth Scope
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        auth_ProductFamily.waitUntilVisible();
        auth_Product.waitUntilVisible();
        auth_Tenor.waitUntilVisible();
        auth_SelectTenor.waitUntilVisible().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<WebElement> tenorValues = getDriver().findElements(By.xpath("//div[@class='select-filter']//div[@role='presentation']//ul/li"));
        log.info("Tenor Values List: " + String.valueOf(tenorValues.size()));
        List<String> Values = new ArrayList<String>();
        Iterator<WebElement> itr = tenorValues.iterator();
        while(itr.hasNext()){
            Values.add(itr.next().getText());
        }
        List<String> expectedValues = Arrays.asList("Calendar Days", "Business Days", "Months", "Years", "Spot-only", "Up-to-spot");
        System.out.println("Actual values found on page: " + Values);
        System.out.println("Expected values to verify: " + expectedValues);
        for(String expectedValue : expectedValues) {
            Assert.assertTrue(
                    "Validation Failed: Expected text '" + expectedValue + "' was not found in the actual list.",
                    Values.contains(expectedValue)
            );
        }

        clearFilter.waitUntilVisible();
        //Auth Currencies
        authCurrencies.waitUntilVisible();
        currenciesTab.waitUntilVisible();
        currenciesPairTab.waitUntilVisible();
        AllCurrencies.waitUntilVisible();
        BothCurrencies.waitUntilVisible();
        //Limit Scope
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", calculationTypeLabel);
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        calculationTypeLabel.waitUntilVisible();
        calculationType.waitUntilVisible().click();
        calculationTypeValues.waitUntilVisible();
        withAction().pause(Duration.ofSeconds(2)).build().perform();

        List<WebElement> CalValues = getDriver().findElements(By.xpath("//div[@role = 'presentation' and @data-popper-placement = 'bottom']//div/ul[@id = 'calc-type-select-listbox']/li/p"));
        log.info("Calculation Values List: " + String.valueOf(CalValues.size()));
        List<String> calculation = new ArrayList<String>();
        Iterator<WebElement> itr1 = CalValues.iterator();
        while(itr1.hasNext()){
            calculation.add(itr1.next().getText());
        }
        List<String> expectedCalculationValues = Arrays.asList("NOP", "DSL");
        System.out.println("Actual values found on page: " + calculation);
        System.out.println("Expected values to verify: " + expectedCalculationValues);
        for(String expectedCalValue : expectedCalculationValues) {
            Assert.assertTrue(
                    "Validation Failed: Expected text '" + expectedCalValue + "' was not found in the actual list.",
                    calculation.contains(expectedCalValue)
            );
        }

        withAction().pause(Duration.ofSeconds(2)).build().perform();
        limitValue.waitUntilVisible();

        NettingType.waitUntilVisible().click();
        NettingTypeValues.waitUntilVisible();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        List<WebElement> nettingValues = getDriver().findElements(By.xpath("//div[@role = 'presentation' and @data-popper-placement = 'top']//div/ul[@id = 'netting-type-select-listbox']/li/p"));
        log.info("Netting Values List: " + String.valueOf(nettingValues.size()));
        List<String> netting = new ArrayList<String>();
        Iterator<WebElement> itr2 = nettingValues.iterator();
        while(itr2.hasNext()){
            netting.add(itr2.next().getText());
        }
        List<String> expectednettingValues = Arrays.asList("Net excluding USD", "Net including USD", "Gross excluding USD", "Gross including USD", "Longs", "Shorts", "Greater L/S", "Lesser L/S", "Net-Gross including USD", "Net-Gross excluding USD");
        System.out.println("Actual values found on page: " + netting);
        System.out.println("Expected values to verify: " + expectednettingValues);
        for(String expectedNetValue : expectednettingValues) {
            Assert.assertTrue(
                    "Validation Failed: Expected text '" + expectedNetValue + "' was not found in the actual list.",
                    netting.contains(expectedNetValue)
            );
        }

        bullionTrades.waitUntilVisible().click();
        bullionTradesValues.waitUntilVisible();
        withAction().pause(Duration.ofSeconds(2)).build().perform();

        List<WebElement> bullionValues = getDriver().findElements(By.xpath("//label[text()='Bullion Trades']//parent::div//div[@role='presentation']//div/ul[@id = 'bullion-trades-select-listbox']/li/p"));
        log.info("Bullion Values List: " + String.valueOf(bullionValues.size()));
        List<String> BullionTradeValues = new ArrayList<String>();
        Iterator<WebElement> itr3 = bullionValues.iterator();
        while(itr3.hasNext()){
            BullionTradeValues.add(itr3.next().getText());
        }
        List<String> expectedBullionValues = Arrays.asList("Include Metals", "Exclude Metals", "Only Metals");
        System.out.println("Actual values found on page: " + BullionTradeValues);
        System.out.println("Expected values to verify: " + expectedBullionValues);
        for(String expectedTradeValue : expectedBullionValues) {
            Assert.assertTrue(
                    "Validation Failed: Expected text '" + expectedTradeValue + "' was not found in the actual list.",
                    BullionTradeValues.contains(expectedTradeValue)
            );
        }

        delta.waitUntilVisible().click();
        deltaValues.waitUntilVisible();
        withAction().pause(Duration.ofSeconds(2)).build().perform();

        List<WebElement> deltaValues = getDriver().findElements(By.xpath("//label[text()='Delta']//parent::div//div[@role='presentation']//div/ul[@id = 'delta-select-listbox']/li/p"));
        log.info("Delta Values List: " + String.valueOf(deltaValues.size()));
        List<String> delValues = new ArrayList<String>();
        Iterator<WebElement> itr4 = deltaValues.iterator();
        while(itr4.hasNext()){
            delValues.add(itr4.next().getText());
        }
        List<String> expectedDeltaValues = Arrays.asList("No", "Yes");
        System.out.println("Actual values found on page: " + delValues);
        System.out.println("Expected values to verify: " + expectedDeltaValues);
        for(String DeltaexpectedValue : expectedDeltaValues) {
            Assert.assertTrue(
                    "Validation Failed: Expected text '" + DeltaexpectedValue + "' was not found in the actual list.",
                    delValues.contains(DeltaexpectedValue)
            );
        }

//        delta.click();
        excludeCLS.waitUntilVisible().click();
        excludeCLSValues.waitUntilVisible();
        withAction().pause(Duration.ofSeconds(2)).build().perform();

        List<WebElement> clsValues = getDriver().findElements(By.xpath("//label[text()='Exclude CLS from calculation']//parent::div//div[@role='presentation']//div/ul[@id = 'cls-select-listbox']/li/p"));
        log.info("Delta Values List: " + String.valueOf(clsValues.size()));
        List<String> ValuesCLS = new ArrayList<String>();
        Iterator<WebElement> itr5 = clsValues.iterator();
        while(itr5.hasNext()){
            ValuesCLS.add(itr5.next().getText());
        }
        List<String> expectedCLSValues = Arrays.asList("No", "Yes");
        System.out.println("Actual values found on page: " + ValuesCLS);
        System.out.println("Expected values to verify: " + expectedCLSValues);
        for(String CLSCalexpectedValue : expectedCLSValues) {
            Assert.assertTrue(
                    "Validation Failed: Expected text '" + CLSCalexpectedValue + "' was not found in the actual list.",
                    ValuesCLS.contains(CLSCalexpectedValue)
            );
        }
    }
    public void AddAuthScopeValuesInAdvanceFilters(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        withAction().moveToElement(auth_ProductFamily).click().sendKeys(dataTable.get("Product Family")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        if(dataTable.containsKey("Product"))
        {
            String[] splitValuesArray = dataTable.get("Product").split(",");
            auth_Product.waitUntilClickable().click();
            for (String eachValue : splitValuesArray) {
                WebElement eachValueElement = getDriver().findElement(By.xpath("//*[contains(text(),'"+eachValue+"')]"));
                withAction().moveToElement(eachValueElement).click().pause(Duration.ofSeconds(1)).build().perform();
            }
        }
        withAction().moveToElement(auth_Tenor).click().sendKeys(dataTable.get("Tenor Value")).pause(Duration.ofSeconds(2)).build().perform();
        withAction().moveToElement(auth_SelectTenor).click().sendKeys(dataTable.get("Tenor")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
    }
}