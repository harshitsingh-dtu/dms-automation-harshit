package PageObjects.Documents;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
@Slf4j
@Data
public class DocumentScreenPageObject extends PageObject {
    @FindBy(xpath = "//*[text()='Discard']")
    private WebElementFacade discard_btn;

    public void clickDiscardButton(){
        try{
            Assert.assertTrue(discard_btn.isVisible());
            discard_btn.waitUntilClickable().click();
        }catch (Exception e){
            log.error("Unable to click discard button-->"+e);
            Assert.fail();
        }
    }
}
