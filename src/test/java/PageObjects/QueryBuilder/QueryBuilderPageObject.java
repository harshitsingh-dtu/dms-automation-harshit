package PageObjects.QueryBuilder;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Data
@Slf4j
public class QueryBuilderPageObject extends PageObject {
    @FindBy(xpath = "//button[text()='+ Add/Edit query']")
    private WebElementFacade AddEditQuery_btn;
    @FindBy(xpath = "//input[@placeholder='Select query']")
    private  WebElementFacade SelectQuery_dropdown;
    @FindBy(xpath = "//div[contains(text(),'No options')]")
    private WebElementFacade noOptions;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//header")
    private  WebElementFacade AddEdit_title;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//input[@placeholder='Select query']")
    private WebElementFacade AddEdit_selectquery_dropdown;
    @FindBy(xpath = "//div[@class='query-builder-wrapper']//input[@placeholder='Enter query name']")
    private WebElementFacade queryname;
    @FindBy(xpath = "//input[@placeholder='Select field']")
    private WebElementFacade AddEdit_Documentfield;
    @FindBy(xpath = "//input[@placeholder='Operators']")
    private WebElementFacade AddEdit_Documentoperator;
    @FindBy(xpath = "//input[@placeholder='Enter value']")
    private  WebElementFacade AddEdit_Documentvalue;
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
        try {
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String, String> dataTable_map = data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            withAction().moveToElement(queryname).click().sendKeys(dataTable.get("query name")).build().perform();
        }catch (Exception e) {
            log.error("Unable to name query");
        }
    }
    public void AddEdit_queryblock_details(DataTable table){
        try {
            List<Map<String, String>> data = table.asMaps(String.class, String.class);
            Map<String, String> dataTable_map = data.get(0);
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            AddEdit_Documentfield.waitUntilVisible();
            withAction().moveToElement(AddEdit_Documentfield).click().sendKeys(dataTable.get("field")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            AddEdit_Documentoperator.waitUntilVisible();
            withAction().moveToElement(AddEdit_Documentoperator).click().sendKeys(dataTable.get("operator")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            withAction().moveToElement(AddEdit_Documentvalue).click().sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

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
            withAction().moveToElement(find(By.xpath("//div[@class='query-builder-rule']["+block+"]//input[@placeholder='Enter value']"))).click().sendKeys(row.get("value")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            if (row.get("condition").equalsIgnoreCase("and")){
                add_queryblock.click();
                //add and
                withAction().moveToElement(find(By.xpath("//div[@role='group']["+block+"]//button[text()='AND']"))).click().build().perform();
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


}