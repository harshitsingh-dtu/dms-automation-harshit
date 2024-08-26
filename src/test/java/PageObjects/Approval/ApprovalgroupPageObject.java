package PageObjects.Approval;

import Utilities.ConfigFileReader;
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
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

@Slf4j
@Data
public class ApprovalgroupPageObject extends PageObject {

    Actions act=new Actions(getDriver());
    ConfigFileReader configFileReader=new ConfigFileReader();

    @FindBy(xpath="//div[contains(@class,'header-wrapper')]//img[@alt='menu-drag-icon']")
    private WebElementFacade navigation_btn;

    @FindBy(xpath="//div[text()='Approval Group']")
    private WebElementFacade approvalgroup_btn;

    @FindBy(xpath = "//div[@class='title']")
    private WebElementFacade approvalListingPageTxt;

    @FindBy(xpath = "//button[normalize-space()='+ Create Approval Group']")
    private WebElementFacade createapproval_btn;

    @FindBy(xpath = "//button[text()='Update']")
    private WebElementFacade update_btn;

    @FindBy(xpath = "//input[@placeholder='Search by group name']")
    private WebElementFacade Searchbar;

    @FindBy(xpath = "(//tr)[1]")
    private WebElementFacade headersOfApprovalGroup;

    @FindBy(xpath = "//th//div[text()='Group name']")
    private WebElementFacade groupname_col;
    @FindBy(xpath = "//th//div[text()='Organisation name']")
    private WebElementFacade organizationName_col;

    @FindBy(xpath = "//tr/td[2]")
    private WebElementFacade searchedresult_organisationname;

    @FindBy(xpath = "//th//div[text()='Legal entity name']")
    private WebElementFacade LEIsName_col;

    @FindBy(xpath = "//tr/td[3]")
    private WebElementFacade searchedresult_LEIname;
    @FindBy(xpath = "//th//div[text()='Org type']")
    private WebElementFacade OrgType_col;

    @FindBy(xpath = "//tr/td[4]")
    private WebElementFacade searchedresult_orgtypename;

    @FindBy(xpath = "//th//div[text()='No. of Users' or text()='No. of users']")
    private WebElementFacade noOfUsers_col;

    @FindBy(xpath = "//tr/td[5]")
    private WebElementFacade searchedresult_noofusers;
    @FindBy(xpath = "//th//div[text()='Created on']")
    private WebElementFacade createdOn_col;

    @FindBy(xpath = "//tr/td[6]")
    private WebElementFacade searchedresult_createdon;
    @FindBy(xpath = "//th//div[text()='Action']")
    private WebElementFacade action_col;

    @FindBy(xpath = "//table[@class=\"csm_standard_table undefined\"]//child::td")
    private WebElementFacade searchedresult_grpname;

    @FindBy(xpath ="//div[normalize-space()='Groups & template']")
    private WebElementFacade groupstemplate_btn;

    @FindBy(xpath = "//input[@placeholder='Select LEIs']")
    private WebElementFacade LEI_dropdown;
    public void navigateToApprovalgrpScreen(){
        try {
            navigation_btn.waitUntilClickable().click();
            groupstemplate_btn.waitUntilVisible().click();
            approvalgroup_btn.waitUntilClickable().click();
        }catch (Exception e){
            log.error("Service not found in the navigation menu -->"+e);
            Assert.fail();
        }
    }
    public void checkifonListingPage(){
        try {

            Assert.assertTrue(approvalListingPageTxt.containsOnlyText("Approval groups"));}
        catch (AssertionError e){
            log.error("Not able to land on listing screen -->"+e);
            Assert.fail();
        }
    }

    public void checkifcreateapprovalbtn(){
        try {
            Assert.assertTrue( createapproval_btn.isDisplayed());
            Assert.assertEquals(true,createapproval_btn.isEnabled());}
        catch (AssertionError e){
            log.error("Unable to click and move to next screen -->"+e);
            Assert.fail();
        }
    }
    public void checkiflistingpageHeaders(){
        try {
            Assert.assertTrue( headersOfApprovalGroup.isVisible());
            //            Assert.assertTrue((groupname_col.getText()).trim().equalsIgnoreCase("Group name"));
//            Assert.assertTrue((organizationName_col.getText()).trim().equalsIgnoreCase("Organisation name"));
//            Assert.assertTrue((LEIsName_col.getText()).trim().equalsIgnoreCase("LEIs Name"));
//            Assert.assertTrue((OrgType_col.getText()).trim().equalsIgnoreCase("Org type"));
//            Assert.assertTrue((noOfUsers_col.getText()).trim().equalsIgnoreCase("No. of users"));
//            Assert.assertTrue((createdOn_col.getText()).trim().equalsIgnoreCase("Created on"));
//            Assert.assertTrue((action_col.getText()).trim().equalsIgnoreCase("Action"));

        }catch (AssertionError e){
            log.error("Not all the elements are present on the screen -->"+ e);
            Assert.fail();
        }
    }

    public void checkandclickupdatebtn(){
        try {
            update_btn.waitUntilClickable();
            update_btn.click();
        }catch (Exception e){
            log.error("Unable to reach the update screen"+e);
            Assert.fail();
        }

    }

    public void checkSearchBar(DataTable groupname)  {
        try {
            List<Map<String, String>> data = groupname.asMaps(String.class, String.class);
            for (Map<String, String> dataTable_map : data) {
                HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
                Searchbar.waitUntilClickable();
                Searchbar.clear();
                Searchbar.typeAndEnter(dataTable.get("group name")+ LocalDate.now());
                act.pause(Duration.ofSeconds(3)).build().perform();
                if (find(By.xpath("//div[text()='No Record Found']")).isVisible()) {
                    log.info("Group not present");
                } else {
                    Assert.assertTrue(searchedresult_grpname.getText().trim().equalsIgnoreCase(dataTable.get("group name")+LocalDate.now()));
                }
            }
        }catch (AssertionError e){
            log.error("unable to input the group name -->"+e);
            Assert.fail();
        }

    }

    public void checkSearchResults(){
        try {
            withAction().pause(Duration.ofSeconds(4)).build().perform();
            searchedresult_grpname.waitUntilPresent();
            searchedresult_grpname.equals(Searchbar.getText());
            if (!searchedresult_grpname.getText().equalsIgnoreCase(Searchbar.getText())){
                log.info("continue");
            }
            else {
                searchedresult_grpname.getText().equalsIgnoreCase(Searchbar.getText());
            }

        }
        catch (AssertionError e){
            log.error("group not present -->"+e);
            Assert.fail();
        }


    }
    public void random_search_LEI(){
        try {
            Random random = new Random();
            int randNumber = Math.abs(random.nextInt(10));
            withAction().moveToElement(LEI_dropdown).click().build().perform();
            for (int i = 1; i < randNumber; i++) {
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                withAction().sendKeys(Keys.ARROW_DOWN).build().perform();
            }
            withAction().sendKeys(Keys.RETURN).build().perform();
        }catch (Exception e){

        }
    }

    public boolean checkSearchResultsstatus(){
            withAction().pause(Duration.ofSeconds(4)).build().perform();
            if (searchedresult_grpname.getText().equalsIgnoreCase(Searchbar.getAttribute("value"))){
                log.info("approval group already exist");
                return true;
            }
            else {
                return false;
            }

        }


    }
