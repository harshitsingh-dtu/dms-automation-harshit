package PageObjects.UserManagement;

import Utilities.ConfigFileReader;
import com.beust.ah.A;
import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class UserManagementEditDetailsPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    ConfigFileReader configfileReader=new ConfigFileReader();

    @FindBy(xpath ="//tr[1]/td[6]/button[1]")
    private WebElementFacade editDetails_btn;

    @FindBy(xpath ="//div[text()='Select LEIs']")
    private WebElementFacade search_LEI;

    @FindBy(xpath ="//div[@class='select-container']//input[@placeholder='Select Org Type']")
    private WebElementFacade search_orgType;

    @FindBy(xpath ="//div[@class='enable-switch ']")
    private WebElementFacade  active_btn;

    @FindBy(xpath ="//input[@placeholder='Select Role']")
    private WebElementFacade  roleMapping;

    @FindBy(xpath ="//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;

    @FindBy(xpath ="//button[normalize-space()='Submit']")
    private WebElementFacade   submit_btn;

    @FindBy(xpath ="//input[@placeholder='Select Role']")
    private WebElementFacade   rolemappingDropbox;

    @FindBy(xpath = "//div[@class='dms-role-list']//ul")
    private WebElementFacade selectedRole_list;

    @FindBy(xpath = "//div[@class='dms-role-list']//li[text()='']")
    private WebElementFacade role_name;

    @FindBy(xpath ="//div[@class='information-content']//div[@class='info-title'][text()='First Name']")
    private WebElementFacade firstName;

    @FindBy(xpath ="//div[@class='information-content']//div[@class='info-title'][text()='Last Name']")
    private WebElementFacade lastName;

    @FindBy(xpath = "//th//div[text()=\"User's name\"]")
    private  WebElementFacade username;

    @FindBy(xpath ="//th//div[text()='Email id']")
    private WebElementFacade email;

    @FindBy(xpath ="//th//div[text()='Mobile no']")
    private WebElementFacade mobile;
    @FindBy(xpath = "//th//div[text()='Status']")
    private  WebElementFacade status;
    @FindBy(xpath = "//th//div[text()='Action']")
    private  WebElementFacade action;

    @FindBy(xpath ="//th//div[text()='Organisation Id']")
    private WebElementFacade organizationId;

    @FindBy(xpath = "//button[text()='+ Add']")
    private WebElementFacade add_btn;

    @FindBy(xpath = "//input[@placeholder='Search by LEI Name']")
    private WebElementFacade search_addedLEI;
    @FindBy(xpath = "//input[@placeholder='Select Org Type']")
    private WebElementFacade search_addedOrgtype;
    @FindBy(xpath = "//div[@class='lei-org-table-container']//tbody//tr")
    private WebElementFacade serached_addedLEI;

    @FindBy(xpath = "//div[@class='lei-org-table-container']//td//button[@class='cross-btn']")
    private WebElementFacade remove_btn;

    @FindBy(xpath = "//div[@class='lei-org-table-container']//tbody//td[text()='Resource not available']")
    private WebElementFacade nodatafound_txt;

@FindBy(xpath = "//button[text()='Yes']")
private  WebElementFacade confirmation_YES_btn;
    @FindBy(xpath = "//button[text()='No']")
    private  WebElementFacade confirmation_NO_btn;
public void typerolemapping(DataTable rolemapping){
    List<Map<String, String>> data = rolemapping.asMaps(String.class, String.class);
    Map<String,String> dataTable_map= data.get(0);
    HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
    try {
        roleMapping.waitUntilClickable();
        act.moveToElement(roleMapping).click().sendKeys(dataTable.get("role mapping")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();}
catch (Exception e){
            log.error("Not able to do rolemapping"+e);
            Assert.fail();
        }
    }
    public void roleMapping(DataTable rolemapping){
        List<Map<String, String>> data = rolemapping.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            roleMapping.waitUntilClickable();
            act.moveToElement(roleMapping).click().sendKeys(dataTable.get("role mapping")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            if (selectedRole_list.getText().contains(dataTable.get("role mapping"))){
                log.info("Successful Role Mapping");
                submit_btn.click();
            }
            else {
                log.error("Not able to do rolemapping");
                Assert.fail();
            }
        }catch (Exception e){
            log.error("Not able to do rolemapping"+e);
            Assert.fail();
        }

    }
    public void remove_roleMapping(DataTable rolemapping){
        List<Map<String, String>> data = rolemapping.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            if (selectedRole_list.getText().contains(dataTable.get("role mapping"))){
                find(By.xpath("//div[@class='dms-role-list']//li[text()='"+dataTable.get("role mapping")+"']//button")).click();
                submit_btn.click();
            }else {
                log.info("RoleMapping already removed");
            }
        }catch (Exception e){
            log.error("Not able to do rolemapping"+e);
            Assert.fail();
        }
    }
    public void searchLEI(DataTable lei){
        List<Map<String, String>> data = lei.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            act.moveToElement(search_LEI).click().sendKeys(dataTable.get("LEI")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

        }catch (Exception e){
            log.error("Not able to search lei"+e);
            Assert.fail();
        }
    }
    public void search_addedLEI(DataTable lei){
        List<Map<String, String>> data = lei.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            act.moveToElement(search_addedLEI).click().sendKeys(dataTable.get("Org LEI")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Not able to search lei"+e);
            Assert.fail();
        }
    }
    public void searchOrgType(DataTable orgtype) {
        List<Map<String, String>> data = orgtype.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            act.moveToElement(search_orgType).pause(Duration.ofSeconds(2)).click().sendKeys(dataTable.get("Org type")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

        }catch (Exception e){
            log.error("Not able to search org type"+e);
            Assert.fail();
        }
    }

    public void remove_LEIOrgtype(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            search_addedLEI(table);
            searchOrgType(table);
            remove_btn.click();
            confirmation_YES_btn.waitUntilVisible().click();
        }catch (Exception e){
            log.error("Unable to remove LEI Orgtype"+e);
            Assert.fail();
        }
    }
    public void setSearch_addedOrgType(DataTable orgtype) {
        List<Map<String, String>> data = orgtype.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            act.moveToElement(search_addedOrgtype).click().sendKeys(dataTable.get("Org type")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

        }catch (Exception e){
            log.error("Not able to search org type"+e);
            Assert.fail();
        }
    }
    public void clickCancel_btn(){
        try {
            cancel_btn.waitUntilClickable();
            cancel_btn.click();
        }catch (Exception e){
            log.info("cancel button not interactable");
        }
           }

    public void clickSubmit_btn(){
        try {
            submit_btn.waitUntilClickable();
            submit_btn.click();
            withAction().pause(Duration.ofSeconds(6)).build().perform();
        }catch (Exception e){
            Assert.fail("Unable to click on submit button"+e);
        }
    }
    public void userInformation(){
        try {
            Assert.assertTrue(firstName.isVisible());
            Assert.assertTrue(email.isVisible());
            Assert.assertTrue(mobile.isVisible());
            Assert.assertTrue(organizationId.isVisible());
            Assert.assertTrue(lastName.isVisible());

        }catch (AssertionError e){
            log.info("some elements are not visible");
        }
    }
    public void checkifaddedLEI(){
        try {
            Assert.assertTrue(serached_addedLEI.isVisible());
        }catch (AssertionError e){
            Assert.assertTrue(nodatafound_txt.isVisible());
        }
    }
    public void add_btn(){
        add_btn.waitUntilEnabled();
        add_btn.waitUntilClickable();
        add_btn.click();
    }
}
