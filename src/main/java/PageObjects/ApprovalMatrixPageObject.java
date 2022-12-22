package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class ApprovalMatrixPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String searchmatrix="ORG 10";

    @FindBy(xpath = "//button[text()='+ Create Approval Matrix']")
    private WebElementFacade create_btn;
    @FindBy(xpath = "//tr[1]//button[text()='Update']")
    private WebElementFacade update_btn;
    @FindBy(xpath = "//input[contains(@placeholder,'Search by organisation name')]")
    private WebElementFacade searchBar;
    @FindBy(xpath = "//div[@class='title']")
    private WebElementFacade approvalMatrix_txt;
    @FindBy(xpath = "//th[1]")
    private WebElementFacade organizationName_col;
    @FindBy(xpath = "//th[2]")
    private WebElementFacade LEIsName_col;
    @FindBy(xpath = "//th[3]")
    private WebElementFacade orgType_col;
    @FindBy(xpath = "//th[4]")
    private WebElementFacade docType_col;
    @FindBy(xpath = "//th[5]")
    private WebElementFacade createdOn_col;
    @FindBy(xpath = "//th[6]")
    private WebElementFacade action_col;
    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;
    @FindBy(xpath="//div[normalize-space()='Approval Matrix']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade approvalMatrix_btn;
    @FindBy(xpath = "//tr[1]//td[1]")
    private WebElementFacade searchedMatrix;

    public WebElementFacade getnavigation_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return navigation_btn;
    }
    public WebElementFacade getCreate_btn(){return create_btn;}
    public WebElementFacade getUpdate_btn(){return update_btn;}
    public WebElementFacade getSearchBar(){return searchBar;}
    public WebElementFacade getApprovalMatrix_txt(){return approvalMatrix_txt;}
    public WebElementFacade getOrganizationName_col(){return organizationName_col;}
    public WebElementFacade getLEIsName_col(){return LEIsName_col;}
    public WebElementFacade getOrgType_col(){return orgType_col;}
    public WebElementFacade getDocType_col(){return docType_col;}
    public WebElementFacade getCreatedOn_col(){return createdOn_col;}
    public WebElementFacade getAction_col(){return action_col;}
    public WebElementFacade getApprovalMatrix_btn(){return approvalMatrix_btn;}
    public WebElementFacade getSearchedMatrix(){return searchedMatrix;}

    public void navigateToApprovalMatrixListingScreen(){
        act.pause(Duration.ofSeconds(6)).build().perform();
        navigation_btn.waitUntilClickable();
        navigation_btn.click();
        approvalMatrix_btn.waitUntilClickable();
        approvalMatrix_btn.click();
        approvalMatrix_txt.isVisible();
        act.pause(Duration.ofSeconds(3)).build().perform();
    }
    public void checkifcreateApprovalMatrixbtn(){
        create_btn.isVisible();
    }
    public void checkifupdatebtn(){
        update_btn.isVisible();
    }
    public void checkifAllcolumns(){
        organizationName_col.isVisible();
        orgType_col.isVisible();
        LEIsName_col.isVisible();
        createdOn_col.isVisible();
        action_col.isVisible();
        docType_col.isVisible();
    }
    public void checkifsearchbar(){
        searchBar.isVisible();
    }
    public void searchapprovalMatrix(){
        searchBar.waitUntilVisible();
        searchBar.typeAndEnter(searchmatrix);
        act.pause(Duration.ofSeconds(10)).build().perform();
        searchedMatrix.shouldContainOnlyText(searchmatrix);
    }
    public void clickupdatebtn(){
        update_btn.waitUntilClickable();
        update_btn.click();
        act.pause(Duration.ofSeconds(3)).build().perform();
    }
    public void clickcreatebtn(){
        create_btn.waitUntilClickable();
        create_btn.click();
        act.pause(Duration.ofSeconds(3)).build().perform();
    }


}
