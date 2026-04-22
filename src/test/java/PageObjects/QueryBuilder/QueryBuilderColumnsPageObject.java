package PageObjects.QueryBuilder;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.When;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
@Slf4j
@Data
public class QueryBuilderColumnsPageObject extends PageObject {
    Actions act = new Actions(getDriver());


    @FindBy(xpath = "//button[text()='Column Selection']")
    private WebElementFacade columnsSelection_btn;
    @FindBy(xpath = "//div[@class='search-add-container col-search']//input")
    private WebElementFacade search_bar;
    @FindBy(xpath = "//input[@name='checkbox']")
    private WebElementFacade checkbox_search;
    @FindBy(xpath = "//button[text()='Apply']")
    private WebElementFacade apply_search;
    @FindBy(xpath = "//button[text()='Cancel']")
    private WebElementFacade cancel_search;
    @FindBy(xpath = "//th[text()='CreditLink Sync Status']")
    private WebElementFacade creditLinkStatus;
    @FindBy(xpath = "//span[text()='sent']")
    private WebElementFacade creditLinkSentStatus;
    @FindBy(xpath = "//tbody//tr[1]//td[count(//th[contains(.,'Document Type')]/preceding-sibling::th)+1]")
    private WebElementFacade filterResults;
    @FindBy(xpath = "//button[@title='Close']")
    private WebElementFacade closeDropDown;
    @FindBy(xpath = "//div[@class = 'title' and text()='Documents']")
    private WebElementFacade DocumentTitle;
    @FindBy(xpath = "(//div[@class='icon']/*[name()='svg'])[1]")
    private WebElementFacade clickOnCrossIcon;
    @FindBy(xpath = "//th[text() = 'Client-2 Funds']//input[@placeholder = 'Search']")//input[@placeholder='Search']/ancestor::div//th[text()='Client-2 Funds']
    private WebElementFacade FundSearch;
    @FindBy(xpath = "//button[@class='funds-count link']")
    private WebElementFacade FundCount;
    @FindBy(xpath = "//button[@class ='funds-count ' and text()='No Funds']")
    private WebElementFacade NoFunds;
    @FindBy(xpath = "//*[text()='Yes']")
    private WebElementFacade YesButon;
    @FindBy(xpath = "(//button[@aria-label='Delete'])[1]")
    private WebElementFacade DeleteIconIndex;
    @FindBy(xpath = "(//button[@aria-label='Terminate'])[1]")
    private WebElementFacade TerminateIconIndex;
    @FindBy(xpath = "//div[@class='drag-handle']")
    private List<WebElementFacade> DragHandleCount;
    @FindBy(xpath = "(//div[@class='columns-content']//span)[1]")
    private WebElementFacade FirstPosition_Column;
    @FindBy(xpath = "(//div[@class='columns-content']//span)[3]")
    private WebElementFacade ThirdPosition_Column;
    @FindBy(xpath = "//button[text()='Apply']")
    private WebElementFacade ApplyButton;

    public void selectSearchBar() {
        search_bar.waitUntilPresent().click();
    }

    public void deleteTerminateDoc(){
        List<WebElement> deleteIcon = getDriver().findElements(By.xpath("//button[@aria-label='Delete']"));
        for(int i =0; i<deleteIcon.size(); i++){
            DeleteIconIndex.click();
            YesButon.click();
        }

        List<WebElement> terminateIcon = getDriver().findElements(By.xpath("//button[@aria-label='Terminate']"));
        for(int i =0; i<deleteIcon.size(); i++){
            TerminateIconIndex.click();

        }
    }
////table[@class='doc-table']//tbody/tr
    public void columnText_search(DataTable columns) {
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        List<Map<String, String>> data = columns.asMaps(String.class, String.class);
        for (Map<String, String> dataTable : data) {
            search_bar.clear();
            withAction().moveToElement(search_bar).click().sendKeys(dataTable.get("Column Name")).build().perform();
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            if (checkbox_search.isSelected()) {
                clickOnCrossIcon.waitUntilVisible();
                withAction().moveToElement(clickOnCrossIcon).click();
            } else {
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                withAction().moveToElement(checkbox_search).click().pause(Duration.ofSeconds(2)).build().perform();
            }
        }
//            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", apply_search);
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            withAction().moveToElement(apply_search).click().pause(Duration.ofSeconds(2)).build().perform();
     }

