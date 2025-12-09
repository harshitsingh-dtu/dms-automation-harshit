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
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
@Slf4j
@Data
public class QueryBuilderColumnsPageObject extends PageObject {
    @FindBy(xpath = "//button[text()='Columns Selection']")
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
    @FindBy(xpath = "//tbody//tr[1]//td[4]")
    private WebElementFacade filterResults;
    @FindBy(xpath = "//button[@title='Close']")
    private WebElementFacade closeDropDown;
    @FindBy(xpath = "//div[@class = 'title' and text()='Documents']")
    private WebElementFacade DocumentTitle;
    @FindBy(xpath = "(//div[@class='icon']/*[name()='svg'])[1]")
    private WebElementFacade clickOnCrossIcon;
    @FindBy(xpath = "//input[@placeholder='Search']/ancestor::div//th[text()='Client-2 Funds']")
    private WebElementFacade FundSearch;
    @FindBy(xpath = "//button[@class='funds-count link']")
    private WebElementFacade FundCount;
    @FindBy(xpath = "//button[@class ='funds-count ' and text()='No Funds']")
    private WebElementFacade NoFunds;
    @FindBy(xpath = "//button[@class ='funds-count link' and text()='1']")
    private WebElementFacade FundCountValue;


    public void selectSearchBar() { search_bar.waitUntilVisible().click();
    }
    public void columnText_search(DataTable columns) {
        withAction().pause(Duration.ofSeconds(1)).build().perform();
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
            withAction().moveToElement(apply_search).click().pause(Duration.ofSeconds(2)).build().perform();
     }
    public void verifyColumn(DataTable columns) {
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        List<Map<String, String>> data = columns.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + dataTable.get("Column Name") + "']//input"));
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
            filterOnListingScreen.click();
            filterOnListingScreen.clear();
            if(dataTable.get("Column Name").contains("PB") || dataTable.get("Column Name").contains("EB") || dataTable.get("Column Name").contains("Client"))
            {
                if(dataTable.get("value").trim().equalsIgnoreCase("A1 Fund SPC"))
                {
                    withAction().pause(Duration.ofSeconds(1)).sendKeys(dataTable.get("value").trim()).pause(Duration.ofSeconds(3)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
                }
                else {
                    withAction().sendKeys(dataTable.get("value").trim()).pause(Duration.ofSeconds(3)).build().perform();
                    WebElementFacade valueOnListingScreen = find(By.xpath("//div[@role='presentation']//*[text()='" + dataTable.get("value") + "']"));
                    withAction().pause(Duration.ofSeconds(2)).build().perform();
                    valueOnListingScreen.waitUntilVisible().click();
                }
            }
            else {
                withAction().pause(Duration.ofSeconds(1)).sendKeys(dataTable.get("value").trim()).pause(Duration.ofSeconds(3)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
            }
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            withAction().keyDown(Keys.SHIFT).sendKeys(Keys.TAB).keyUp(Keys.SHIFT).build().perform();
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
            Assert.assertTrue(find(By.xpath("//*[text()='" + dataTable_map.get("Column Name") + "']")).isVisible());
            withAction().pause(Duration.ofSeconds(2)).build().perform();
        }
    }
    public void validateColumnAreAdded(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            Assert.assertTrue(find(By.xpath("//*[text()='" + dataTable_map.get("Column Name") + "']")).isVisible());
            withAction().pause(Duration.ofSeconds(2)).build().perform();
        }
    }
    public void ClientFund(){
        WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + ("Client-2 Funds")+"']//input"));
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
        FundCount.waitUntilClickable();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        FundCount.click();
    }
    public void SearchFund(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + dataTable.get("Column Name") + "']//input"));
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", filterOnListingScreen);
        try {
            withAction().moveToElement(FundSearch).click().sendKeys(dataTable.get("value")).build().perform();
            withAction().pause(Duration.ofSeconds(4)).build().perform();
        }catch (Exception e){
            log.error("Unable to search the Fund"+e);
            Assert.fail();
        }
}
    public void NoFundsVisible(){
        withAction().pause(Duration.ofSeconds(2)).build().perform();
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
}