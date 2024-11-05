package stepDefinations.DocumentFramework;

import PageObjects.DocumentFrameworkPageObject.DocumentFrameworkPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.List;

public class DocumentFrameworkCreateNewStep extends PageObject {
    DocumentFrameworkPageObject DocumentFrameworkPageObject;
    DocumentPageObject DocumentPageObject;

    @Given("User is on Document Framework Page")
    public void user_is_on_document_Framework_page() {
        withAction().pause(Duration.ofSeconds(10)).build().perform();
        DocumentPageObject.clickMenuButton();
        DocumentFrameworkPageObject.getDocument_tab().click();
        DocumentFrameworkPageObject.getDocument_Framework_tab().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DocumentFrameworkPageObject.getDocument_Framework_Page().isDisplayed());
    }
    @And("Click on create New Document Framework button")
    public void click_on_create_new_document_framework(){
        DocumentFrameworkPageObject.getCreate_New_DF().click();
    }
    @And("user will select Column Values on Document Framework screen")
    public void user_will_select_LEIsfor_the_filter(DataTable table){
        DocumentFrameworkPageObject.filterAndSelectColumnValues_DF(table);
    }
    @Then("User validates the Document Framework status as approved")
    public void user_refresh_and_Validate() {
        DocumentFrameworkPageObject.refresh_and_validateStatus();
    }
    @Then("^User will use drag and drop PB1 to approval Seq 1 in DF$")
    public void user_will_use_drag_and_drop_option_required_for_approval_sequence_and_click_next() {
        DocumentFrameworkPageObject.selectApprovalWorkflowPB1toSeq1();
    }
    @Then("^User will use drag and drop PB1 to approval Seq 2 in DF$")
    public void drag_PB1_to_seq2() {
        DocumentFrameworkPageObject.selectApprovalWorkflowPB1ToSeq2();
    }
    @Then("^User validates the rejection reason pop-up$")
    public void reject_window() {
        Assert.assertTrue(DocumentFrameworkPageObject.getRejectionHeader().waitUntilVisible().isVisible());
    }
    @Then("^User clicks on Reject button and validates the DF screen$")
    public void reject_button_click() {
        Assert.assertTrue(DocumentFrameworkPageObject.getRejectionHeader().waitUntilVisible().isVisible());
        DocumentFrameworkPageObject.getRejectButton().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertFalse(DocumentFrameworkPageObject.getRejectionHeader().isVisible());
        Assert.assertTrue(DocumentFrameworkPageObject.getDocument_Framework_Page().isVisible());
    }
    @Then("^User enters the Rejection reason$")
    public void EnterRejectionReason(DataTable table) {
        DocumentFrameworkPageObject.enterRejectionReason(table);
    }
    @And("User will Select Acting As to Edit Enforced Document")
    public void User_will_Select_Acting_As_to_Edit_Enforced_Document(DataTable table){
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(DocumentFrameworkPageObject.getActingAs_Input_ONEDIT_POPUP().isVisible());
        DocumentFrameworkPageObject.actingAs_Edit_pop_Up(table);

    }
    @And("User validates the Rejection reason in the preview on DF listing screen")
    public void validate_preview_in_DF_listing_screen(){
        Assert.assertTrue(DocumentFrameworkPageObject.getDF_on_listingScreen().isVisible());
        Assert.assertTrue(DocumentFrameworkPageObject.validateRejectionReasonInDFPreview());
    }
    @And("User validates that NO Rejection reason is displayed in the preview")
    public void No_Rejection_Reason_in_preview(){
        Assert.assertTrue(DocumentFrameworkPageObject.getDF_on_listingScreen().isVisible());
        Assert.assertFalse(DocumentFrameworkPageObject.NoRejectionReasonInDFPreview());
    }
    @And("Validate the LifeCycle status of DF")
    public void LifeCycleStatus(DataTable table){
        Assert.assertTrue(DocumentFrameworkPageObject.LifeCycleStatus(table));
    }
    @And("validate the document type value as DN")
    public void documentType_DN(){
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        Assert.assertTrue(DocumentFrameworkPageObject.getDocument_type_DN().waitUntilVisible().isVisible());
    }

}