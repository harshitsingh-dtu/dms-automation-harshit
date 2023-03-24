package PageObjects.Approval;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.util.List;
@Slf4j
@Data
public class ApprovalMatrixUpdatePageObject extends PageObject {
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//tr[1]//button[text()='Update']")
    private WebElementFacade update_btn;
    @FindBy(xpath = "//label[contains(text(),'Document Action')]")
    private WebElementFacade documentAction_filter_txt;
    @FindBy(xpath = "//div[@class='action-select']//input[@placeholder='Select action']")
    private WebElementFacade documentAction_filter;
    @FindBy(xpath = "//label[contains(text(),'Approval groups')]")
    private WebElementFacade approvalGroups_filter_txt;
    @FindBy(xpath = "//div[@class='group-select']//input[@placeholder='Search and select action']")
    private WebElementFacade approvalGroups_filter;
    @FindBy(xpath = "//button[normalize-space()='+Add']")
    private WebElementFacade add_btn;
    @FindBy(xpath = "//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;

    public void typeDocumentActionandapprovalgroup(List<String> documentAction, List<String> approvalGroups){
        try {
            documentAction_filter_txt.isVisible();
            if (documentAction.size() !=(approvalGroups.size())){
                Assert.fail("Invalid input provided.");
            }
            for (int action=1;action<documentAction.size();action++){
                act.moveToElement(documentAction_filter).click().pause(Duration.ofSeconds(3)).sendKeys(documentAction.get(action)).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
                approvalGroups_filter_txt.isVisible();
                Assert.assertTrue(approvalGroups_filter_txt.isVisible());
                act.moveToElement(approvalGroups_filter).click().pause(Duration.ofSeconds(3)).sendKeys(approvalGroups.get(action)).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
                add_btn();
            }
        }catch (Exception e){
            log.error("Not able to add Approval groups to Approval matrix"+e);
            Assert.fail();
        }

    }
    public void typeDocumentAction(List<String> documentAction){
        Assert.assertTrue(documentAction_filter_txt.isVisible());
        act.moveToElement(documentAction_filter).click().pause(Duration.ofSeconds(3)).sendKeys(documentAction.get(1)).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

    }

    public void typeApprovalgroups(List<String> approvalGroups){
            Assert.assertTrue(approvalGroups_filter_txt.isVisible());
            act.moveToElement(approvalGroups_filter).click().pause(Duration.ofSeconds(3)).sendKeys(approvalGroups.get(1)).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
    }
    public void add_btn(){
        Assert.assertTrue(add_btn.isEnabled());
        act.moveToElement(add_btn).click().build().perform();
    }
    public void clickSubmit(){
        Assert.assertTrue(submit_btn.isEnabled());
        act.moveToElement(submit_btn).click().build().perform();
    }
    public void clickCancel(){
        Assert.assertTrue(cancel_btn.isEnabled());
        act.moveToElement(cancel_btn).click().build().perform();
    }
    public void removeApprovalgroup(){
        try {
            //   //tr//td[1][text()='Edit Enforcement Rules']//following-sibling::td//div//span[text()='test_auto14:27:00.615839700']
        }catch (Exception e){

        }
    }
}
