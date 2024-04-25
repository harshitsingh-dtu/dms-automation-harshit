package PageObjects.DMS_PHASE2PageObject;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.Random;

@Slf4j
@Data
public class DMS_2518PageObject extends PageObject {

    @FindBy(xpath = "//div[text()='Create new approval matrix']")
    private WebElementFacade Create_New_approval_matrix_TEXT;
    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organization_filter_on_CreateNEWApprovalMatrix_Screen;
    @FindBy(xpath = "//input[@placeholder='Select Doc Type']")
    private WebElementFacade docType_filter_on_CreateNEWApprovalMatrix_Screen;
    @FindBy(xpath = "//div[text()='Select Leis']")
    private WebElementFacade LEI_filter_on_CreateNEWApprovalMatrix_Screen;
    @FindBy(xpath = "//input[@placeholder='Select Org Type']")
    private WebElementFacade orgType_filter_on_CreateNEWApprovalMatrix_Screen;
    @FindBy(xpath = "//button[text()='Cancel']")
    private WebElementFacade cancel_btn_on_CreateNEWApprovalMatrix_Screen;
    @FindBy(xpath = "//button[text()='Next']")
    private WebElementFacade next_btn_on_CreateNEWApprovalMatrix_Screen;
    @FindBy(xpath = "//div[text()='Update approval matrix']")
    private WebElementFacade Update_approval_matrix_TEXT;
    @FindBy(xpath = "//td[text()='Apply USP Rider']")
    private WebElementFacade ApplyUSPRider_text_UnderDocumentActions_List;


    public void randomllySelectOrganization() {
        try {

            Random random = new Random();
            int randomNumber;
            randomNumber = random.nextInt(11) + 1;
            log.info("randomNumber" + randomNumber);
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            withAction().moveToElement(organization_filter_on_CreateNEWApprovalMatrix_Screen).click().build().perform();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            for (int i = 1; i < randomNumber; i++) {
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                withAction().sendKeys(Keys.ARROW_DOWN).build().perform();
            }
            withAction().sendKeys(Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error(" Unable to Select Select Organization " + e);
            Assert.fail();
        }
    }

    public void randomllySelectDoctype() {
        try {

            Random random = new Random();
            int randomNumber;
            randomNumber = random.nextInt(11) + 1;
            log.info("randomNumber" + randomNumber);
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            withAction().moveToElement(docType_filter_on_CreateNEWApprovalMatrix_Screen).click().build().perform();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            for (int i = 1; i < randomNumber; i++) {
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                withAction().sendKeys(Keys.ARROW_DOWN).build().perform();
            }
            withAction().sendKeys(Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error(" Unable to Select Select Doctype " + e);
            Assert.fail();
        }
    }

    public void randomllySelectLEIs() {
        try {

            Random random = new Random();
            int randomNumber;
            randomNumber = random.nextInt(11) + 1;
            log.info("randomNumber" + randomNumber);
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            withAction().moveToElement(LEI_filter_on_CreateNEWApprovalMatrix_Screen).click().build().perform();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            for (int i = 1; i < randomNumber; i++) {
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                withAction().sendKeys(Keys.ARROW_DOWN).build().perform();
            }
            withAction().sendKeys(Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error(" Unable to Select Select LEI's  " + e);
            Assert.fail();
        }
    }

    public void randomllySelectORGType() {
        try {

            Random random = new Random();
            int randomNumber;
            randomNumber = random.nextInt(11) + 1;
            log.info("randomNumber" + randomNumber);
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            withAction().moveToElement(orgType_filter_on_CreateNEWApprovalMatrix_Screen).click().build().perform();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            for (int i = 1; i < randomNumber; i++) {
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                withAction().sendKeys(Keys.ARROW_DOWN).build().perform();
            }
            withAction().sendKeys(Keys.RETURN).build().perform();
        } catch (Exception e) {
            log.error(" Unable to Select Select ORG Type  " + e);
            Assert.fail();
        }
    }
}
