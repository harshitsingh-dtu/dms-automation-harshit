package PageObjects.DocumentTemplate;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;

import java.time.Duration;

@Slf4j
@Data
public class DocumentTemplatePageObject extends PageObject {
    @FindBy(xpath = "//*[text()='Groups & template']")
    private WebElementFacade groupAndTemplate_tab;
    @FindBy(xpath = "//*[text()='Document Template']")
    private WebElementFacade document_template_tab;
    @FindBy(xpath = "//*[contains(text(),'Document templates')]")
    private WebElementFacade document_template_text;
    public void clickDocumentTemplateTab(){
        try{
            Assert.assertTrue(groupAndTemplate_tab.isVisible());
            groupAndTemplate_tab.waitUntilVisible().click();
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            Assert.assertTrue(document_template_tab.isVisible());
            document_template_tab.waitUntilClickable().click();
        }catch (Exception e){
            log.error("Unable to click document template tab -->"+e);
            Assert.fail();
        }
    }
    public void verifyDocumentTemplateText(){
        Assert.assertTrue(document_template_text.isVisible());
        log.info("Successfully verified document template text");
    }
}