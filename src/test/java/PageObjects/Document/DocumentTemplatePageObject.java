package PageObjects.Document;

import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
@Slf4j
public class DocumentTemplatePageObject extends PageObject {
    @FindBy(xpath = "//*[text()='Groups & template']")
    private WebElementFacade groupAndTemplate_tab;
    @FindBy(xpath = "//*[text()='Document Template']")
    private WebElementFacade document_template_tab;
    @FindBy(xpath = "//*[text()='Document templates']")
    private WebElementFacade document_template_text;
    public WebElementFacade getGroupAndTemplate_tab() {  return groupAndTemplate_tab; }
    public WebElementFacade getDocument_template_tab() {  return document_template_tab; }
    public WebElementFacade getDocument_template_text() {  return document_template_text; }
    public void clickDocumentTemplateTab(){
        try{
            Assert.assertTrue(groupAndTemplate_tab.isVisible());
            groupAndTemplate_tab.waitUntilVisible().click();
            Assert.assertTrue(document_template_tab.isVisible());
            document_template_tab.waitUntilClickable().click();
        }catch (Exception e){
            log.error("Unable to click document template tab -->"+e);
            Assert.fail();
        }

    }
    public void verifyDocumentTemplateText(){
        Assert.assertTrue(document_template_text.isVisible());
    }
}