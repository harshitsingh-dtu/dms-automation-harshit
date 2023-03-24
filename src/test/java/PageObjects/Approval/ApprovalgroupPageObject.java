package PageObjects.Approval;

import Utilities.ConfigFileReader;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.List;
import java.util.NoSuchElementException;
@Slf4j
@Data
public class ApprovalgroupPageObject extends PageObject {

    Actions act=new Actions(getDriver());
    ConfigFileReader configFileReader=new ConfigFileReader();
    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath="//div[text()='Approval Group']")
    private WebElementFacade approvalgroup_btn;

    @FindBy(xpath = "//div[@class=\"title\"]")
    private WebElementFacade approvalListingPageTxt;

    @FindBy(xpath = "//button[normalize-space()='+ Create Approval Group']")
    private WebElementFacade createapproval_btn;

    @FindBy(xpath = "//button[text()='Update']")
    private WebElementFacade update_btn;

    @FindBy(xpath = "//input[@placeholder='Search by group name']")
    private WebElementFacade Searchbar;

    @FindBy(xpath = "//th[1]//div[1]")
    private WebElementFacade groupname_col;
    @FindBy(xpath = "//th[2]//div[1]")
    private WebElementFacade organizationName_col;
    @FindBy(xpath = "//th[3]//div[1]")
    private WebElementFacade LEIsName_col;
    @FindBy(xpath = "//th[4]//div[1]")
    private WebElementFacade OrgType_col;
    @FindBy(xpath = "//th[5]//div[1]")
    private WebElementFacade noOfUsers_col;
    @FindBy(xpath = "//th[6]//div[1]")
    private WebElementFacade createdOn_col;
    @FindBy(xpath = "//th[7]//div[1]")
    private WebElementFacade action_col;

    @FindBy(xpath = "//tr/td[1]")
    private WebElementFacade searchedresult_grpname;
    @FindBy(xpath ="//div[normalize-space()='Groups & template']")
    private WebElementFacade groupstemplate_btn;

    public void navigateToApprovalgrpScreen(){
        try {
            navigation_btn.waitUntilClickable();
            navigation_btn.click();
            groupstemplate_btn.waitUntilVisible();
            groupstemplate_btn.click();
            approvalgroup_btn.waitUntilClickable();
            approvalgroup_btn.click();
        }catch (Exception e){
            log.error("Service not found in the navigation menu -->"+e);
            Assert.fail();
        }


    }
    public void checkifonListingPage(){
        try {
            Assert.assertTrue(approvalListingPageTxt.containsOnlyText("Approval Groups"));}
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
    public void checkiflistingpagecolumns(){
        try {
            Assert.assertEquals("Group name",(groupname_col.getText()).trim());
            Assert.assertEquals("Organisation name",(organizationName_col.getText()).trim());
            Assert.assertEquals("LEIs name",(LEIsName_col.getText()).trim());
            Assert.assertEquals("Org type",(OrgType_col.getText()).trim());
            Assert.assertEquals("no. of users",(noOfUsers_col.getText()).trim());
            Assert.assertEquals("created on",(createdOn_col.getText()).trim());
            Assert.assertEquals("action",(action_col.getText()).trim());

        }catch (AssertionError e){
            log.warn("Not all the elements are present on the screen -->"+ e);
            Assert.fail();
        }
    }

    public void checkandclickupdatebtn(){
        try {
            update_btn.waitUntilClickable();
            update_btn.click();
        }catch (Exception e){
            log.error("Unable to reach the update screen");
            Assert.fail();
        }

    }

    public void checkSearchBar(List<String> groupname)  {
        try {
            Searchbar.waitUntilClickable();
            Searchbar.typeAndEnter(groupname.get(1));
            act.pause(Duration.ofSeconds(3)).build().perform();
            Assert.assertTrue(searchedresult_grpname.getText().trim().equalsIgnoreCase(groupname.get(1)));
        }catch (AssertionError e){
            log.error("unable to input the group name -->"+e);
            Assert.fail();
        }

    }
    public void checkSearchResults(){
        try {
        searchedresult_grpname.waitUntilPresent();
        Assert.assertEquals(searchedresult_grpname,Searchbar.getText());
    }catch (AssertionError e){
            log.error("group not present -->"+e);
            Assert.assertNotEquals(searchedresult_grpname,Searchbar.getText());

        }


    }
}
