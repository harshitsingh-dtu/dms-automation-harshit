package PageObjects.DMS_Phase2;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.zh_cn.假如;
import jxl.demo.XML;
import net.serenitybdd.core.pages.PageObject;
import org.apache.commons.lang3.RandomStringUtils;
import org.junit.Assert;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindAll;
import org.openqa.selenium.support.FindBys;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class DMS1528DocumentTemplatePageObject extends PageObject{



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
//    @FindBy(xpath = "//ul[@class='MuiAutocomplete-listbox css-ue1yok']/li/p")
//    private WebElementFacade DoctypeDropdownList;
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
    @FindBy(xpath = "//button[text()='Approval workflow']")
    private WebElementFacade approval_workflowTab;
    @FindBy(xpath = "//button[text()='Enforcement rule']")
    private WebElementFacade enforcement_ruleTab;
    @FindBy(xpath = "//button[text()='Legal term']")
    private WebElementFacade legal_termTab;
    @FindBy(xpath = "//button[text()='Discard']")
    private WebElementFacade DiscardButton;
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
    @FindBy(xpath ="//label[@for='Immediate3']")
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
    @FindBy(xpath = "//div[@aria-label='Editor editing area: main']")
    private WebElementFacade Ck_editor;
    @FindBy(xpath = "//button[text()='Submit']")
    private WebElementFacade submitbutton;






    public void Entertemplatename(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            EnterTemplateName.waitUntilClickable();
            Assert.assertTrue(EnterTemplateName.isVisible());
            withAction().moveToElement(EnterTemplateName).click().sendKeys(dataTable.get("Template Name")+RandomStringUtils.randomAlphabetic(5)).pause(Duration.ofSeconds(2)).build().perform();
        } catch (Exception e) {
            log.error("Unable to input into Template Name-->" + e);
            Assert.fail();
        }
    }
    public void SelectOrganisationName(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            OrganisationDropdown.waitUntilVisible();
            Assert.assertTrue(OrganisationDropdown.isVisible());
            withAction().moveToElement(OrganisationDropdown).click().sendKeys(dataTable.get("Organisation Name")).pause(Duration.ofSeconds(2)).build().perform();
            withAction().sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to input Organisation Name-->" + e);
            Assert.fail();
        }
    }
    public void SelectDocType(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            doctypeDropdown.waitUntilVisible();
            Assert.assertTrue(doctypeDropdown.isVisible());
            withAction().moveToElement(doctypeDropdown).click().sendKeys(dataTable.get("Doc Type")).pause(Duration.ofSeconds(2)).build().perform();
            withAction().sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error("Unable to input Doc Type-->" + e);
            Assert.fail();
        }
    }
    public void filtereddoctype(List<String> doctypelist){

        try {
            for (int begin=1;begin<doctypelist.size();begin++)
            {
                doctypeDropdown.waitUntilClickable().click();
                doctypeDropdown.type(doctypelist.get(begin));
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                Assert.assertEquals(doctypelist.get(begin),filtereddoctype.getText());
                doctypeDropdown.clear();
            }
        } catch (Exception e) {
            log.error("Unable to found entered Doc Type-->" + e);
            Assert.fail();
        }
    }


    public void casesensitivityforDoctype(List<String> Doctype){
        try{
        for (int begin=1;begin<Doctype.size();begin++){
            doctypeDropdown.clear();
            doctypeDropdown.type(Doctype.get(begin));
            if (fourWaydoctypefromdropdown.isVisible()){
                Assert.assertTrue(fourWaydoctypefromdropdown.isVisible());
                log.info("Doctype 4 Way is found for input " +Doctype.get(begin));
            } else if(DNdoctypefromdropdown.isVisible()){
                Assert.assertTrue(DNdoctypefromdropdown.isVisible());
                log.info("Doctype DN is found for input " +Doctype.get(begin));
            }else {
                Assert.assertTrue(nooptionfordoctype.isVisible());
                log.info("please enter valid Doctype there is no option for Doctype" +Doctype.get(begin));
            }
        }}catch (Exception e){
            log.error("There is something wrong for finding document " +e);
            Assert.fail();
        }
    }


    public void drapanddropforapprovalworkflow(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        try {
            for (Map<String, String> approvalworkflow : data) {
                String participant = approvalworkflow.get("Participants");
                String documentaction = approvalworkflow.get("Document_Action");
                String Approvalsequence = approvalworkflow.get("Approval_sequence");
                if (participant.equalsIgnoreCase(find(By.xpath("//div[@class='drag-box  '][text()='"+participant+"']")).getText())) {
                        WebElementFacade source = find(By.xpath("//div[@class='drag-box  '][text()='"+participant+"']"));
                        WebElementFacade destination = find(By.xpath("(//td[text()='"+documentaction+"']/following-sibling::td/div[@class='cell-container']/div[@class='drag-over'])["+Approvalsequence+"]"));
                        withAction().pause(Duration.ofSeconds(3)).build().perform();
                        withAction().clickAndHold(source).moveToElement(destination).release().build().perform();
                        withAction().pause(Duration.ofSeconds(3)).build().perform();
                }
            }
        }catch(Exception e){
            log.error("unable to arrange participants with document action for approval workflow");
            Assert.fail();
        }
       }

       public void provdeEnforcementrulefornewdoctype(DataTable table){
           List<Map<String, String>> data = table.asMaps(String.class, String.class);
           Map<String,String> dataTable_map= data.get(0);
           HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
           try {
               if(dataTable.get("For new document").equalsIgnoreCase(fornewdocument_immediateRadio.getText())){
                   withAction().pause(Duration.ofSeconds(3)).build().perform();
                   Assert.assertTrue(fornewdocument_immediateRadio.isVisible());
                    fornewdocument_immediateRadio.waitUntilClickable().click();
               }else if (dataTable.get("For new document").equalsIgnoreCase(fornewdocument_ScheduleRadio.getText())) {
                   withAction().pause(Duration.ofSeconds(3)).build().perform();
                   Assert.assertTrue(fornewdocument_ScheduleRadio.isVisible());
                   fornewdocument_ScheduleRadio.waitUntilClickable().click();
                   withAction().pause(Duration.ofSeconds(3)).build().perform();
                   Assert.assertTrue(valuefor_fornewdocument_Schedule.isVisible());
                   valuefor_fornewdocument_Schedule.waitUntilClickable().click();
//                   valuefor_fornewdocument_Schedule.clear();
                   withAction().moveToElement(valuefor_fornewdocument_Schedule).sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(3)).build().perform();
                   withAction().pause(Duration.ofSeconds(3)).build().perform();
                   Assert.assertTrue(Durationfor_fornewdocument_Schedule.isVisible());
                   Durationfor_fornewdocument_Schedule.waitUntilClickable().click();
//                   Durationfor_fornewdocument_Schedule.clear();
                   withAction().moveToElement(Durationfor_fornewdocument_Schedule).sendKeys(dataTable.get("Duration")).pause(Duration.ofSeconds(3)).sendKeys(Keys.DOWN,Keys.ENTER).build().perform();
               }
           } catch (Exception e) {
               log.error("unable to provide Enforcement rule for new document" + e);
               Assert.fail();
           }
       }
    public void provideEnforcementrulesforamendment(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            if(dataTable.get("For amendment").equalsIgnoreCase(foramendment_immediateRadio.getText())){
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(foramendment_immediateRadio.isVisible());
                foramendment_immediateRadio.waitUntilClickable().click();
            }else if (dataTable.get("For amendment").equalsIgnoreCase(foramendment_ScheduleRadio.getText())) {
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(foramendment_ScheduleRadio.isVisible());
                foramendment_ScheduleRadio.waitUntilClickable().click();
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(valuefor_foramendment_Schedule.isVisible());
                valuefor_foramendment_Schedule.waitUntilClickable().click();
//                valuefor_foramendment_Schedule.clear();
                withAction().moveToElement(valuefor_foramendment_Schedule).sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(3)).build().perform();
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(Durationfor_foramendment_Schedule.isVisible());
                Durationfor_foramendment_Schedule.waitUntilClickable().click();
//                Durationfor_foramendment_Schedule.clear();
                withAction().moveToElement(Durationfor_foramendment_Schedule).sendKeys(dataTable.get("Duration")).pause(Duration.ofSeconds(3)).sendKeys(Keys.DOWN,Keys.ENTER).build().perform();
            }
        } catch (Exception e) {
            log.error("unable to provide Enforcement rule for amandment" + e);
            Assert.fail();
        }
    }
    public void provideEnforcementrulesfortermination(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            if(dataTable.get("For termination").equalsIgnoreCase(fortermination_immediateRadio.getText())){
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(fortermination_immediateRadio.isVisible());
                fortermination_immediateRadio.waitUntilClickable().click();
            }else if (dataTable.get("For termination").equalsIgnoreCase(fortermination_ScheduleRadio.getText())) {
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(fortermination_ScheduleRadio.isVisible());
                fortermination_ScheduleRadio.waitUntilClickable().click();
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(valuefor_fortermination_Schedule.isVisible());
                valuefor_fortermination_Schedule.waitUntilClickable().click();
//                valuefor_fortermination_Schedule.clear();
                withAction().moveToElement(valuefor_fortermination_Schedule).sendKeys(dataTable.get("value")).pause(Duration.ofSeconds(3)).build().perform();
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                Assert.assertTrue(Durationfor_fortermination_Schedule.isVisible());
                Durationfor_fortermination_Schedule.waitUntilClickable().click();
//                Durationfor_fortermination_Schedule.clear();
                withAction().moveToElement(Durationfor_fortermination_Schedule).sendKeys(dataTable.get("Duration")).pause(Duration.ofSeconds(3)).sendKeys(Keys.DOWN,Keys.ENTER).build().perform();
            }
        } catch (Exception e) {
            log.error("unable to provide Enforcement rule for termination" + e);
            Assert.fail();
        }
    }

    public void typetextintoCKEditordocumentcontent(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try{
            Assert.assertTrue(Ck_editor.isVisible());
            withAction().moveToElement(Ck_editor).click().sendKeys(dataTable.get("Document content")).pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to type content in CK Editor-->" + e);
            Assert.fail();
        }
    }

    public void reachEnforcementrulepage(){
        try{

            if (Alert_Message_for_ApprovalMatrix.getText().contains("Approval Matrix Not Found for Lei Name")){
                List<WebElementFacade> elements = findAll("//div[@class='card']//*[name()='svg']");
                int size = elements.size();
                for(int begin=1;begin<=size;begin++){
                    Crossbutton_for_RemoveParticipants_From_ApprovalSqquence.click();
                }
                withAction().pause(Duration.ofSeconds(3)).click();
                Next_Button.click();
                withAction().pause(Duration.ofSeconds(3)).click();
                fornewdocument_text.waitUntilVisible();
                fornewdocument_text.isVisible();
            }
        }catch (Exception e){
            log.error("unable to reach Enforcement rule page" +e);
            Assert.fail();
        }
    }
}
