package PageObjects.DMS_PHASE2PageObject;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import net.serenitybdd.core.pages.PageObject;
import org.apache.commons.lang3.RandomStringUtils;
import org.junit.Assert;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.*;

import java.text.SimpleDateFormat;
import java.time.Duration;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class DMS_1528PageObject extends PageObject {


    //Document template screen
    @FindBy(xpath = "//button[text()='+ Create New Template']")
    private WebElementFacade Create_New_Template_Btn;
    @FindBy(xpath = "//div[text()='Document templates']")
    private WebElementFacade Documenttemplate_text;

    //Create new Document template Screen
    @FindBy(xpath = "//div[text()='Create new document template']")
    private WebElementFacade CreateNewDocumentTemplate_Txt;
    @FindBy(xpath = "//input[@placeholder='Enter template name']")
    private WebElementFacade EnterTemplateName;
    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade OrganisationDropdown;
    @FindBy(xpath = "//input[@placeholder='Select Doc Type']")
    private WebElementFacade doctypeDropdown;
    @FindBy(xpath = "//p[@class='MuiTypography-root MuiTypography-body1 css-9l3uo3']")
    private WebElementFacade filtereddoctype;

    @FindBy(xpath = "//p[text()='4 Way']")
    private WebElementFacade fourWaydoctypefromdropdown;
    @FindBy(xpath = "//p[text()='DN']")
    private WebElementFacade DNdoctypefromdropdown;
    @FindBy(xpath = "//div[text()='No options']")
    private WebElementFacade nooptionfordoctype;
    @FindBy(xpath = "//button[text()='Next']")
    private WebElementFacade Next_Button;

    //Update Document template screen
    @FindBy(xpath = "//div[text()='Update document template']")
    private WebElementFacade Update_document_template_text;
    @FindBy(xpath = "//div[text()='Document template information']")
    private WebElementFacade Document_template_information_text;
    @FindBy(xpath = "//div[text()='Template name*']")
    private WebElementFacade templatename_text;
    @FindBy(xpath = "//div[text()='Organisation']")
    private WebElementFacade organization_text;
    @FindBy(xpath = "//div[text()='Doc type']")
    private WebElementFacade doctype_text;
    @FindBy(xpath = "//button[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'approval workflow')]")
    private WebElementFacade approval_workflowTab;
    @FindBy(xpath = "//button[text()='Enforcement rules']")
    private WebElementFacade enforcement_ruleTab;
    @FindBy(xpath = "//button[text()='Document terms']")
    private WebElementFacade legal_termTab;
    @FindBy(xpath = "//button[text()='Discard']")
    private WebElementFacade DiscardButton;
    @FindBy(xpath = "//button[text()='Cancel']")
    private WebElementFacade CancelButton;
    @FindBy(xpath = "//button[text()='Save as Draft']")
    private WebElementFacade save_as_draftButton;

    //Appproval Workflow Tab
    @FindBy(xpath = "//div[text()='Participants']")
    private WebElementFacade Participants_text;
    @FindBy(xpath = "//div[@class='drag-box  '][text()='Initiator']")
    private WebElementFacade Initiator_button;
    @FindBy(xpath = "//div[@class='drag-box  '][text()='Prime Broker - 1']")
    private WebElementFacade PrimeBroker1_button;
    @FindBy(xpath = "//div[@class='drag-box  '][text()='Prime Broker - 2']")
    private WebElementFacade PrimeBroker2_button;
    @FindBy(xpath = "//div[@class='drag-box  '][text()='Executing Broker - 1']")
    private WebElementFacade ExecutingBroker1_button;
    @FindBy(xpath = "//div[@class='drag-box  '][text()='Client - 1']")
    private WebElementFacade Client1_button;
    @FindBy(xpath = "//div[@class='drag-box  '][text()='Client - 2']")
    private WebElementFacade Client2_button;


    @FindBy(xpath = "//table[@class='workflow-table']")
    private WebElementFacade approvalworkflow_table;
    @FindBy(xpath = "//div[@role='alert']//div[2]")
    private WebElementFacade Alert_Message_for_ApprovalMatrix;
    @FindBy(xpath = "(//div[@class='card']//*[name()='svg'])[1]")
    private WebElementFacade Crossbutton_for_RemoveParticipants_From_ApprovalSqquence;

    //Enforcement tab
    @FindBy(xpath = "//div[text()='For new document']")
    private WebElementFacade fornewdocument_text;
    @FindBy(xpath = "//div[text()='For amendment']")
    private WebElementFacade foramendment_text;
    @FindBy(xpath = "//div[text()='For termination']")
    private WebElementFacade fortermination_text;
    @FindBy(xpath = "//label[@for='Immediate1']")
    private WebElementFacade fornewdocument_immediateRadio;
    @FindBy(xpath = "//label[@for='Immediate2']")
    private WebElementFacade foramendment_immediateRadio;
    @FindBy(xpath = "//label[@for='Immediate3']")
    private WebElementFacade fortermination_immediateRadio;
    @FindBy(xpath = "//label[@for='Scheduled1']")
    private WebElementFacade fornewdocument_ScheduleRadio;
    @FindBy(xpath = "//label[@for='Scheduled2']")
    private WebElementFacade foramendment_ScheduleRadio;
    @FindBy(xpath = "//label[@for='Scheduled3']")
    private WebElementFacade fortermination_ScheduleRadio;
    @FindBy(xpath = "//div[contains(@class, 'rule-container')][1]//input[@type='number']")
    private WebElementFacade valuefor_fornewdocument_Schedule;
    @FindBy(xpath = "//div[contains(@class, 'rule-container')][2]//input[@type='number']")
    private WebElementFacade valuefor_foramendment_Schedule;
    @FindBy(xpath = "//div[contains(@class, 'rule-container')][3]//input[@type='number']")
    private WebElementFacade valuefor_fortermination_Schedule;
    @FindBy(xpath = "//div[contains(@class, 'rule-container')][1]//input[@placeholder='Duration']")
    private WebElementFacade Durationfor_fornewdocument_Schedule;
    @FindBy(xpath = "//div[contains(@class, 'rule-container')][2]//input[@placeholder='Duration']")
    private WebElementFacade Durationfor_foramendment_Schedule;
    @FindBy(xpath = "//div[contains(@class, 'rule-container')][3]//input[@placeholder='Duration']")
    private WebElementFacade Durationfor_fortermination_Schedule;

    //legal term screen
    @FindBy(xpath = "//div[@class='ck ck-presence-list__counter']")
    private WebElementFacade connecteduser_text;
    @FindBy(xpath = "//p[@data-placeholder='Type or paste your content here!']")
    private WebElementFacade Ck_editor;
    @FindBy(xpath = "//button[text()='Submit']")
    private WebElementFacade submitbutton;
    @FindBy(xpath = "//*[text()='Document Template History']")
    private WebElementFacade DocumentTemplate_HistoryScreen;
    @FindBy(xpath = "//*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = 'edit']")
    private WebElementFacade EditButton;
    @FindBy(xpath = "//*[translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz') = 'delete']")
    private WebElementFacade DeleteButton;

    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[1]")
    private WebElementFacade Template_AuditID;
    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[2]")
    private WebElementFacade Template_Name_HistoryScreen;
    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[3]")
    private WebElementFacade Template_OrgName_HistoryScreen;
    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[4]")
    private WebElementFacade Template_AuditEvent_HistoryScreen;
    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[5]")
    private WebElementFacade Template_Date_HistoryScreen;
    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[6]")
    private WebElementFacade Template_UpdatedBy_HistoryScreen;
    @FindBy(xpath = "//div[@class='preview-container audit document-template-audit-container']//tbody//tr[1]//td[7]//p")
    private WebElementFacade Template_EventsChanges_HistoryScreen;
    @FindBy(xpath = "(//span[contains(text(), 'View Content')]//parent::div)[1]")
    private WebElementFacade Template_EventsChanges_DropDown;

    public void Entertemplatename(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            EnterTemplateName.waitUntilClickable();
            Assert.assertTrue(EnterTemplateName.isVisible());
            withAction().moveToElement(EnterTemplateName).click().sendKeys(dataTable.get("Template Name") + RandomStringUtils.randomAlphabetic(5)).pause(Duration.ofSeconds(2)).build().perform();
        } catch (Exception e) {
            log.error("Unable to input into Template Name-->" + e);
            Assert.fail();
        }
    }

    public void SelectOrganisationName(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            OrganisationDropdown.waitUntilVisible();
            Assert.assertTrue(OrganisationDropdown.isVisible());
            withAction().moveToElement(OrganisationDropdown).click().sendKeys(dataTable.get("Organisation Name")).pause(Duration.ofSeconds(2)).build().perform();
            withAction().sendKeys(Keys.BACK_SPACE).sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to input Organisation Name-->" + e);
            Assert.fail();
        }
    }

    public void SelectDocType(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            doctypeDropdown.waitUntilVisible();
            Assert.assertTrue(doctypeDropdown.isVisible());
            withAction().moveToElement(doctypeDropdown).click().sendKeys(dataTable.get("Doc Type")).pause(Duration.ofSeconds(2)).build().perform();
            withAction().sendKeys(Keys.ARROW_DOWN, Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to input Doc Type-->" + e);
            Assert.fail();
        }
    }

    public void filtereddoctype(List<String> doctypelist) {

        try {
            for (int begin = 1; begin < doctypelist.size(); begin++) {
                doctypeDropdown.waitUntilClickable().click();
                doctypeDropdown.type(doctypelist.get(begin));
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                Assert.assertEquals(doctypelist.get(begin), filtereddoctype.getText());
                doctypeDropdown.clear();
            }
        } catch (Exception e) {
            log.error("Unable to found entered Doc Type-->" + e);
            Assert.fail();
        }
    }


    public void casesensitivityforDoctype(List<String> Doctype) {
        try {
            for (int begin = 1; begin < Doctype.size(); begin++) {
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                doctypeDropdown.type(Doctype.get(begin));
                if (fourWaydoctypefromdropdown.isVisible()) {
                    Assert.assertTrue(fourWaydoctypefromdropdown.isVisible());
                    log.info("Doctype 4 Way is found for input " + Doctype.get(begin));
                } else if (DNdoctypefromdropdown.isVisible()) {
                    Assert.assertTrue(DNdoctypefromdropdown.isVisible());
                    log.info("Doctype DN is found for input " + Doctype.get(begin));
                } else {
                    Assert.assertTrue(nooptionfordoctype.isVisible());
                    log.info("please enter valid Doctype there is no option for Doctype" + Doctype.get(begin));
                }
                doctypeDropdown.clear();
            }
        } catch (Exception e) {
            log.error("There is something wrong for finding document " + e);
            Assert.fail();
        }
    }


    public void typetextintoCKEditordocumentcontent(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().pause(Duration.ofSeconds(5));
            withAction().moveToElement(Ck_editor).click().sendKeys(dataTable.get("Document content")).pause(Duration.ofSeconds(2)).build().perform();
        } catch (Exception e) {
            log.error("Unable to type content in CK Editor-->" + e);
            Assert.fail();
        }
    }

    public void clickNext_btn_JS() {
        Next_Button.waitUntilVisible();
        // Fixed: ElementClickInterceptedError - Using JS click to bypass interception by 'Need help?' bubble
        getJavascriptExecutorFacade().executeScript("arguments[0].click();", Next_Button);
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }

    public void clickSubmit_btn_JS() {
        submitbutton.waitUntilVisible();
        // Fixed: ElementClickInterceptedError - Using JS click to bypass interception by 'Need help?' bubble
        getJavascriptExecutorFacade().executeScript("arguments[0].click();", submitbutton);
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }

    public boolean validateAuditHistoryData(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable = data.get(0);

        // Initialize all flags to true. They will only be evaluated to false if a provided key doesn't match.
        boolean isAuditID = true;
        boolean isGroupName = true;
        boolean isOrgName = true;
        boolean isAuditEvent = true;
        boolean isActualDate = true;
        boolean isUpdatedByCorrect = true;
        boolean isEventChangesCorrect = true;

        if (dataTable.containsKey("Template Audit ID") && dataTable.get("Template Audit ID") != null) {
            isAuditID = Template_AuditID.getText().trim().contains(dataTable.get("Template Audit ID").trim());
        }

        if (dataTable.containsKey("Template Name") && dataTable.get("Template Name") != null) {
            isGroupName = Template_Name_HistoryScreen.getText().trim().contains(dataTable.get("Template Name").trim());
        }

        if (dataTable.containsKey("Template Org") && dataTable.get("Template Org") != null) {
            isOrgName = Template_OrgName_HistoryScreen.getText().trim().contains(dataTable.get("Template Org").trim());
        }

        if (dataTable.containsKey("Audit Event") && dataTable.get("Audit Event") != null) {
            isAuditEvent = Template_AuditEvent_HistoryScreen.getText().trim().equalsIgnoreCase(dataTable.get("Audit Event").trim());
        }

        if (dataTable.containsKey("Date") && dataTable.get("Date") != null) {
            String expectedDate;
            if (dataTable.get("Date").trim().contains("Current")) {
                Calendar cal = Calendar.getInstance();
                SimpleDateFormat dateFormat = new SimpleDateFormat("MM/dd/yyyy");
                expectedDate = dateFormat.format(cal.getTime());
            } else {
                expectedDate = dataTable.get("Date").trim();
            }
            isActualDate = Template_Date_HistoryScreen.getText().trim().contains(expectedDate);
        }

        if (dataTable.containsKey("Updated By") && dataTable.get("Updated By") != null) {
            isUpdatedByCorrect = Template_UpdatedBy_HistoryScreen.getText().trim().equalsIgnoreCase(dataTable.get("Updated By").trim());
        }

        if (dataTable.containsKey("Event Changes") && dataTable.get("Event Changes") != null) {
            try {
                isEventChangesCorrect = Template_EventsChanges_HistoryScreen.getText().trim().contains(dataTable.get("Event Changes").trim());
            } catch (ElementNotInteractableException e) {
                Template_EventsChanges_DropDown.click();
                withAction().pause(Duration.ofSeconds(1));
                isEventChangesCorrect = Template_EventsChanges_HistoryScreen.getText().trim().contains(dataTable.get("Event Changes").trim());
            }
        }

        // Returns true only if all PROVIDED fields match their respective UI elements
        return isAuditID && isGroupName && isOrgName && isAuditEvent && isActualDate && isUpdatedByCorrect && isEventChangesCorrect;
    }
}