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


    public void selectColumns() {
        columnsSelection_btn.waitUntilClickable().click();
    }
    public void selectSearchBar() { search_bar.waitUntilVisible().click();
    }
    public void columnText_search(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().moveToElement(search_bar).sendKeys(dataTable.get("Column Text")).pause(Duration.ofSeconds(2)).build().perform();

            if (checkbox_search.isSelected()) {
                cancel_search.waitUntilVisible();
                withAction().moveToElement(cancel_search).click();
            }
            else {
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                withAction().moveToElement(checkbox_search).click().pause(Duration.ofSeconds(2)).build().perform();
//            search_bar.clear();
                withAction().moveToElement(apply_search).click().pause(Duration.ofSeconds(2)).build().perform();
            }
        } catch (Exception e) {
            log.error("Unable to add Column-->" + e);
            Assert.fail();
        }
        withAction().moveToElement(apply_search).click().pause(Duration.ofSeconds(2)).build().perform();
    }
    public void verifyColumn(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        String columntext = dataTable.get("Column Text");
        try{
            Assert.assertTrue(find(By.xpath("//th[text()='"+columntext+"']")).isVisible());
//            (By.xpath("//th[text()='"+dataTable.get("Column Text")+"']")

        } catch (Exception e) {
            log.error("Unable to verify Column-->" + e);
            Assert.fail();
        }
    }
}