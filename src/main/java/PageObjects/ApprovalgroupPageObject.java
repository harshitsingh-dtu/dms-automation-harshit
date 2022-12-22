package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.By;
import org.openqa.selenium.support.ui.ExpectedCondition;
import org.openqa.selenium.support.ui.ExpectedConditions;

public class ApprovalgroupPageObject extends PageObject {
    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath="//*[@id=\"root\"]/div/div[1]/div[2]/div[2]/ul/li[5]/a")
    private WebElementFacade approvalgroup_btn;

    @FindBy(xpath = "//body//div//div//div//div//div//div//div//p")
    private WebElementFacade approvalListingPageTxt;

    @FindBy(xpath = "//button[normalize-space()='+ Create Approval Group']")
    private WebElementFacade createapproval_btn;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[3]/table[1]/tbody[1]/tr[1]/td[7]/button[1]")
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

    @FindBy(xpath = "//*[@id=\"root\"]/div/div[2]/div/div[2]/div/div[3]/table/tbody/tr/td[1]")
    private WebElementFacade searchresult_grpname;
    String grptobesearched="test_auto";



    public WebElementFacade getnavigation_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return navigation_btn;
    }
    public WebElementFacade getapprovalgroup_btn() {
        return approvalgroup_btn;
    }
    public WebElementFacade getApprovalListingPageTxt(){
        return approvalListingPageTxt;
    }
    public WebElementFacade getCreateapproval_btn(){
        return createapproval_btn;
    }
    public WebElementFacade getGroupname_col(){
        return groupname_col;
    }
    public WebElementFacade getOrganizationName_col(){
        return organizationName_col;
    }
    public WebElementFacade getLEIsName_col(){
        return LEIsName_col;
    }
    public WebElementFacade getOrgType_col(){
        return OrgType_col;
    }
    public WebElementFacade getNoOfUsers_col(){
        return noOfUsers_col;
    }
    public WebElementFacade getCreatedOn_col(){
        return createdOn_col;
    }
    public WebElementFacade getAction_col(){
        return action_col;
    }
    public WebElementFacade getUpdate_btn(){
        return update_btn;
    }
    public WebElementFacade getSearchbar(){
        return Searchbar;
    }

    public void navigateToApprovalgrpScreen(){
        navigation_btn.waitUntilClickable();
        navigation_btn.click();
        approvalgroup_btn.waitUntilClickable();
        approvalgroup_btn.click();
    }
    public void checkifonListingPage(){
        approvalListingPageTxt.shouldContainOnlyText("Showing all approval groups");
    }

    public void checkifcreateapprovalbtn(){
        createapproval_btn.shouldBePresent();
        createapproval_btn.shouldBeEnabled();
    }
    public void checkiflistingpagecolumns(){
        groupname_col.waitUntilVisible();
        groupname_col.shouldContainOnlyText("Group name ");
        organizationName_col.shouldContainOnlyText("Organisation name ");
        LEIsName_col.shouldContainOnlyText("LEIs Name ");
        OrgType_col.shouldContainOnlyText("Org type ");
        noOfUsers_col.shouldContainOnlyText("No. of USers ");
        createdOn_col.shouldContainOnlyText("Created on ");
        action_col.shouldContainOnlyText("Action ");
    }

    public void checkandclickupdatebtn(){
        update_btn.waitUntilClickable();
        update_btn.click();
    }

    public void checkSearchBar() throws InterruptedException {
        Searchbar.waitUntilClickable();
        Searchbar.typeAndEnter(grptobesearched);
        //Thread.sleep(2000);
        waitForAnyTextToAppear(searchresult_grpname,grptobesearched);
    }
    public void checkSearchResults(){
        searchresult_grpname.waitUntilPresent();
        searchresult_grpname.shouldContainOnlyText(grptobesearched);

    }
}
