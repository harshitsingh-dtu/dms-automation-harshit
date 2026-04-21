package PageObjects.Approval;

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
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;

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
    @FindBy(xpath = "//*[contains(text(),'Document actions')]")
    private WebElementFacade documentAction_filter_txt;
    @FindBy(xpath = "//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;
    @FindBy(xpath = "(//button[normalize-space()='Submit'])[2]")
    private WebElementFacade Confirmation_submit_btn;
    @FindBy(xpath = "(//tr[1]//input)[1]")
    private WebElementFacade ApprovalGroupName;
    @FindBy(xpath = "//div[@role='presentation']")
    private WebElementFacade dropDownList;

    public void DocumentActionandapprovalgroup(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);

        //navigating to Document Action
        // Handles extra spaces and line breaks
        WebElement DocumentAction = getDriver().findElement(By.xpath("//td[normalize-space()='" + dataTable.get("Document actions") + "']"));
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",DocumentAction);
        DocumentAction.click();
//        withAction().pause(Duration.ofSeconds(2)).click().build().perform();

        //Navigate to drop-down
        WebElement DocumentAction_DropDown = getDriver().findElement(By.xpath("(//*[text()='"+dataTable.get("Document Action")+"']//..//input)["+dataTable.get("Approval Sequence")+"]"));
        DocumentAction_DropDown.isDisplayed();

        act.moveToElement(DocumentAction_DropDown).click().pause(Duration.ofSeconds(3)).sendKeys(dataTable.get("approval groups")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        withAction().pause(Duration.ofSeconds(2)).build().perform();

//        Assert.assertTrue(getDriver().findElement(By.xpath("//*[@value='"+dataTable.get("approval groups")+"']")).isDisplayed());
    }

    public void DocumentActionandapprovalgroupUpdate(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> rowData : data) {
        HashMap<String, String> dataTable = Maps.newHashMap(rowData);
        WebElement DocumentAction = getDriver().findElement(By.xpath("//*[text()='" + dataTable.get("Document Action") + "']"));
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", DocumentAction);
        DocumentAction.click();
        WebElement DocumentAction_DropDown = getDriver().findElement(By.xpath("(//*[text()='" + dataTable.get("Document Action") + "']//..//input)[" + dataTable.get("Approval Sequence") + "]"));
        DocumentAction_DropDown.isDisplayed();
        act.moveToElement(DocumentAction_DropDown).click().pause(Duration.ofSeconds(3)).sendKeys(dataTable.get("approval groups")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        System.out.println("Completed action for: " + dataTable.get("approval groups"));
        }
    }

    public void DocumentActionandapprovalgroupUpdateAgain(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);

        for (Map<String, String> rowData : data) {
            HashMap<String, String> dataTable = Maps.newHashMap(rowData);
            String actionLabel = dataTable.get("Document Action");
            String inputXpath = "//table[@class='matrix-table']/tbody/tr/td[text()='" + actionLabel + "']/..//input";
            WebElement inputField = getDriver().findElement(By.xpath(inputXpath));
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", inputField);
            inputField.click();
            String popperXpath = "//div[@role='presentation' and contains(@class, 'MuiAutocomplete-popper')]";
            waitFor(ExpectedConditions.visibilityOfElementLocated(By.xpath(popperXpath)));
            List<WebElement> options = getDriver().findElements(By.xpath(popperXpath + "//li[@role='option']"));
            if (!options.isEmpty()) {
                WebElement lastOption = options.get(options.size() - 1);
                lastOption.click();
                System.out.println("Selected last option for: " + actionLabel);
            } else {
                System.out.println("No options found in the dropdown!");
            }
        }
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
    public void DocumentActionAndDeletedApprovalgroup(DataTable table) {
        Map<String, String> dataTable = table.asMaps(String.class, String.class).get(0);
        WebElement documentActionElement = getDriver().findElement(
                By.xpath("//*[text()='" + dataTable.get("Document Action") + "']")
        );
        getJavascriptExecutorFacade()
                .executeScript("arguments[0].scrollIntoView({ block: 'center' });", documentActionElement);
        documentActionElement.click();
        WebElement approvalDropdown = getDriver().findElement(
                By.xpath("(//*[text()='" + dataTable.get("Document Action") + "']//..//input)["
                        + dataTable.get("Approval Sequence") + "]")
        );
        approvalDropdown.click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        List<WebElement> approvalGroupElements = getDriver().findElements(
                By.xpath("//li[normalize-space()='" + dataTable.get("approval groups") + "']")
        );
        if (!approvalGroupElements.isEmpty()) {
            throw new AssertionError(
                    "Deleted approval group '" + dataTable.get("approval groups")
                            + "' is STILL present in the approval matrix dropdown"
            );
        }
    }

}