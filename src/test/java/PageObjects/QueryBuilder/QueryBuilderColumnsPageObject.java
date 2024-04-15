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
        List<List<String>> data = table.asLists(String.class);
        for (List<String> datarow : data) {

            try {
                search_bar.sendKeys(datarow.get(0));
                Actions act=new Actions(getDriver());
                act.pause(Duration.ofSeconds(3)).build().perform();
                if(!checkbox_search.isSelected()){
                    checkbox_search.click();
                }
                search_bar.clear();
            } catch (Exception e) {
                log.error("Unable to add Column-->" + e);
                Assert.fail();
            }
        }
        withAction().moveToElement(apply_search).click().pause(Duration.ofSeconds(2)).build().perform();
    }
    public void verifyColumn(DataTable table) {
        List<List<String>> data = table.asLists(String.class);
        for (List<String> datarow : data) {

            try {
                System.out.println(datarow.get(0));
                WebElementFacade element = find(By.xpath("//th[text()='"+datarow.get(0)+"']"));
                ((JavascriptExecutor) getDriver()).executeScript("arguments[0].scrollIntoView();", element);
                Assert.assertTrue(element.isVisible());
            } catch (Exception e) {
                log.error("Unable to verify Column-->" + e);
                Assert.fail();
            }
        }
    }
}