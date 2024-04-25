package PageObjects.DMS_PHASE2PageObject;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.Random;

@Slf4j
@Data

public class DMS_2201PageObject extends PageObject {

    @FindBy(xpath="//button[text()='USP rider']")
    private WebElementFacade USPRider_tab;

    @FindBy(xpath="//button[text()='Create New']")
    private WebElementFacade createNewUSP_button;

    @FindBy(xpath="//input[@type='checkbox']")
    private WebElementFacade USPId_checkbox;

    @FindBy(xpath = "//button[text()='Next']")
    private WebElementFacade next_button;

    @FindBy(xpath="//button[text()='USP Rider']")
    private WebElementFacade USPRiderTab_previewSubmit;

    @FindBy(xpath = "//div[text()='Final Preview']")
    private WebElementFacade finalPreview_text;

    @FindBy(xpath = "//div[text()='Edit Document']")
    private WebElementFacade editDocumentText;

    @FindBy(xpath = "//button[text()='Limit scope']")
    private WebElementFacade limitScopeTab;

    @FindBy(xpath = "//div[@class='alert-msg']")
    private WebElementFacade alertPopup;

    @FindBy(xpath = "//button[text()='Yes']")
    private WebElementFacade alertPopup_YesBtn;

    @FindBy(xpath = "//div[text()='Prime Broker']//following-sibling::strong")
    private WebElementFacade primeBrokerName_UspPreviewSubmit;

    @FindBy(xpath = "//div[text()='Client']//following-sibling::strong")
    private WebElementFacade clientName_UspPreviewSubmit;

    @FindBy(xpath = "//strong[text()='PB Contact']/following-sibling::div")
    private WebElementFacade pbContactText_UspPreviewSubmit;

    @FindBy(xpath = "//strong[text()='Word clause (Standard) ']/following-sibling::div")
    private WebElementFacade wordClauseText_UspPreviewSubmit;

    @FindBy(xpath = "//div[@class='fund-leis']//div")
    private WebElementFacade fundLEIName_UspPreviewSubmit;

    @FindBy(xpath = "//button[text()='View as PDF']")
    private WebElementFacade viewAsPDFButton_PreviewSubmitScreen;

    @FindBy(xpath = "//li[text()='USP Rider']")
    private WebElementFacade uspRiderText_ViewAsPDFScreen;

    @FindBy(xpath = "//div[@class='usp-selection-div']//strong")
    private WebElementFacade uspRiderId_ViewAsPDFScreen;

    public void validateInfo_BothUSPRiderTab(){
        try{
            String PrimeBrokerName_UspPreviewSubmit  = primeBrokerName_UspPreviewSubmit.getText().trim();
            String ClientName_UspPreviewSubmit  = clientName_UspPreviewSubmit.getText().trim();
            String PBContactText_UspPreviewSubmit  = pbContactText_UspPreviewSubmit.getText().trim();
            String WordClauseText_UspPreviewSubmit  = wordClauseText_UspPreviewSubmit.getText().trim();
            String FundLEIName_UspPreviewSubmit  = fundLEIName_UspPreviewSubmit.getText().trim();
            withAction().moveToElement(USPRider_tab).click().build().perform();
            withAction().pause(Duration.ofSeconds(4)).build().perform();
            String PrimeBrokerName_UspRiderTab  = primeBrokerName_UspPreviewSubmit.getText().trim();
            String ClientName_UspRiderTab  = clientName_UspPreviewSubmit.getText().trim();
            String PBContactText_UspRiderTab  = pbContactText_UspPreviewSubmit.getText().trim();
            String WordClauseText_UspRiderTab  = wordClauseText_UspPreviewSubmit.getText().trim();
            String FundLEIName_UspRiderTab  = fundLEIName_UspPreviewSubmit.getText().trim();
            if (PrimeBrokerName_UspPreviewSubmit.equalsIgnoreCase(PrimeBrokerName_UspRiderTab) && ClientName_UspPreviewSubmit.equalsIgnoreCase(ClientName_UspRiderTab) && PBContactText_UspPreviewSubmit.equalsIgnoreCase(PBContactText_UspRiderTab) && WordClauseText_UspPreviewSubmit.equalsIgnoreCase(WordClauseText_UspRiderTab) && FundLEIName_UspPreviewSubmit.equalsIgnoreCase(FundLEIName_UspRiderTab)){
                log.info("All the fields for both USP Rider tab is matched");
            }
            else {
                log.info("All the fields for both USP Rider tab is not matched");
                Assert.fail();
            }
        }
        catch (Exception e){
            log.error("All the fields for both USP Rider tab is not matched");
            Assert.fail();
        }
    }

}
