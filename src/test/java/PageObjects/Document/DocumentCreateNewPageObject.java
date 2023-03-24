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
public class DocumentCreateNewPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    String CurrenciesGroup ="\"CITI_CG1\"";
    String AuthValue ="3";
    String AuthTenor ="Years";
    String CalculationType ="NOP";
    String LimitValue ="2";
    String NettingType ="Greater";
    String Delta ="No";
    String ProductFamily ="Cash";
    String ExcludeCLS ="No";
    @FindBy(xpath = "//*[text()='+Create new document']")
    private WebElementFacade createNewDocument;
    @FindBy(xpath = "//*[@placeholder='Select Doc type']")
    private WebElementFacade selectDocType;
    @FindBy(xpath = "//*[@placeholder='Select Orgtype']")
    private WebElementFacade selectActingAs;
    @FindBy(xpath = "//div[text()='Select Prime Broker - 1']")
    private WebElementFacade selectPB1;
    @FindBy(xpath = "//div[text()='Select Client - 1']")
    private WebElementFacade selectClient1;
    @FindBy(xpath = "//div[text()='Select Prime Broker - 2']")
    private WebElementFacade selectPB2;
    @FindBy(xpath = "//div[text()='Select Client - 2']")
    private WebElementFacade selectClient2;
    @FindBy(xpath = "//button[text()='Next']")
    private WebElementFacade next_btn;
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
    private WebElementFacade approvalEnforcement_btn;
    @FindBy(xpath = "//*[contains(@id, 'Immediate1')]")
    private WebElementFacade enforcenew;
    @FindBy(xpath = "//*[contains(@id, 'Immediate2')]")
    private WebElementFacade enforceammendment;
    @FindBy(xpath = "//*[contains(@id, 'Immediate3')]")
    private WebElementFacade enforcetermination;
    @FindBy(xpath = "//button[text()=\"Legal term\"]")
    private WebElementFacade legalTerms_btn;
    @FindBy(xpath = "//*[contains(@role, 'textbox')]")
    private WebElementFacade textboxLegalTerms;
    @FindBy(xpath = "//button[text()=\"Auth scope\"]")
    private WebElementFacade AuthScope_tab;
    @FindBy(xpath = "//*[@placeholder='Select Product Group']")
    private WebElementFacade AuthProducts_group;
    @FindBy(xpath = "//button[text()='+ Add currencies']")
    private WebElementFacade authCurrencies;
    @FindBy(xpath = "//*[@placeholder='Currencies Group']")
    private WebElementFacade currenciesGroup;
    @FindBy(xpath = "//*[@placeholder='Value']")
    private WebElementFacade authTenorValue;
    @FindBy(xpath = "//*[@placeholder='Select Tenor']")
    private WebElementFacade authSelectTenor;
    @FindBy(xpath = "//button[text()=\"Add Auth Line\"]")
    private WebElementFacade addAuthLine;
    @FindBy(xpath = "//button[text()=\"Limit scope\"]")
    private WebElementFacade LimitScope_tab;
    @FindBy(xpath = "(//*[@placeholder='Select '])[1]")
    private WebElementFacade calculationType_tab;
    @FindBy(xpath = "//*[@placeholder='Limit value']")
    private WebElementFacade limitValue_tab;
    @FindBy(xpath = "(//*[@placeholder='Select '])[2]")
    private WebElementFacade nettingType_tab;
    @FindBy(xpath = "(//*[@placeholder='Select'])[1]")
    private WebElementFacade delta_tab;
    @FindBy(xpath = "(//*[@placeholder='Select'])[2]")
    private WebElementFacade productFamily_tab;
    @FindBy(xpath = "(//*[@placeholder='Select '])[3]")
    private WebElementFacade excludeCLS_tab;
    @FindBy(xpath = "//button[text()=\"Add Limit\"]")
    private WebElementFacade addLimit_btn;
    @FindBy(xpath = "//button[text()=\"Preview & Submit\"]")
    private WebElementFacade previewAndSubmit_tab;
    @FindBy(xpath = "//button[text()=\"Submit\"]")
    private WebElementFacade submit_btn;
    @FindBy(xpath = "//button[text()=\"Submit For Approval\"]")
    private WebElementFacade submitForApproval_btn;
    public WebElementFacade getCreateNewDocument() {  return createNewDocument; }
    public WebElementFacade getSelectDocType() {  return selectDocType; }
    public WebElementFacade getSelectActingAs() {  return selectActingAs; }
    public WebElementFacade getSelectPB1() {  return selectPB1; }
    public WebElementFacade getSelectClient1() {  return selectClient1; }
    public WebElementFacade getSelectPB2() {  return selectPB2; }
    public WebElementFacade getSelectClient2() {  return selectClient2; }
    public WebElementFacade getNext_btn() {  return next_btn; }
    public WebElementFacade getApprovalWorkflow_btn() {  return approvalWorkflow_btn; }
    public WebElementFacade getPB1_participant() {  return PB1_participant; }
    public WebElementFacade getClient1_participant() {  return Client1_participant; }
    public WebElementFacade getPB2_participant() {  return PB2_participant; }
    public WebElementFacade getClient2_participant() {  return Client2_participant; }
    public WebElementFacade getApprovalSeq1() {  return approvalSeq1; }
    public WebElementFacade getApprovalSeq2() {  return approvalSeq2; }
    public WebElementFacade getApprovalSeq3() {  return approvalSeq3; }
    public WebElementFacade getApprovalSeq4() {  return approvalSeq4; }
    public WebElementFacade getApprovalEnforcement_btn() {  return approvalEnforcement_btn; }
    public WebElementFacade getEnforcenew() {  return enforcenew; }
    public WebElementFacade getEnforceammendment() {  return enforceammendment; }
    public WebElementFacade getEnforcetermination() {  return enforcetermination; }
    public WebElementFacade getLegalTerms_btn() {  return legalTerms_btn; }
    public WebElementFacade getTextboxLegalTerms() {  return textboxLegalTerms; }
    public WebElementFacade getAuthScope_tab() {  return AuthScope_tab; }
    public WebElementFacade getAuthProducts_group() {  return AuthProducts_group; }
    public WebElementFacade getAuthCurrencies() {  return authCurrencies; }
    public WebElementFacade getCurrenciesGroup() {  return currenciesGroup; }
    public WebElementFacade getAuthTenorValue() {  return authTenorValue; }
    public WebElementFacade getAuthSelectTenor() {  return authSelectTenor; }
    public WebElementFacade getAddAuthLine() {  return addAuthLine; }
    public WebElementFacade getLimitScope_tab() {  return LimitScope_tab; }
    public WebElementFacade getCalculationType_tab() {  return calculationType_tab; }
    public WebElementFacade getLimitValue_tab() {  return limitValue_tab; }
    public WebElementFacade getNettingType_tab() {  return nettingType_tab; }
    public WebElementFacade getDelta_tab() {  return delta_tab; }
    public WebElementFacade getProductFamily_tab() {  return productFamily_tab; }
    public WebElementFacade getExcludeCLS_tab() {  return excludeCLS_tab; }
    public WebElementFacade getAddLimit_btn() {  return addLimit_btn; }
    public WebElementFacade getPreviewAndSubmit_tab() {  return previewAndSubmit_tab; }
    public WebElementFacade getSubmit_btn(){return submit_btn;}
    public WebElementFacade getSubmitForApproval_btn(){return submitForApproval_btn;}
    public void clickNewDocument(){
        Assert.assertTrue(createNewDocument.isVisible());
        createNewDocument.waitUntilClickable().click();
    }
    public void clickSelectDocType(String DocumentType){
        try{
            Assert.assertTrue(selectDocType.isVisible());
            selectDocType.waitUntilClickable().click();
            act.moveToElement(selectDocType).click().pause(Duration.ofSeconds(2)).sendKeys(DocumentType).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to select Document type-->"+e);
            Assert.fail();
        }
    }
    public void clickSelectActingAs(String ActingAs){
        try{
            Assert.assertTrue(selectActingAs.isVisible());
            selectActingAs.waitUntilClickable().click();
            act.moveToElement(selectActingAs).click().pause(Duration.ofSeconds(2)).sendKeys(ActingAs).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to select Acting As-->"+e);
            Assert.fail();
        }
    }
    public void clickSelectParties(){
        try{
            Assert.assertTrue(selectPB1.isCurrentlyVisible());
            selectPB1.waitUntilPresent().click();
            act.moveToElement(selectPB1).click().pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(selectClient1.isVisible());
            selectClient1.waitUntilClickable().click();
            act.moveToElement(selectClient1).click().pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(selectPB2.isVisible());
            selectPB2.waitUntilClickable().click();
            act.moveToElement(selectPB2).click().pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(selectClient2.isVisible());
            selectClient2.waitUntilClickable().click();
            act.moveToElement(selectClient2).click().pause(Duration.ofSeconds(5)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.ARROW_DOWN,Keys.RETURN).build().perform();
        }catch (Exception e){
            log.error("Unable to select Parties-->"+e);
            Assert.fail();
        }
    }
    public void clickNextbtn(){
        Assert.assertTrue(next_btn.isVisible());
        next_btn.waitUntilClickable().click();
    }
    public void clickSelectApprovalWorkflow(){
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
            Assert.assertTrue(next_btn.isVisible());
            next_btn.waitUntilVisible().click();
        }catch (Exception e){
            log.error("Unable to select Approval Workflow-->"+e);
            Assert.fail();
        }
    }
    public void clickSelectEnforcementRules(){
        try{
            Assert.assertTrue(approvalEnforcement_btn.isVisible());
            approvalEnforcement_btn.waitUntilVisible().click();
            Assert.assertTrue(enforcenew.isVisible());
            enforcenew.waitUntilClickable().click();
            Assert.assertTrue(enforceammendment.isVisible());
            enforceammendment.waitUntilClickable().click();
            Assert.assertTrue(enforcetermination.isVisible());
            enforcetermination.waitUntilClickable().click();
            Assert.assertTrue(next_btn.isVisible());
            next_btn.waitUntilVisible().click();
        }catch (Exception e){
            log.error("Unable to select Enforcement Rule-->"+e);
            Assert.fail();
        }
    }
    public void clickSelectLegalTerms(){
        try{
            Assert.assertTrue(legalTerms_btn.isVisible());
            legalTerms_btn.waitUntilVisible().click();
            Assert.assertTrue(textboxLegalTerms.isVisible());
            textboxLegalTerms.waitUntilVisible().click();
            textboxLegalTerms.clear();
            textboxLegalTerms.sendKeys("Terms sample text");
            Assert.assertTrue(next_btn.isVisible());
            next_btn.waitUntilVisible().click();
        }catch (Exception e){
            log.error("Unable to input Legal Terms-->"+e);
            Assert.fail();
        }
    }
    public void clickSelectAuthScope(){
        try{
            Assert.assertTrue(AuthScope_tab.isVisible());
            AuthScope_tab.waitUntilVisible().click();
            Assert.assertTrue(authCurrencies.isVisible());
            authCurrencies.waitUntilVisible().click();
            Assert.assertTrue(currenciesGroup.isVisible());
            currenciesGroup.waitUntilVisible().click();
            act.moveToElement(currenciesGroup).click().pause(Duration.ofSeconds(2)).sendKeys(CurrenciesGroup).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(submit_btn.isVisible());
            submit_btn.waitUntilVisible().click();
            Assert.assertTrue(authTenorValue.isVisible());
            authTenorValue.waitUntilVisible().click();
            act.moveToElement(authTenorValue).click().pause(Duration.ofSeconds(2)).sendKeys(AuthValue).pause(Duration.ofSeconds(2)).build().perform();
            authSelectTenor.waitUntilVisible().click();
            act.moveToElement(authSelectTenor).click().pause(Duration.ofSeconds(2)).sendKeys(AuthTenor).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(addAuthLine.isVisible());
            addAuthLine.waitUntilVisible().click();
            Assert.assertTrue(next_btn.isVisible());
            next_btn.waitUntilVisible().click();
        }catch (Exception e){
            log.error("Unable to input Auth Scope-->"+e);
            Assert.fail();
        }
    }
    public void clickSelectLimitScope(){
        try{
            Assert.assertTrue(LimitScope_tab.isVisible());
            LimitScope_tab.waitUntilVisible().click();
            Assert.assertTrue(calculationType_tab.isVisible());
            calculationType_tab.waitUntilVisible().click();
            act.moveToElement(calculationType_tab).click().pause(Duration.ofSeconds(2)).sendKeys(CalculationType).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(limitValue_tab.isVisible());
            limitValue_tab.waitUntilVisible().click();
            act.moveToElement(limitValue_tab).click().pause(Duration.ofSeconds(2)).sendKeys(LimitValue).pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(nettingType_tab.isVisible());
            nettingType_tab.waitUntilVisible().click();
            act.moveToElement(nettingType_tab).click().pause(Duration.ofSeconds(2)).sendKeys(NettingType).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(delta_tab.isVisible());
            delta_tab.waitUntilVisible().click();
            act.moveToElement(delta_tab).click().pause(Duration.ofSeconds(2)).sendKeys(Delta).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(productFamily_tab.isVisible());
            productFamily_tab.waitUntilVisible().click();
            act.moveToElement(productFamily_tab).click().pause(Duration.ofSeconds(2)).sendKeys(ProductFamily).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(excludeCLS_tab.isVisible());
            excludeCLS_tab.waitUntilVisible().click();
            act.moveToElement(excludeCLS_tab).click().pause(Duration.ofSeconds(2)).sendKeys(ExcludeCLS).pause(Duration.ofSeconds(2)).build().perform();
            act.sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();
            Assert.assertTrue(addLimit_btn.isVisible());
            addLimit_btn.waitUntilVisible().click();
            Assert.assertTrue(next_btn.isVisible());
            next_btn.waitUntilVisible().click();
        }catch (Exception e){
            log.error("Unable to input Limit Scope-->"+e);
            Assert.fail();
        }
    }
    public void clickPreviewAndSubmit(){
        Assert.assertTrue(previewAndSubmit_tab.isVisible());
        previewAndSubmit_tab.waitUntilVisible().click();
        Assert.assertTrue(submitForApproval_btn.isVisible());
        submitForApproval_btn.waitUntilVisible().click();
    }
}