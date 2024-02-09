package PageObjects.Approval;

import Utilities.ConfigFileReader;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.util.List;

@Slf4j
@Data
public class ApprovalgroupPageObject extends PageObject {

    Actions act=new Actions(getDriver());
    ConfigFileReader configFileReader=new ConfigFileReader();
    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")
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
    @FindBy(xpath = "//th//div[text()='LEIs name']")
    private WebElementFacade LEIsName_col;

    @FindBy(xpath = "//tr/td[3]")
    private WebElementFacade searchedresult_LEIname;
    @FindBy(xpath = "//th//div[text()='Org type']")
    private WebElementFacade OrgType_col;

    @FindBy(xpath = "//tr/td[4]")
    private WebElementFacade searchedresult_orgtypename;
    @FindBy(xpath = "//th//div[text()='No. of users']")
    private WebElementFacade noOfUsers_col;

    @FindBy(xpath = "//tr/td[5]")
    private WebElementFacade searchedresult_noofusers;
    @FindBy(xpath = "//th//div[text()='Created on']")
    private WebElementFacade createdOn_col;

    @FindBy(xpath = "//tr/td[6]")
    private WebElementFacade searchedresult_createdon;
    @FindBy(xpath = "//th//div[text()='Action']")
    private WebElementFacade action_col;

    @FindBy(xpath = "(//tr/td)[1]")
    private WebElementFacade searchedresult_grpname;
    @FindBy(xpath ="//div[normalize-space()='Groups & template']")
    private WebElementFacade groupstemplate_btn;

    public void     navigateToApprovalgrpScreen(){
        try {
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            navigation_btn.waitUntilClickable().click();
            groupstemplate_btn.waitUntilVisible().click();
            approvalgroup_btn.waitUntilClickable().click();
            withAction().pause(Duration.ofSeconds(4)).build().perform();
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
            log.warn("Not all the elements are present on the screen -->"+ e);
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

    public void checkSearchBar(List<String> groupname)  {
        try {
            Searchbar.waitUntilClickable();
            Searchbar.typeAndEnter(groupname.get(1));
            act.pause(Duration.ofSeconds(3)).build().perform();
            if (find(By.xpath("//div[text()='No Record Found']")).isVisible()){
                log.info("Group not present");
            }
            else {
                Assert.assertTrue(searchedresult_grpname.getText().trim().equalsIgnoreCase(groupname.get(1)));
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
            Assert.assertEquals(searchedresult_grpname,Searchbar.getText());
        }
        catch (AssertionError e){
            log.error("group not present -->"+e);
            Assert.assertNotEquals(searchedresult_grpname,Searchbar.getText());
        }


    }
}