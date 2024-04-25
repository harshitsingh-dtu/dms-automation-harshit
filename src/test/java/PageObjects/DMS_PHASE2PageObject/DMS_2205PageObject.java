package PageObjects.DMS_PHASE2PageObject;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;

import java.time.Duration;

@Slf4j
@Data

public class DMS_2205PageObject extends PageObject {

    @FindBy(xpath = "//div[@class='link']")
    private WebElementFacade documentVersionIDLink;

    @FindBy(xpath = "//tr/th[text()='Document Version ID']//input")
    private WebElementFacade documentVersionIDInput;

    @FindBy(xpath = "//img[@alt='Download']")
    private WebElementFacade downloadIcon_documentScreen;

    public void searchDocumentVersionIdRandomly(){
        try{
            String DocumentVersionID = documentVersionIDLink.getText().trim();
            withAction().moveToElement(documentVersionIDInput).click().sendKeys(DocumentVersionID).build().perform();
            withAction().pause(Duration.ofSeconds(2)).build().perform();
        }
        catch (Exception e){
            log.error("Unable to search document version id " +e);
            Assert.fail();
        }
    }
}
