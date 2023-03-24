package PageObjects.Document;

import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
@Slf4j
public class DocumentTemplateCreatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String templateName_box="auto_test_template11";
    String organisation_box="JPMORGAN CHASE & CO.";
    String doctype_box="4 way";
    String[] fornewdocument_duration={"immediate"};
    String[] forammendment_duration={"Schedule","3","hours"};
    String[] fortermination_duration={"immediate"};

    @FindBy(xpath = "//button[text()='+ Create New Template']")
    private WebElementFacade create_btn;
    @FindBy(xpath = "//button[text()='Next']")
    private WebElementFacade next_btn;
    @FindBy(xpath = "//button[text()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//*[text()='Create new document template']")
    private WebElementFacade createnewtemplate_txt;
    @FindBy(xpath = "//*[text()='Template Name*']")
    private WebElementFacade templatename_txt;
    @FindBy(xpath = "//*[text()='Organisation*']")
    private WebElementFacade organisation_txt;
    @FindBy(xpath = "//*[text()='Doc type*']")
    private WebElementFacade doctype_txt;
    @FindBy(xpath = "//input[@placeholder=\"Enter template name\"]")
    private WebElementFacade templateName;
    @FindBy(xpath = "//input[@placeholder=\"Select Organisation\"]")
    private WebElementFacade organisation;
    @FindBy(xpath = "//input[@placeholder=\"Select Doc Type\"]")
    private WebElementFacade doctype;
    @FindBy(xpath = "//button[text()=\"Approval workflow\"]")
    private WebElementFacade approvalWorkflow_btn;
    @FindBy(xpath = "(//*[text()='Prime Broker (PB) - 1'])[2]")
    private WebElementFacade PB1_participant;
    @FindBy(xpath = "(//*[text()='Client  - 1'])[2]")
    private WebElementFacade Client1_participant;
    @FindBy(xpath = "(//*[text()='Prime Broker (PB) - 2'])[2]")
    private WebElementFacade PB2_participant;
    @FindBy(xpath = "(//*[text()='Client  - 2'])[2]")
    private WebElementFacade Client2_participant;
    @FindBy(xpath = "(//div//*[text()='Drag & drop here organisation with approval group'])[1]")
    private WebElementFacade approvalSeq1;
    @FindBy(xpath = "(//div//*[text()='Drag & drop here organisation with approval group'])[2]")
    private WebElementFacade approvalSeq2;
    @FindBy(xpath = "(//div//*[text()='Drag & drop here organisation with approval group'])[3]")
    private WebElementFacade approvalSeq3;
    @FindBy(xpath = "(//div//*[text()='Drag & drop here organisation with approval group'])[4]")
    private WebElementFacade approvalSeq4;
    @FindBy(xpath = "//button[text()=\"Enforcement rule\"]")
    private WebElementFacade enforcementRules_btn;
    @FindBy(xpath = "//*[contains(text(),'For new document')]")
    private WebElementFacade fornewdocument_txt;
    @FindBy(xpath = "//div[@class='rule-container'][1]//div[@class='radio-input']//label[text()='Immediate']")
    private WebElementFacade fornewdocument_immediate;
    @FindBy(xpath = "//div[@class='rule-container'][1]//div[@class='radio-input']//label[text()='Schedule']")
    private WebElementFacade fornewdocument_schedule;
    @FindBy(xpath = "//*[contains(text(),'For amendment')]")
    private WebElementFacade foramendment_txt;
    @FindBy(xpath = "//div[@class='rule-container'][2]//div[@class='radio-input']//label[text()='Immediate']")
    private WebElementFacade foramendment_immediate;
    @FindBy(xpath = "//div[@class='rule-container'][2]//div[@class='radio-input']//label[text()='Schedule']")
    private WebElementFacade foramendment_schedule;
    @FindBy(xpath = "//*[contains(text(),'For termination')]")
    private WebElementFacade fortermination_txt;
    @FindBy(xpath = "//div[@class='rule-container'][3]//div[@class='radio-input']//label[text()='Immediate']")
    private WebElementFacade fortermination_immediate;
    @FindBy(xpath = "//div[@class='rule-container'][3]//div[@class='radio-input']//label[text()='Schedule']")
    private WebElementFacade fortermination_schedule;
    @FindBy(xpath = "//input[@placeholder='Value']")
    private WebElementFacade value_schedule;
    @FindBy(xpath = "//input[@placeholder='Duration']")
    private WebElementFacade duration_schedule;
    @FindBy(xpath = "//*[@id=\"editor-container\"]/div/div[2]/div[2]/div")
    private WebElementFacade legalTermsTextBox;
    @FindBy(xpath = "//button[text()=\"Submit\"]")
    private WebElementFacade submit_btn;
    public WebElementFacade getCreate_btn(){return create_btn;}
    public WebElementFacade getNext_btn(){return next_btn;}
    public WebElementFacade getCancel_btn(){return cancel_btn;}
    public WebElementFacade getCreatenewtemplate_txt(){return createnewtemplate_txt;}
    public WebElementFacade getTemplatename_txt(){return templatename_txt;}
    public WebElementFacade getOrganisation_txt(){return organisation_txt;}
    public WebElementFacade getDoctype_txt(){return doctype_txt;}
    public WebElementFacade getTemplateName(){return templateName;}
    public WebElementFacade getOrganisation(){return organisation;}
    public WebElementFacade getDoctype(){return doctype;}
    public WebElementFacade getApprovalWorkflow_btn() {  return approvalWorkflow_btn; }
    public WebElementFacade getPB1_participant() {  return PB1_participant; }
    public WebElementFacade getClient1_participant() {  return Client1_participant; }
    public WebElementFacade getPB2_participant() {  return PB2_participant; }
    public WebElementFacade getClient2_participant() {  return Client2_participant; }
    public WebElementFacade getApprovalSeq1() {  return approvalSeq1; }
    public WebElementFacade getApprovalSeq2() {  return approvalSeq2; }
    public WebElementFacade getApprovalSeq3() {  return approvalSeq3; }
    public WebElementFacade getApprovalSeq4() {  return approvalSeq4; }
    public WebElementFacade getEnforcementRules_btn(){return enforcementRules_btn;}
    public WebElementFacade getFornewdocument_txt(){return fornewdocument_txt;}
    public WebElementFacade getFornewdocument_immediate(){return fornewdocument_immediate;}
    public WebElementFacade getFornewdocument_schedule(){return fornewdocument_schedule;}
    public WebElementFacade getForamendment_txt(){return foramendment_txt;}
    public WebElementFacade getForamendment_immediate(){return foramendment_immediate;}
    public WebElementFacade getForamendment_schedule(){return foramendment_schedule;}
    public WebElementFacade getFortermination_txt(){return fortermination_txt;}
    public WebElementFacade getFortermination_immediate(){return fortermination_immediate;}
    public WebElementFacade getFortermination_schedule(){return fortermination_schedule;}
    public WebElementFacade getLegalTermsTextBox(){return legalTermsTextBox;}
    public WebElementFacade getSubmit_btn(){return submit_btn;}

    public void clickCreatebtn(){
        create_btn.isVisible();
        create_btn.click();
    }
    public void checkifOnCreateTemplatescreen(){
        try{
            act.pause(Duration.ofSeconds(4)).build().perform();
            createnewtemplate_txt.isVisible();
        }catch (Exception e){
            log.error("Unable to input termination type-->"+e);
            Assert.fail();
        }
    }
    public void checkAllelementsOnCreateScreen(){
        createnewtemplate_txt.isVisible();
        templatename_txt.isVisible();
        templateName.isVisible();
        organisation_txt.isVisible();
        organisation.isVisible();
        doctype_txt.isVisible();
        doctype.isVisible();
        create_btn.isVisible();
        cancel_btn.isVisible();
    }
    public void typeIntoFields(){
        act.moveToElement(templateName).click().sendKeys(templateName_box).build().perform();
        act.moveToElement(organisation).click().sendKeys(organisation_box, Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        act.moveToElement(doctype).click().sendKeys(doctype_box, Keys.ARROW_DOWN,Keys.RETURN).pause(Duration.ofSeconds(3)).build().perform();
    }
    public void clickTemplateNextbtn(){
        next_btn.isVisible();
        next_btn.click();
    }
    public void clickApprovalWorkflow_btn(){
        approvalWorkflow_btn.click();
    }
    public void selectApprovalWorkflow(){
        try{
            Assert.assertTrue(approvalWorkflow_btn.isVisible());
            Actions action = new Actions(getDriver());
            Assert.assertTrue( PB1_participant.isVisible());
            PB1_participant.waitUntilClickable();
            action.dragAndDrop(PB1_participant, approvalSeq1).perform();
            Assert.assertTrue( PB2_participant.isVisible());
            PB2_participant.waitUntilClickable();
            action.dragAndDrop(Client1_participant, approvalSeq2).perform();
            Assert.assertTrue( Client1_participant.isVisible());
            Client1_participant.waitUntilClickable();
            action.dragAndDrop(PB2_participant, approvalSeq3).perform();
            Assert.assertTrue( Client2_participant.isVisible());
            Client2_participant.waitUntilClickable();
            action.dragAndDrop(Client2_participant, approvalSeq4).perform();
        }catch (Exception e){
            log.error("unable to Select approval Workflow-->"+e);
            Assert.fail();
        }
    }
    public void clickEnforcementRules_btn(){
        enforcementRules_btn.click();
    }
    public void typeinto_fornewdocument(){
        try{
            if (fornewdocument_duration[0].equalsIgnoreCase("immediate")){
                fornewdocument_immediate.isVisible();
                fornewdocument_immediate.click();
            }else {
                fornewdocument_schedule.isVisible();
                fornewdocument_schedule.click();
                value_schedule.isVisible();
                act.moveToElement(value_schedule).click().sendKeys(fornewdocument_duration[1]).build().perform();
                act.moveToElement(duration_schedule).click().sendKeys(fornewdocument_duration[2], Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }
            act.pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to input termination type-->"+e);
            Assert.fail();
        }
    }
    public void typeinto_forammendment(){
        try{
            if (forammendment_duration[0].equalsIgnoreCase("immediate")){
                foramendment_immediate.isVisible();
                foramendment_immediate.click();
            }else {
                foramendment_schedule.isVisible();
                foramendment_schedule.click();
                value_schedule.isVisible();
                act.moveToElement(value_schedule).click().sendKeys(forammendment_duration[1]).build().perform();
                act.moveToElement(duration_schedule).click().sendKeys(forammendment_duration[2], Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            }
            act.pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to input ammendment type-->"+e);
            Assert.fail();
        }


    }
    public void typeinto_fortermination(){
        try {
            if (fortermination_duration[0].equalsIgnoreCase("immediate")) {
                fortermination_immediate.isVisible();
                fortermination_immediate.click();
            } else {
                fortermination_schedule.isVisible();
                fortermination_schedule.click();
                value_schedule.isVisible();
                act.moveToElement(value_schedule).click().sendKeys(fortermination_duration[1]).build().perform();
                act.moveToElement(duration_schedule).click().sendKeys(fortermination_duration[2], Keys.ARROW_DOWN, Keys.RETURN).build().perform();
            }
            act.pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to input termination type-->"+e);
            Assert.fail();
        }
    }
    public void clickNext_btn(){
        next_btn.isVisible();
        next_btn.click();
        act.pause(Duration.ofSeconds(7)).build().perform();
    }
    public void typeintoLegalTerms(){
        try {
            act.moveToElement(legalTermsTextBox).click().sendKeys("Test Terms").pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("unable to input Legal Terms-->"+e);
            Assert.fail();
        }
    }
    public void clickSubmit_btn(){
        submit_btn.isVisible();
        submit_btn.click();
    }
}