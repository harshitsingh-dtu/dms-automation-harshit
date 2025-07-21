package PageObjects.QueryBuilder;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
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

    public void selectSearchBar() { search_bar.waitUntilVisible().click();
    }
    public void columnText_search(List<String> filters) {
        try {
            for (int begin = 1; begin < filters.size(); begin++) {
                search_bar.clear();
                search_bar.sendKeys(filters.get(begin));
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                if (checkbox_search.isSelected()) {
                    cancel_search.waitUntilVisible();
                    withAction().moveToElement(cancel_search).click();
                } else {
                    withAction().pause(Duration.ofSeconds(2)).build().perform();
                    withAction().moveToElement(checkbox_search).click().pause(Duration.ofSeconds(2)).build().perform();
                }
            }
            withAction().moveToElement(apply_search).click().pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e) {
            log.error("Unable to add Column-->" + e);
            Assert.fail();
        }
     }
    public boolean verifyColumn(List<String> filter) {
        boolean result = false;
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            for (int begin = 1; begin < filter.size(); begin++) {
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + filter.get(begin) + "']"));
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                result= filterOnListingScreen.isDisplayed();
            }
            return result;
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
            WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + dataTable_map.get("Column Name") + "']//input"));
            withAction().pause(Duration.ofSeconds(2)).build().perform();
        }
    }
}