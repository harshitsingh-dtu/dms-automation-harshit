package PageObjects.Approval;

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

@Slf4j
@Data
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
    @FindBy(xpath="//div[@class='flex align-center justify-center pointer sidebar-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;
    @FindBy(xpath="//div[text()='Approval Matrix']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade approvalMatrix_btn;
    @FindBy(xpath = "//tr[1]//td[1]")
    private WebElementFacade searchedMatrix;
    @FindBy(xpath = "//div[text()='No Record Found']")
    private WebElementFacade noRecordFound_txt;
    @FindBy(xpath ="//div[normalize-space()='Groups & template']")
    private WebElementFacade groupstemplate_btn;
    @FindBy(xpath = "//tbody//td[3]")
    private List<WebElementFacade> orgType_Val;
    @FindBy(xpath = "//tbody//td[3]//../td//button")
    private WebElementFacade OrgTypeUpdate_btn;
    @FindBy(xpath = "(//tbody//td[3]//../td//button)[2]")
    private WebElementFacade OrgTypeUpdate_btn_Client;
    @FindBy(xpath = "//div[text()='Update approval matrix']")
    private WebElementFacade UpdateApprovalMatrix;
    @FindBy(xpath = "//p[contains(text(),'Showing all approval matrix')]")
    private WebElementFacade ApprovalMatrixScreen;
    @FindBy(xpath = "//div[contains(text(),'User not present for approval')]")
    private WebElementFacade approvalGroupWarningMessage;

    public void navigateToApprovalMatrixListingScreen(){
        try {
            act.pause(Duration.ofSeconds(3)).build().perform();
            navigation_btn.waitUntilClickable();
            navigation_btn.click();
            groupstemplate_btn.waitUntilVisible();
            groupstemplate_btn.click();
            act.pause(Duration.ofSeconds(2)).build().perform();
            approvalMatrix_btn.waitUntilClickable();
            approvalMatrix_btn.click();
            Assert.assertTrue(approvalMatrix_txt.isVisible());
            act.pause(Duration.ofSeconds(3)).build().perform();
        }catch (Exception e){
            log.error("Not able to reach the approval matrix screen -->"+e);
            Assert.fail();
        }

    }

    public void OpenApprovalMatrixScreen(){
        try {
            act.pause(Duration.ofSeconds(1)).build().perform();
            navigation_btn.waitUntilClickable();
            navigation_btn.click();
            approvalMatrix_btn.waitUntilClickable();
            approvalMatrix_btn.click();
            Assert.assertTrue(approvalMatrix_txt.isVisible());
            act.pause(Duration.ofSeconds(3)).build().perform();
        }catch (Exception e){
            log.error("Not able to reach the approval matrix screen -->"+e);
            Assert.fail();
        }

    }
    public void checkifcreateApprovalMatrixbtn(){
        Assert.assertTrue(create_btn.isVisible());
    }
    public void checkifupdatebtn(){
        Assert.assertTrue(update_btn.isVisible());
    }
    public void checkifAllcolumns(){
        Assert.assertTrue(organizationName_col.isVisible());
        Assert.assertEquals("Organisation name",organizationName_col.getText().trim());
        Assert.assertTrue(LEIsName_col.isVisible());
        Assert.assertEquals("Legal Entity Name",LEIsName_col.getText().trim());
        Assert.assertTrue(orgType_col.isVisible());
        Assert.assertEquals("Org type",orgType_col.getText().trim());
        Assert.assertTrue(docType_col.isVisible());
        Assert.assertEquals("Doc type",docType_col.getText().trim());
        Assert.assertTrue(createdOn_col.isVisible());
        Assert.assertEquals("Created on",createdOn_col.getText().trim());
        Assert.assertTrue(action_col.isVisible());
        Assert.assertEquals("Action",action_col.getText().trim());
    }
    public void checkifsearchbar(){
        Assert.assertTrue(searchBar.isVisible());
    }
    public void searchapprovalMatrix(List<String> approvaMatrix){
        searchBar.waitUntilVisible();
        searchBar.typeAndEnter(approvaMatrix.get(1));
        act.pause(Duration.ofSeconds(4)).build().perform();

    }
    public void searchAndValidateOrgType(List<String> approvalMatrix){
        for(WebElementFacade orgtype:orgType_Val)
        {
            if(approvalMatrix.get(1).equalsIgnoreCase(orgtype.getText()))
            {
                if(approvalMatrix.get(1).equalsIgnoreCase("PB")){
                    OrgTypeUpdate_btn.waitUntilVisible().click();
                    break;
                }
                else if(approvalMatrix.get(1).equalsIgnoreCase("Client")) {
                    OrgTypeUpdate_btn_Client.waitUntilVisible().click();
                    break;
                }
            }
        }
        act.pause(Duration.ofSeconds(2)).build().perform();
    }
    public void checkUpdateApprovalMatrixScreen(){
        Assert.assertTrue(UpdateApprovalMatrix.isDisplayed());
    }
    public void checkApprovalMatrixScreen(){
        Assert.assertTrue(ApprovalMatrixScreen.isDisplayed());
    }
    public void checkApprovalGroupWarningMessage(){
//        act.pause(Duration.ofSeconds()).build().perform();
        Assert.assertTrue(approvalGroupWarningMessage.isVisible());
    }
    public void check_searchedapprovalMatrix(){
        try {
            Assert.assertEquals(searchmatrix,searchedMatrix.getText()) ;
        }catch (AssertionError e){
            Assert.assertTrue(noRecordFound_txt.getText().trim().equalsIgnoreCase("no record found"));
        }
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
