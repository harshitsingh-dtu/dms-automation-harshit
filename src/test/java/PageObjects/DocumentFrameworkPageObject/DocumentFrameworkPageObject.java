package PageObjects.DocumentFrameworkPageObject;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import net.thucydides.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class DocumentFrameworkPageObject extends PageObject {
    Actions act=new Actions(getDriver());

    @FindBy(xpath = "//a/div[text()='Document Framework']")
    private WebElementFacade Document_Framework_tab;
    @FindBy(xpath = "//div/div[text()='Document Framework']")
    private WebElementFacade Document_Framework_Page;
    @FindBy(xpath = "//*[text()='Allowed Currency']")
    private WebElementFacade AllowedCurrency;
    @FindBy(xpath = "//table[@class='doc-table']//tbody//tr//td[3]//span")
    private WebElementFacade status;
    @FindBy(xpath = "//div[normalize-space()='Document']")
    private WebElementFacade document_tab;
    @FindBy(xpath = "//button[text()='Approval Workflow for Document Framework']")
    private WebElementFacade approvalWorkflowForDF_btn;
    @FindBy(xpath="//div[@class='dragBox']//div[contains(text(),'Prime Broker - 1')]")
    private WebElementFacade PB1_participant;
    @FindBy(xpath = "(//div[text()='Drag and Drop here the participant'])[1]")
    private WebElementFacade approvalSeq1;

    public void filterAndSelectColumnValues_DF(DataTable table)
    {
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        for (Map<String, String> dataTable_map : data) {
            HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
            WebElementFacade filterOnListingScreen = find(By.xpath("//th[text()='" + dataTable.get("Column Name") + "']//input"));
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView(true);", AllowedCurrency);
            getJavascriptExecutorFacade().executeScript("window.scrollBy(20,-100)");
            filterOnListingScreen.click();
            filterOnListingScreen.clear();
            withAction().pause(Duration.ofSeconds(1)).sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
        }
    }
    public void refresh_and_validateStatus(){
        Document_Framework_Page.waitUntilVisible().isDisplayed();
        act.pause(Duration.ofSeconds(2)).build().perform();
        String doc_status = status.getText();
        Assert.assertTrue(doc_status.equalsIgnoreCase("Approved"));
    }
    public void selectApprovalWorkflow() {
        approvalWorkflowForDF_btn.waitUntilPresent();
        act.dragAndDrop(PB1_participant, approvalSeq1);
        act.pause(Duration.ofSeconds(2)).build().perform();
    }
}