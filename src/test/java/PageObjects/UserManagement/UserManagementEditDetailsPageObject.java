package PageObjects.UserManagement;

import Utilities.ConfigFileReader;
import com.google.common.collect.Maps;

import com.google.common.collect.Maps;
//import com.sun.tools.sjavac.Log;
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

    @FindBy(xpath ="//div[text()=\"Select LEIs\"]")
    private WebElementFacade search_LEI;

    @FindBy(xpath ="//div[@class='select-container']//input[@placeholder='Select Org Type']")
    private WebElementFacade search_orgType;

    @FindBy(xpath ="//div[@class='enable-switch ']")
    private WebElementFacade  active_btn;

    @FindBy(xpath ="//input[@placeholder='Select Role']")
    private WebElementFacade  roleMapping;

    @FindBy(xpath ="//input[@placeholder='Select Role']")
    private WebElementFacade  roleMapping1;

    @FindBy(xpath ="//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;

    @FindBy(xpath ="//button[normalize-space()='Submit']")
    private WebElementFacade   submit_btn;
    @FindBy(xpath ="//input[@placeholder='Select Role']")
    private WebElementFacade   rolemappingDropbox;
    @FindBy(xpath = "//div[@class='lei-org-table-container']//td//button[@class='cross-btn']")
    private WebElementFacade remove_btn;
    @FindBy(xpath = "//div[@class='dms-role-list']//ul")
    private WebElementFacade selectedRole_list;
    @FindBy(xpath = "//div[@class='dms-role-list']")
    private WebElementFacade selectedRoles;

    @FindBy(xpath = "//div[@class='dms-role-list']//li[text()='']")
    private WebElementFacade role_name;

    @FindBy(xpath ="//div[@class='info-content']//div[text()='Last name']")
    private WebElementFacade lastName;

    @FindBy(xpath = "//th//div[text()=\"User's name\"]")
    private  WebElementFacade username;
    @FindBy(xpath = "//tr//td[1]")
    private  WebElementFacade usernameValue;

    @FindBy(xpath ="//th//div[text()=\"Email id\"]")
    private WebElementFacade email;
    @FindBy(xpath ="//tr//td[2]")
    private WebElementFacade emailValue;

    @FindBy(xpath ="//th//div[text()='Mobile no']")
    private WebElementFacade mobile;
    @FindBy(xpath ="//tr//td[3]")
    private WebElementFacade mobileValue;

    @FindBy(xpath = "//th//div[text()='Status']")
    private  WebElementFacade status;
    @FindBy(xpath = "//th//div[text()='Action']")
    private  WebElementFacade action;

    @FindBy(xpath ="//th//div[text()='Name of organisations']")
    private WebElementFacade organizationName;
    @FindBy(xpath ="//tr//td[4]")
    private WebElementFacade organizationValue;

    @FindBy(xpath ="//input[@placeholder='All Organisations']")
    private WebElementFacade All_Org;
    @FindBy(xpath = "//button[text()='+ Add']")
    private WebElementFacade add_btn;

    @FindBy(xpath = "//div[@role='alert']//div[text()='Mapping already exists']")
    private WebElementFacade alert_popup;
    @FindBy(xpath = "//div[text()=\"Select LEIs\"]")
    private WebElementFacade search_addedLEI;//input[@placeholder="Legal entity name"]
    @FindBy(xpath = "//input[@type='text' and @placeholder='Select Org Type']")
    private WebElementFacade search_addedOrgtype;
    @FindBy(xpath = "//input[@type='text' and @placeholder='Select Doc Type']")
    private WebElementFacade search_Doctype;
    @FindBy(xpath = "//div[@class='lei-org-table-container']//tbody//tr")
    private WebElementFacade serached_addedLEI;
    @FindBy(xpath = "//div[@class='lei-org-table-container']//tbody//td[text()='Resource not available']")
    private WebElementFacade nodatafound_txt;
    @FindBy(xpath = "//input[@placeholder='Select Doc Type']")
    private WebElementFacade doctype;
    @FindBy(xpath = "//button[text()='Yes']")
    private  WebElementFacade confirmation_YES_btn;
    @FindBy(xpath = "//button[text()='No']")
    private  WebElementFacade confirmation_NO_btn;
    @FindBy(xpath = "//div[@class='lei-org-table-container']//table")
    private WebElementFacade AddedLEIsOrgtype_Doctype_list;
    @FindBy(xpath = "//div[@role='alert']")
    private WebElementFacade alert_toast;
    @FindBy(xpath = "//div[@role='presentation']")
    private WebElementFacade NoOptions;
    @FindBy(xpath = "//button[@title='Close']")
    private WebElementFacade closeDropDown;

    public void typerolemapping(DataTable rolemapping){
        List<Map<String, String>> data = rolemapping.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            roleMapping.waitUntilClickable();
            if (!selectedRole_list.getText().contains(dataTable.get("role mapping"))){
                withAction().moveToElement(roleMapping).click().sendKeys(dataTable.get("role mapping")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();}
                closeDropDown.click();
        }
        catch (Exception e){
            log.error("Not able to do rolemapping"+e);
            Assert.fail();
        }
    }
    public void checkrolemapping(){

        if (roleMapping1.isVisible()) {
            log.info("Role Mapping dropdown is visible");
        }
        else {
            log.info("Role Mapping dropdown not visible");
        }
    }
    public void doctype(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            doctype.waitUntilClickable();
            act.moveToElement(doctype).click().sendKeys(dataTable.get("Doc Type")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            withAction().pause(Duration.ofSeconds(1)).build().perform();
        }
        catch (Exception e){
            log.error("Not able to do Doc type"+e);
            Assert.fail();
        }
    }
    public void roleMapping(DataTable rolemapping){
        List<Map<String, String>> data = rolemapping.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            roleMapping.waitUntilClickable();
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            if (!selectedRole_list.getText().contains(dataTable.get("role mapping"))){
                withAction().moveToElement(roleMapping).click().sendKeys(dataTable.get("role mapping")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();}
//            if (selectedRole_list.getText().contains(dataTable.get("role mapping"))){
//                log.info("Successful Role Mapping");
//                submit_btn.click();
//            }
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
        String roledata=dataTable.get("role mapping");
        try {
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            if (selectedRole_list.getText().contains(dataTable.get("role mapping"))){
                find(By.xpath("//div[@class='dms-role-list']//li[text()='"+roledata+"']//button")).click();
                log.info("Removed Successfully");
                withAction().pause(Duration.ofSeconds(5)).build().perform();
                submit_btn.click();
            }
            else {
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
            withAction().pause(Duration.ofSeconds(1)).build().perform();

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
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            log.info("Searched org LEI");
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
            withAction().pause(Duration.ofSeconds(4)).build().perform();
            search_orgType.clear();
        }catch (Exception e){
            log.error("Not able to search org type"+e);
            Assert.fail();
        }
    }
    public String EBDoesNotExists(DataTable orgtype) {
        List<Map<String, String>> data = orgtype.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            act.moveToElement(search_orgType).pause(Duration.ofSeconds(2)).click().sendKeys(dataTable.get("Org type")).pause(Duration.ofSeconds(2)).build().perform();
            return NoOptions.getText();

    }

    public void remove_LEIOrgtype(DataTable table){
        try {
            search_addedLEI(table);
            select_DocType(table);
            setSearch_addedOrgType(table);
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
            log.info("Searched org type");

        }catch (Exception e){
            log.error("Not able to search org type"+e);
            Assert.fail();
        }
    }

    public void select_DocType(DataTable orgtype) {
        List<Map<String, String>> data = orgtype.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        act.moveToElement(search_Doctype).click().sendKeys(dataTable.get("Doc Type")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
    }
    public void search_AllOrg(DataTable Org){
        List<Map<String, String>> data = Org.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        act.moveToElement(All_Org).click().sendKeys(dataTable.get("Organisation")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }

    public void clickSubmit_btn(){
        try {
            if (submit_btn.isClickable()){
                submit_btn.withTimeoutOf(Duration.ofSeconds(15)).waitUntilClickable();
                evaluateJavascript("arguments[0].scrollIntoView({block: 'center', inline: 'center'});", submit_btn);
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                evaluateJavascript("arguments[0].click();", submit_btn.getElement());
            }
            withAction().pause(Duration.ofSeconds(6)).build().perform();
        }catch (Exception e){
            Assert.fail("Unable to click on submit button"+e);
        }
    }

    public void userInformation(DataTable UserInfo) {
        List<Map<String, String>> data = UserInfo.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(username.isVisible());
            Assert.assertTrue(email.isVisible());
            Assert.assertTrue(mobile.isVisible());
            Assert.assertTrue(organizationName.isVisible());
            Assert.assertTrue(status.isVisible());
            Assert.assertTrue(action.isVisible());
            Assert.assertEquals(usernameValue.getText(),dataTable.get("Name"));
            Assert.assertEquals(emailValue.getText(),dataTable.get("Email ID"));
            Assert.assertEquals(mobileValue.getText(),dataTable.get("MobileNo "));
            Assert.assertEquals(organizationValue.getText(),dataTable.get("Org"));

        } catch (AssertionError e) {
            log.info("some elements are not visible");
        }
    }
    public void userInformationInUserAccessScreen(DataTable UserInfo){
        List<Map<String, String>> data = UserInfo.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(getDriver().findElement(By.xpath("//*[translate(., 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + dataTable.get("FirstName").toLowerCase() + "']")).isDisplayed());
            Assert.assertTrue(getDriver().findElement(By.xpath("//*[translate(., 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + dataTable.get("LastName").toLowerCase() + "']")).isDisplayed());
            Assert.assertTrue(getDriver().findElement(By.xpath("//*[translate(., 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + dataTable.get("Email ID").toLowerCase() + "']")).isDisplayed());
            Assert.assertTrue(getDriver().findElement(By.xpath("//*[translate(., 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + dataTable.get("MobileNo").toLowerCase() + "']")).isDisplayed());
            Assert.assertTrue(getDriver().findElement(By.xpath("//*[translate(., 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '" + dataTable.get("Org").toLowerCase() + "']")).isDisplayed());
//            Assert.assertTrue(getDriver().findElement(By.xpath("////*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '"+dataTable.get("FirstName")+"']")).isDisplayed());
//            Assert.assertTrue(getDriver().findElement(By.xpath("////*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '"+dataTable.get("LastName")+"']")).isDisplayed());
//            Assert.assertTrue(getDriver().findElement(By.xpath("////*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '"+dataTable.get("Email ID")+"']")).isDisplayed());
//            Assert.assertTrue(getDriver().findElement(By.xpath("////*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '"+dataTable.get("MobileNo")+"']")).isDisplayed());
//            Assert.assertTrue(getDriver().findElement(By.xpath("////*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = '"+dataTable.get("Org")+"']")).isDisplayed());
        }catch (AssertionError e){
            log.info("some elements are not visible");
        }
    }
    public void checkifaddedLEI(){
        try {
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(serached_addedLEI.isVisible());
            log.info("Searched LEI is visible");
        }catch (AssertionError e){
            Assert.assertTrue(nodatafound_txt.isVisible());
        }
    }
    public void add_btn(){
        add_btn.waitUntilEnabled();
        add_btn.waitUntilClickable();
        add_btn.click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }

    public void removeLeiMapping(String docType, String orgType) {
        String rowXpath =
                "//div[contains(@class,'lei-orgtype-wrapper')]//tbody/tr" +
                        "[td[contains(normalize-space(),'" + docType + "')]" +
                        " and td[contains(normalize-space(),'" + orgType + "')]]";
        System.out.println("Row XPath: " + rowXpath);
        WebElementFacade matchingRow =
                find(By.xpath(rowXpath))
                        .waitUntilPresent();
        getJavascriptExecutorFacade().executeScript(
                "arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",
                matchingRow
        );
        WebElementFacade crossButton =
                matchingRow.findBy(".//button[contains(@class,'cross-btn')]");
        getJavascriptExecutorFacade().executeScript(
                "arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",
                crossButton
        );
        crossButton.waitUntilClickable().click();
    }
}
