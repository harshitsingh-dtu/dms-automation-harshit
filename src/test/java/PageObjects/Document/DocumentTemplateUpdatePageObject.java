package PageObjects.Document;

import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import org.junit.Assert;

import java.time.Duration;
@Slf4j
public class DocumentTemplateUpdatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String documentname="test";
    String[] fornewdocument_duration={"immediate"};
    String[] forammendment_duration={"Schedule","3","hours"};
    String[] fortermination_duration={"immediate"};
    @FindBy(xpath = "//button[text()='Update']")
    private WebElementFacade update_btn;

    @FindBy(xpath = "//button[text()=\"Next\"]")
    private WebElementFacade next_btn;

    @FindBy(xpath = "//button[text()=\"Submit\"]")
    private WebElementFacade submit_btn;

    @FindBy(xpath = "//input[@placeholder=\"Search by document name\"]")
    private WebElementFacade searchbydocumentname;
    @FindBy(xpath = "//button[text()=\"Approval workflow\"]")
    private WebElementFacade approvalWorkflow_btn;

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

    public WebElementFacade getUpdate_btn(){return update_btn;}
    public WebElementFacade getNext_btn(){return next_btn;}
    public WebElementFacade getSearchbydocumentname(){return searchbydocumentname;}
    public WebElementFacade getApprovalWorkflow_btn() {  return approvalWorkflow_btn; }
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

    public void clickupdate_btn(){
        update_btn.isVisible();
        update_btn.click();
        act.pause(Duration.ofSeconds(3)).build().perform();
    }
    public void searchdocument(){
        act.moveToElement(searchbydocumentname).click().sendKeys(documentname).build().perform();
    }
    public void clickApprovalWorkflow_btn(){
        approvalWorkflow_btn.click();
    }
    public void clickEnforcementRules_btn(){
        enforcementRules_btn.click();
    }
    public void checkEnforcementRulesForNewDocument(){
        fornewdocument_txt.isVisible();
        foramendment_immediate.isVisible();
        foramendment_schedule.isVisible();
    }
    public void checkEnforcementRulesForAmendment(){
        foramendment_txt.isVisible();
        foramendment_immediate.isVisible();
        foramendment_schedule.isVisible();
    }
    public void checkEnforcementRulesFortermination(){
        fortermination_txt.isVisible();
        fortermination_immediate.isVisible();
        fortermination_schedule.isVisible();
    }
    public void typeinto_fornewdocument(){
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
    }
    public void typeinto_forammendment(){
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

    }
    public void typeinto_fortermination(){
        if (fortermination_duration[0].equalsIgnoreCase("immediate")){
            fortermination_immediate.isVisible();
            fortermination_immediate.click();
        }else {
            fortermination_schedule.isVisible();
            fortermination_schedule.click();
            value_schedule.isVisible();
            act.moveToElement(value_schedule).click().sendKeys(fortermination_duration[1]).build().perform();
            act.moveToElement(duration_schedule).click().sendKeys(fortermination_duration[2], Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }
        act.pause(Duration.ofSeconds(2)).build().perform();
    }
    public void clickNext_btn(){
        next_btn.isVisible();
        next_btn.click();
        act.pause(Duration.ofSeconds(7)).build().perform();
    }
    public void typeintoLegalTerms() {
        try {
            act.moveToElement(legalTermsTextBox).click().sendKeys("this is a sample text").pause(Duration.ofSeconds(2)).build().perform();
            //file load either from property file using java or serenity methods.
        } catch (Exception e) {
            log.error("Unable to input Legal terms-->" + e);
            Assert.fail();
        }
    }
    public void clickSubmit_btn(){
        submit_btn.isVisible();
        submit_btn.click();
    }



}

