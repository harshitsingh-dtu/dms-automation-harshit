package PageObjects.UserManagement;

import Utilities.ConfigFileReader;
import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.exceptions.NoSuchElementException;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class UserManagementPageObject extends PageObject {
    PageObject pgobj;
    Actions act=new Actions(getDriver());
    ConfigFileReader configfileReader=new ConfigFileReader();

    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath="(//div[normalize-space()='Users management'])[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade usermanagement_btn;

    @FindBy(xpath = "//th[1]")
    private WebElementFacade usernameColumn;
    @FindBy(xpath = "//th[2]")
    private WebElementFacade emailidColumn;
    @FindBy(xpath = "//th[3]")
    private WebElementFacade mobilenoColumn;
    @FindBy(xpath = "//th[4]")
    private WebElementFacade organizationidColumn;
    @FindBy(xpath = "//th[5]")
    private WebElementFacade statusColumn;
    @FindBy(xpath = "//th[6]")
    private WebElementFacade actionColumn;

    @FindBy(xpath="//input[@placeholder='Search by Name & Email id']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade search_added_Users;

    @FindBy(xpath="//tr[1]//td[1]")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade searched_added_Users;

    @FindBy(xpath = "//input[@placeholder='Search by Email id']")
    private WebElementFacade search_newUsers;

    @FindBy(xpath="//input[@placeholder='All Organisations']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade filter_organization;

    @FindBy(xpath="//input[@placeholder='All Roles']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade filter_roles;

    @FindBy(xpath="//input[@placeholder='All Status']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade filter_status;

    @FindBy(xpath="//tr[1]//button[text()='Edit']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade editDetails_btn;

    @FindBy(xpath="//tr[1]//label[@class='MuiFormControlLabel-root MuiFormControlLabel-labelPlacementEnd toggle-switch css-1jaw3da']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade status_btn;

    @FindBy(xpath = "//div[text()='No Record Found']")
    private WebElementFacade norecordfound_txt;



    public void navigateToUserManagement() {
        try {
            navigation_btn.waitUntilVisible();
            navigation_btn.click();
            act.moveToElement(usermanagement_btn).click().pause(Duration.ofSeconds(3)).build().perform();
        }catch (Exception e){
            log.error("Not able to type username -->"+e);
            Assert.fail();
        }
    }
    public void checkiffilters(){
        try {
            Assert.assertTrue(filter_organization.isVisible());
            Assert.assertTrue(filter_roles.isVisible());
            Assert.assertTrue(filter_status.isVisible());
        }catch (AssertionError e){
            log.error("All the filters are not visible on the screen"+e);}
    }
    public void checkifallcolumns(){
        try {
            Assert.assertEquals("User's name",usernameColumn.getText().trim());
            Assert.assertEquals("Email id",emailidColumn.getText().trim());
            Assert.assertEquals("Mobile no ",mobilenoColumn.getText().trim());
            Assert.assertEquals("Organisation Id",organizationidColumn.getText().trim());
            Assert.assertEquals("Status",statusColumn.getText().trim());
            Assert.assertEquals("Action",actionColumn.getText().trim());
        }catch (AssertionError e){
            log.error("Not all the columns are visible on the screen"+e);
        }
    }
    public void organizationFilter(DataTable organization) {
        List<Map<String, String>> data = organization.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            Assert.assertTrue(filter_organization.isVisible());
            act.moveToElement(filter_organization).click().sendKeys(dataTable.get("organization")).pause(Duration.ofSeconds(3)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){log.error("Not able to set the organization filter"+e);
        Assert.fail();}
    }
    public void statusFilter(DataTable status){
        List<Map<String, String>> data = status.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            Assert.assertTrue(filter_status.isVisible());
            act.moveToElement(filter_status).click().sendKeys(dataTable.get("status")).pause(Duration.ofSeconds(2)).sendKeys(Keys.RETURN).build().perform();}
        catch (Exception e){log.error("Not able to set the status filter"+e);
        Assert.fail();}
    }

    public void rolesFilter(DataTable roles){
        List<Map<String, String>> data = roles.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            Assert.assertTrue(filter_roles.isVisible());
            act.moveToElement(filter_roles).click().sendKeys(dataTable.get("roles")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();}
        catch (Exception e){log.error("Not able to set the roles filter"+e);
        Assert.fail();}

    }
    public void checkifstatus_btn(){
        try {
            Assert.assertTrue(status_btn.isVisible());
        }catch (AssertionError e){
            log.error("Status button not visible"+ e);
        }
    }
    public void checkifEditbtn(){
        try {
            Assert.assertTrue(editDetails_btn.isVisible());

        }catch (AssertionError e){
            log.error("Edit button not visible"+e);
        }
    }
    public void clickEditDeatils_btn() {
        try {
            editDetails_btn.waitUntilClickable();
            editDetails_btn.click();}
        catch (Exception e){log.error("Not able to reach Edit screen -->"+e);
        Assert.fail();}
    }
    public void checkSearch_forExisting(){
        try {
            Assert.assertTrue(search_added_Users.isVisible());
        }catch (AssertionError e){
            log.error("search bar for added users not visible"+e);
        }
    }
    public void checkSearch_fornew(){
        try {
            Assert.assertTrue(search_newUsers.isVisible());
        }catch (AssertionError e){
            log.error("search bar for new users not visible"+e);
        }
    }
    public void searchUser(List<String> users){
            for (int user=1;user<users.size();user++){
                search_added_Users.waitUntilVisible();
                search_added_Users.clear();
                typeInto(search_added_Users,users.get(user));
                searched_added_Users.waitUntilVisible();
                if (users.get(user).equalsIgnoreCase(searched_added_Users.getText().trim())){
                    log.info("User found");
                }
                else {
                    Assert.assertNotEquals(users.get(user),searched_added_Users.getText().trim());
                    log.error("Not able to search for the users");
                    Assert.fail();
                }
            }
    }



}
