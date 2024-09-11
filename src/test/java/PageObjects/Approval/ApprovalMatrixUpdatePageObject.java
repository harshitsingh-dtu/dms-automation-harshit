package PageObjects.Approval;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static PageObjects.Approval.ApprovalgroupCreatePageObject.randomStr;


@Slf4j
@Data
public class ApprovalMatrixUpdatePageObject extends PageObject {
    ApprovalMatrixCreatePageObject approvalMatrixCreatePageObject;
    ApprovalMatrixPageObject approvalMatrixPageObject;
    Actions act=new Actions(getDriver());

    @FindBy(xpath = "//div[text()='Organisation name']")
    private WebElementFacade organisation_name;
    @FindBy(xpath = "//div[text()='Organisation name']/following-sibling::div")
    private WebElementFacade orgNameValue;

    @FindBy(xpath = "//div[text()='Legal entity name']")
    private WebElementFacade LEI_name;
    @FindBy(xpath = "//div[text()='Legal entity name']/following-sibling::div")
    private WebElementFacade LEI_Value;

    @FindBy(xpath = "//div[text()='Org type']")
    private WebElementFacade orgtype_name;
    @FindBy(xpath = "//div[text()='Org type']/following-sibling::div")
    private WebElementFacade orgtype_value;

    @FindBy(xpath = "//div[text()='Doc type']")
    private WebElementFacade doctype_name;
    @FindBy(xpath = "//div[text()='Doc type']/following-sibling::div")
    private WebElementFacade doctype_value;

    @FindBy(xpath = "//div[@class='info-label']")
    private List<WebElementFacade> approvalmatrixDetails;

    @FindBy(xpath = "//tr[1]//button[text()='Update']")
    private WebElementFacade update_btn;
    @FindBy(xpath = "//div[text()='Update approval matrix']")
    private WebElementFacade Update_approval_matrix_header_text;
    @FindBy(xpath = "//label[contains(text(),'Document action')]")
    private WebElementFacade documentAction_filter_txt;
    @FindBy(xpath = "//input[@placeholder='Select action']")
    private WebElementFacade documentAction_filter;
    @FindBy(xpath = "//label[contains(text(),'Approval groups')]")
    private WebElementFacade approvalGroups_filter_txt;
    @FindBy(xpath = "//input[@placeholder='Search and select action']")
    private WebElementFacade approvalGroups_filter;
    @FindBy(xpath = "//div[@class='selected-values-container']//following-sibling::input")
    private WebElementFacade approvalGroups_tap;
    @FindBy(xpath = "//button[normalize-space()='+Add']")
    private WebElementFacade add_btn;
    @FindBy(xpath = "//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;

    public void typeDocumentActionandapprovalgroup(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            documentAction_filter_txt.isVisible();
            act.moveToElement(documentAction_filter).click().pause(Duration.ofSeconds(3)).sendKeys(dataTable.get("Document Action")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            approvalGroups_filter_txt.isVisible();
            Assert.assertTrue(approvalGroups_filter_txt.isVisible());
            act.moveToElement(approvalGroups_filter).click().pause(Duration.ofSeconds(3)).sendKeys(dataTable.get("approval groups")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            approvalGroups_tap.click();
            add_btn();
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
        if (add_btn.isEnabled()){
            act.moveToElement(add_btn).click().build().perform();
        }
        else {
            log.info("Unable to verify add approval group");
        }

    }
    public void clickSubmit(){
        if(submit_btn.isEnabled()){
            act.moveToElement(submit_btn).click().build().perform();
            withAction().pause(Duration.ofSeconds(5)).build().perform();
        }
        else {
            log.error("There were no changes made");
        }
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
    public boolean validateApprovalMatrixInfo(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);

        if(orgNameValue.getText().equalsIgnoreCase(dataTable.get("Organisation name")))
        {
            doctype_value.getText().equalsIgnoreCase(dataTable.get("Doc type"));
            LEI_Value.getText().equalsIgnoreCase(dataTable.get("Legal entity name"));
            orgtype_value.getText().equalsIgnoreCase(dataTable.get("Org type"));
            return true;
        }
        else{
            return false;
        }


    }
}