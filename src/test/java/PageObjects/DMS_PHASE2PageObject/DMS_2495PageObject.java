package PageObjects.DMS_PHASE2PageObject;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.bytebuddy.utility.RandomString;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

@Slf4j
@Data

public class DMS_2495PageObject extends PageObject {

    @FindBy(xpath="//div[@class='alert-msg']")
    private WebElementFacade popup_body;
    @FindBy(xpath="//button[text()='No']")
    private WebElementFacade popup_No_btn;
    @FindBy(xpath="//button[text()='Yes']")
    private WebElementFacade popup_Yes_btn;
    @FindBy(xpath="//div[text()='Lite users alert']//following::button[text()='Submit']")
    private WebElementFacade submit_btn_on_lite_user_alert_screen;
    @FindBy(xpath="//div[@class='bulk-req-list ch-scr-container']")
    private WebElementFacade bulk_request_screen;//strong[text()='Bulk request']
    @FindBy(xpath="//strong[text()='Bulk request']")
    private WebElementFacade bulk_request_screenverify;
    @FindBy(xpath="//input[@placeholder='Select Document Initiator by Lei']")
    private WebElementFacade initiator_search;
    @FindBy(xpath="//button[text()='View Details']")
    private WebElementFacade viewDetails_BR;
    @FindBy(xpath="//h3[text()='Batch details']")
    private WebElementFacade batch_details_screen;
    @FindBy(xpath="(//td[text()='Submitted'])[1]")
    private WebElementFacade batchStatus_Submitted;
    @FindBy(xpath="(//td[text()='Processed'])[1]")
    private WebElementFacade batchStatus_Processed;
    @FindBy(xpath="(//td[text()='Completed'])[1]")
    private WebElementFacade batchStatus_Completed;
    @FindBy(xpath="//button[text()='Update']")
    private WebElementFacade USP_template_update_btn;
    @FindBy(xpath="//input[@placeholder='Enter contact']")
    private WebElementFacade contact_input_box;
    @FindBy(xpath="//button[text()='Submit']")
    private WebElementFacade USP_template_Submit_btn;
    @FindBy(xpath="//div[@class='impacted-subheading']//following::tr/th/input")
    private WebElementFacade impacted_document_select_checkbox;
    @FindBy(xpath="//div[@class='impacted-subheading']//following::button[text()='Apply']")
    private WebElementFacade impacted_document_screen_apply_btn;
    @FindBy(xpath = "//div[text()='Lite users alert']")
    private WebElementFacade lite_user_alert_screen;
    @FindBy(xpath = "//h2[text()='Submitting bulk request']")
    private WebElementFacade submitting_Bulk_request_Screen;
    @FindBy(xpath = "//strong[text()='Bulk request']")
    private WebElementFacade bulk_request_screen_heading;
    @FindBy(xpath = "//div[text()='Bulk request']")
    private WebElementFacade bulk_request_tab;
    @FindBy(xpath = "//input[@placeholder='Select Document Action']")
    private WebElementFacade document_action_dropdown;
    @FindBy(xpath = "//div[@class='bulk-req-list ch-scr-container']//following::tr/td[3]")
    private List<WebElementFacade> action_type_list;
    public void change_contact_in_usp_template()
    {
        String random_value= RandomString.make(7);
        contact_input_box.clear();
        contact_input_box.sendKeys(random_value);

    }
    public void select_doc_action_Apply_USP_Rider()
    {
        withAction().moveToElement(document_action_dropdown).click().sendKeys("Apply USP Rider").sendKeys(Keys.ARROW_DOWN,Keys.ENTER).build().perform();
    }
    public void check_only_Apply_USP_Rider_present_under_Action_type_column()
    {

        withAction().pause(Duration.ofSeconds(3)).build().perform();
        for (int i=0;i<=action_type_list.size()-1;i++)
        {
            if (!action_type_list.get(i).getText().toLowerCase().contains("apply usp rider"))
            {
               log.error("Apply USP Rider is not present under action type TC fail");
               Assert.fail();
            }
        }
    }

    public void selectInitiatorBYLEI(List<String> approvalGroup){
        try {
            initiator_search.waitUntilClickable();
            initiator_search.click();
            initiator_search.type(approvalGroup.get(1));
            withAction().pause(Duration.ofSeconds(2)).build().perform();
//            act.pause(Duration.ofSeconds(2)).build().perform();
            viewDetails_BR.waitUntilClickable().click();
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            Assert.assertTrue(batch_details_screen.isVisible());
        }catch (Exception e){
            log.error("Not able to interact with search bar"+e);
            Assert.fail();
        }
    }

    public void validateBatchStatus(){
        try {
//            initiator_search.waitUntilClickable();
//            initiator_search.click();
//            Assert.assertTrue(getBulk_request_screenverify().isVisible());
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(batchStatus_Submitted.getText().trim().equalsIgnoreCase("Submitted"));
//            Assert.assertTrue(batchStatus_Completed.getText().trim().equalsIgnoreCase("Completed"));
//            act.pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Not able to interact with search bar"+e);
            Assert.fail();
        }
    }

    public void validateProcessedBatchStatus(){
        try {
//            initiator_search.waitUntilClickable();
//            initiator_search.click();
//            Assert.assertTrue(getBulk_request_screenverify().isVisible());
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(batchStatus_Processed.getText().trim().equalsIgnoreCase("Processed"));
//            Assert.assertTrue(batchStatus_Completed.getText().trim().equalsIgnoreCase("Completed"));
//            act.pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Not able to interact with search bar"+e);
            Assert.fail();
        }
    }
}