    public void verifyAllColumns(DataTable columns) {

        List<Map<String, String>> data = columns.asMaps(String.class, String.class);

        for (Map<String, String> dataTable : data) {
            String columnName = dataTable.get("Column Name");
            String valueToType = dataTable.get("value").trim();

            String filterXPath = "//th[normalize-space(.)='" + columnName + "']//input";

            try {
                WebElementFacade filterOnListingScreen = find(By.xpath(filterXPath));

                getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);

                // Wait for it to be clickable (replaces pause())
                filterOnListingScreen.waitUntilClickable();

                if (columnName.contains("PB") || columnName.contains("EB") || columnName.contains("Client")) {
                    if (valueToType.equalsIgnoreCase("A1 Fund SPC")) {
                        filterOnListingScreen.type(valueToType);find(By.xpath("//div[@role='presentation']")).withTimeoutOf(Duration.ofSeconds(5)).waitUntilVisible();
                        Actions act = new Actions(getDriver());
                        act.sendKeys(Keys.ARROW_DOWN).sendKeys(Keys.RETURN).build().perform();
                    } else {
                        filterOnListingScreen.type(valueToType);
                        String dropdownOptionXPath = "//div[@role='presentation']//*[normalize-space()='" + valueToType + "']";
                        WebElementFacade valueOnListingScreen = find(By.xpath(dropdownOptionXPath));
                        valueOnListingScreen.withTimeoutOf(Duration.ofSeconds(10)).shouldBeVisible();
                        valueOnListingScreen.click();
                    }
                } else {
                    filterOnListingScreen.typeAndEnter(valueToType);
                }
                Actions shiftTabAction = new Actions(getDriver());
                shiftTabAction.keyDown(Keys.SHIFT).sendKeys(Keys.TAB).keyUp(Keys.SHIFT).build().perform();
            } catch (AssertionError e) {
                log.error("Validation FAILED: Column '{}', value '{}'. Element not visible. Error: {}", columnName, valueToType, e.getMessage(), e);
                Assert.fail("Validation FAILED: Column '" + columnName + "'. Element not visible. See logs.");
            } catch (Exception e) {
                log.error("Failed to filter column '{}' with value '{}'. Error: {}", columnName, valueToType, e.getMessage(), e);
                Assert.fail("Test failed: Could not filter column '" + columnName + "'. See logs.");
            }
        }
    }

    public void verifyColumn(DataTable columns) {
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        List<Map<String, String>> data = columns.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            WebElementFacade filterOnListingScreen = find(By.xpath("//th[.//span[normalize-space()='" + dataTable.get("Column Name") + "']]//input"));
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
            withAction().pause(Duration.ofSeconds(1)).build().perform();
            evaluateJavascript("arguments[0].click();", filterOnListingScreen);
            filterOnListingScreen.clear();
            if(dataTable.get("Column Name").contains("PB") || dataTable.get("Column Name").contains("EB") || dataTable.get("Column Name").contains("Client"))
            {
                if(dataTable.get("value").trim().equalsIgnoreCase("A1 Fund SPC"))
                {
                    withAction().pause(Duration.ofSeconds(5)).sendKeys(dataTable.get("value").trim()).pause(Duration.ofSeconds(5)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
                }
                else {
                    withAction().sendKeys(dataTable.get("value").trim()).pause(Duration.ofSeconds(5)).build().perform();
                    WebElementFacade valueOnListingScreen = find(By.xpath("//div[@role='presentation']//*[text()='" + dataTable.get("value").trim() + "']"));
                    withAction().pause(Duration.ofSeconds(5)).build().perform();
                    valueOnListingScreen.waitUntilPresent();
                    evaluateJavascript("arguments[0].scrollIntoView({block: 'center'});", valueOnListingScreen);
                    evaluateJavascript("arguments[0].click();", valueOnListingScreen);
                }
            }
            else {
                withAction().pause(Duration.ofSeconds(5)).sendKeys(dataTable.get("value").trim()).pause(Duration.ofSeconds(5)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
            }
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            withAction().keyDown(Keys.SHIFT).sendKeys(Keys.TAB).keyUp(Keys.SHIFT).build().perform();
        }
    }

    public void user_Validates_the_columns_are_displayed_on_Dashboard(DataTable table) {

        List<Map<String, String>> data = table.asMaps(String.class, String.class);

        for (Map<String, String> dataTable : data) {
            String columnName = dataTable.get("Column Name");
            String columnHeaderXPath = "//th[normalize-space(.)='" + columnName + "']";
            try {
                WebElementFacade columnHeader = find(By.xpath(columnHeaderXPath));
                getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'nearest', inline: 'nearest' });", columnHeader);
                columnHeader.withTimeoutOf(Duration.ofSeconds(10)).shouldBeVisible();
                log.info("Validation successful: Column '{}' is displayed.", columnName);
            }
            catch (AssertionError e) {
                log.error("Validation FAILED: Column '{}' was not found or is not visible.", columnName, e);
                Assert.fail("Validation FAILED: Column '" + columnName + "' was not found or is not visible.");
            }
        }
    }

    public void filterAndSelectColumnValues(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + dataTable.get("Column Name") + "']//input"));
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
            filterOnListingScreen.click();
            filterOnListingScreen.clear();
            if(dataTable.get("Column Name").contains("PB") || dataTable.get("Column Name").contains("EB") || dataTable.get("Column Name").contains("Client"))
            {
                withAction().sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(3)).build().perform();
                WebElementFacade valueOnListingScreen = find(By.xpath("//div[@role='presentation']//*[text()='" + dataTable.get("value") + "']"));
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                valueOnListingScreen.waitUntilVisible().click();
            }
            else {
                withAction().pause(Duration.ofSeconds(1)).sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(3)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
            }
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            if(!dataTable.get("Column Name").equalsIgnoreCase("Document Type")) {
                closeDropDown.click();
            }
            withAction().pause(Duration.ofSeconds(1)).build().perform();
        }
    }

    public void validateColumnValues(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            Assert.assertTrue(find(By.xpath("//*[text()='" + dataTable_map.get("Column Name") + "']")).isPresent());
            withAction().pause(Duration.ofSeconds(5)).build().perform();
        }
    }

    public void validateColumnAreAdded(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            Assert.assertTrue(find(By.xpath("//*[text()='" + dataTable_map.get("Column Name") + "']")).isVisible());
            withAction().pause(Duration.ofSeconds(2)).build().perform();
        }
    }
    public void ClientFund(){
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",FundCount);
        FundCount.waitUntilClickable();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        FundCount.click();
    }
    public void SearchFund(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
//        WebElementFacade filterOnListingScreen = find(By.xpath("//th[contains(., 'Client-2 Funds') and contains(., '"+dataTable.get("Column Name")+"')]//input)"));
//        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
//        WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + dataTable.get("Column Name") + "']//input"));
//        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
        try {
            withAction().moveToElement(FundSearch).click().pause(Duration.ofSeconds(2)).build().perform();
            withAction().sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to search the Fund"+e);
            Assert.fail();
        }
}
    public void NoFundsVisible(){
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",NoFunds);
        withAction().pause(Duration.ofSeconds(5)).build().perform();

        Assert.assertTrue(NoFunds.isVisible());
    }
    public void validateColumnSequence_withDocumentAction(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            Assert.assertTrue(find(By.xpath("//th[text()='Document Action']/following-sibling::th[text()='" + dataTable_map.get("Column Name") + "']")).isVisible());
            withAction().pause(Duration.ofSeconds(1)).build().perform();
        }
    }
    public void validateColumnSequence_withStatusAndCurrencies(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            Assert.assertTrue(find(By.xpath("//th[text()='Document Type']/following-sibling::th[text()='" + dataTable_map.get("Column Name") + "']")).isVisible());
            Assert.assertTrue(find(By.xpath("//th[text()='Allowed Currencies']/following-sibling::th[text()='" + dataTable_map.get("Column Name") + "']")).isVisible());
            withAction().pause(Duration.ofSeconds(1)).build().perform();
        }
    }

    public void DragAndDropColumnSelection(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            WebElement source = getDriver().findElement(By.xpath("//div[@class='column-selection-wrapper']//span[text()='"+dataTable_map.get("Column Name")+"']/ancestor::div[1]/div"));

            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", source);
            act.dragAndDrop(source, FirstPosition_Column).build().perform();
            act.pause(Duration.ofSeconds(2)).build().perform();
        }
    }
    public void DragAndDropColumnSelection_3rdPosition(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            WebElement source = getDriver().findElement(By.xpath("//div[@class='column-selection-wrapper']//span[text()='"+dataTable_map.get("Column Name")+"']/ancestor::div[1]/div"));

            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", source);
            act.clickAndHold(source).moveToElement(ThirdPosition_Column).moveByOffset(0, 10).pause(Duration.ofSeconds(1)).release().build().perform();
            act.pause(Duration.ofSeconds(2)).build().perform();

        }
    }
    public void VerifySequence(DataTable table)
    {
        int i = 1;
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            WebElement element = getDriver().findElement(By.xpath("//tr//th//span[text()='" + dataTable_map.get("Sequence") + "']"));
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", element);
            withAction().pause(Duration.ofSeconds(1)).build().perform();

            Assert.assertTrue(getDriver().findElement(By.xpath("(//tr//th[" + i + "]//span)[1]")).getText().equalsIgnoreCase(dataTable_map.get("Sequence")));
            i++;
        }}
    public void creditLinkCLSyncStatusValidation() {
        try {
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", creditLinkStatus);
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            if (creditLinkStatus.isVisible()) {
                if (creditLinkSentStatus.isVisible()) {
                    log.info("Validation Successful: CreditLink Sync Status is 'sent'.");
                } else {
                    log.error("Validation Failed: 'sent' status NOT found.");
                    throw new AssertionError("Expected 'sent' status was not found in the CreditLink Sync Status column.");
                }
            } else {
                log.error("CreditLink Status container is not visible even after scrolling.");
                throw new AssertionError("CreditLink Status container is missing from the UI.");
            }
        } catch (Exception e) {
            log.error("Error during CreditLink status validation: " + e.getMessage());
            throw e;
        }
    }
}