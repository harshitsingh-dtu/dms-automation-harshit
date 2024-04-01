package stepDefinations.DMS_PHASE2.AddGeneralTermsAndFunds;

import PageObjects.DMS_PHASE2.AddGeneralTermsAndFunds.AddGeneralTermsAndFundsPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.junit.Assert;
import org.openqa.selenium.JavascriptExecutor;

import java.time.Duration;
import java.util.List;

@Slf4j
@Data

public class AddGeneralTermsAndFundsStep extends PageObject {

    AddGeneralTermsAndFundsPageObject addGeneralTermsAndFundsPageObject;


    @And("Click on document version ID under document version column")
    public void Click_on_document_version_ID_under_document_version_column(){
        addGeneralTermsAndFundsPageObject.getDocumentVersionID_link().waitUntilVisible();
        addGeneralTermsAndFundsPageObject.getDocumentVersionID_link().click();
        withAction().pause(Duration.ofSeconds(12)).build().perform();
    }
    @Then("User should be able to see General terms fields and corresponding information in the Document preview")
    public void User_should_be_able_to_see_General_terms_fields_and_corresponding_information_in_the_Document_preview(){
        addGeneralTermsAndFundsPageObject.checkInfo_GeneralTerms();
    }
    @Then("User will scroll to appendix section of PDF and able to see funds")
    public void User_will_scroll_to_appendix_section_of_PDF_and_able_to_see_funds(){
        JavascriptExecutor jsExecutor = (JavascriptExecutor) getDriver();
        jsExecutor.executeScript("arguments[0].scrollIntoView(true);",addGeneralTermsAndFundsPageObject.getAppendix_section());
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(addGeneralTermsAndFundsPageObject.getAppendix_section().isVisible());
        Assert.assertTrue(addGeneralTermsAndFundsPageObject.getFunds_text().isVisible());
        addGeneralTermsAndFundsPageObject.viewFundDetails();
    }
    @And("User will select Acting As on popup screen")
    public void User_will_select_Acting_As_on_popup_screen(){
        addGeneralTermsAndFundsPageObject.popup_actingAs();
    }
    @When("User will click on preview and submit tab")
    public void User_will_click_on_preview_and_submit_tab(){
        addGeneralTermsAndFundsPageObject.getPreviewAndSubmit_tab().waitUntilVisible();
        addGeneralTermsAndFundsPageObject.getPreviewAndSubmit_tab().click();
        withAction().pause(Duration.ofSeconds(8)).build().perform();
        Assert.assertTrue(addGeneralTermsAndFundsPageObject.getFinalPreview().isVisible());
    }
    @And("Click on view as PDF button")
    public void Click_on_view_as_PDF_button(){
        addGeneralTermsAndFundsPageObject.getViewAsPDF_btn().waitUntilVisible();
        addGeneralTermsAndFundsPageObject.getViewAsPDF_btn().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }
    @And("User will enter general terms details")
    public void User_will_enter_general_terms_details(DataTable table){
        addGeneralTermsAndFundsPageObject.enterAddress(table);
        addGeneralTermsAndFundsPageObject.enterContact(table);
        addGeneralTermsAndFundsPageObject.selectActingOffice();
        addGeneralTermsAndFundsPageObject.selectRelationship();
        addGeneralTermsAndFundsPageObject.selectSpecifiedOffice();
        addGeneralTermsAndFundsPageObject.enterNotes(table);
        addGeneralTermsAndFundsPageObject.getNextButton().waitUntilClickable();
        addGeneralTermsAndFundsPageObject.getNextButton().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
    }
    @And("Click general terms tab on preview and submit screen")
    public void Click_general_terms_tab_on_preview_and_submit_screen(){
        addGeneralTermsAndFundsPageObject.getGeneralTerms_tab().waitUntilVisible();
        addGeneralTermsAndFundsPageObject.getGeneralTerms_tab().click();
        withAction().pause(Duration.ofSeconds(1)).build().perform();
    }
    @Then("User should be able to see General terms fields and corresponding information on preview and submit screen")
    public void User_should_be_able_to_see_General_terms_fields_and_corresponding_information_on_preview_and_submit_screen(){
        Assert.assertTrue(addGeneralTermsAndFundsPageObject.getGeneralTerms_info().isVisible());
        addGeneralTermsAndFundsPageObject.checkInfo_GeneralTerms_FinalPreview();
    }
    @And("User will be able to add funds for Client 1 if not added")
    public void User_will_be_able_to_add_funds_for_Client_1_if_not_added(DataTable table){
        addGeneralTermsAndFundsPageObject.addFunds_Client1(table);
    }
    @And("User will be able to add funds for Client 2 if not added")
    public void User_will_be_able_to_add_funds_for_Client_2_if_not_added(DataTable table){
        addGeneralTermsAndFundsPageObject.addFunds_Client2(table);
    }
    @And("User will click on Save As Draft and search document version ID")
    public void User_will_click_on_Save_As_Draft_and_search_document_version_ID(){
        addGeneralTermsAndFundsPageObject.searchDocument_VersionId();
    }
}
