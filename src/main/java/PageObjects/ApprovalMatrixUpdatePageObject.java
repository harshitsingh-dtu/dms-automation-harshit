package PageObjects;

import base.BasePage;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class ApprovalMatrixUpdatePageObject extends PageObject {


    BasePage basePage;
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;
    Actions act=new Actions(getDriver());

    String[] documentActionarr={"New Document"};
    String documentAction="New Document";
    String[] approvalgroupsarr={};
    String approvalgroups="test 2";
    @FindBy(xpath = "//tr[1]//button[text()='Update']")
    private WebElementFacade update_btn;
    @FindBy(xpath = "//label[contains(text(),'Document Action')]")
    private WebElementFacade documentAction_filter_txt;
    @FindBy(xpath = "//input[@id='mui-2']")
    private WebElementFacade documentAction_filter;
    @FindBy(xpath = "//label[contains(text(),'Approval groups')]")
    private WebElementFacade approvalGroups_filter_txt;
    @FindBy(xpath = "//body[1]/div[1]/div[3]/div[1]/div[2]/div[3]/div[1]/div[2]/div[1]/div[1]/div[1]")
    private WebElementFacade approvalGroups_filter;
    @FindBy(xpath = "//button[normalize-space()='+Add']")
    private WebElementFacade add_btn;
    @FindBy(xpath = "//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;

    public WebElementFacade  getUpdate_btn(){return update_btn;}
    public WebElementFacade getDocumentAction_filter_txt(){return documentAction_filter_txt;}
    public WebElementFacade getDocumentAction_filter(){return documentAction_filter;}
    public WebElementFacade getApprovalGroups_filter_txt(){return approvalGroups_filter_txt;}
    public WebElementFacade getApprovalGroups_filter(){return approvalGroups_filter;}
    public WebElementFacade getCancel_btn(){return cancel_btn;}
    public WebElementFacade getSubmit_btn(){return submit_btn;}
    public WebElementFacade getAdd_btn(){return add_btn;}

    public void typeDocumentActionandapprovalgroup(){
        act.pause(Duration.ofSeconds(3)).build().perform();
        documentAction_filter_txt.isVisible();
        for (int action=0;action<documentActionarr.length;action++){
            act.moveToElement(documentAction_filter).click().pause(Duration.ofSeconds(3)).sendKeys(documentActionarr[action]).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            approvalGroups_filter_txt.isVisible();
            for (int group=0;group<approvalgroupsarr.length;group++){
                act.moveToElement(approvalGroups_filter).click().pause(Duration.ofSeconds(3)).sendKeys(approvalgroupsarr[group]).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
                add_btn.isEnabled();
                add_btn.click();
            }
        }
    }
    public void typeDocumentAction(){
        documentAction_filter_txt.isVisible();
        act.moveToElement(documentAction_filter).click().pause(Duration.ofSeconds(3)).sendKeys(documentActionarr).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
    }

    public void typeApprovalgroups(){
        approvalGroups_filter_txt.isVisible();
        act.moveToElement(approvalGroups_filter).click().pause(Duration.ofSeconds(3)).sendKeys(approvalgroups).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

//        for (int group=0;group<approvalgroups.length;group++){
//            act.moveToElement(approvalGroups_filter).click().pause(Duration.ofSeconds(3)).sendKeys(approvalgroups[group]).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
//            add_btn.isEnabled();
//            add_btn.click();
//        }
    }
    public void add_btn(){
        add_btn.isEnabled();
        add_btn.click();
    }
    public void clickSubmit(){
        submit_btn.isEnabled();
        submit_btn.click();
    }
    public void clickCancel(){
        cancel_btn.isEnabled();
        cancel_btn.click();
    }
}
