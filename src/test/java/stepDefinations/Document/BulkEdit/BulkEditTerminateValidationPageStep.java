package stepDefinations.Document.BulkEdit;

import PageObjects.Documents.BulkEdit.BulkEditTerminatePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
public class BulkEditTerminateValidationPageStep extends PageObject {

    BulkEditTerminatePageObject bulkEditTerminatePageObject;

    @And("User selects Terminate from Bulk Action menu")
    public void user_selects_terminate_from_bulk_action_menu(){
        bulkEditTerminatePageObject.clickBulkEditTerminateAction();
    }

    @Then("User will select doc type for terminate")
    public void user_will_select_doc_type_for_terminate(DataTable table) {
        bulkEditTerminatePageObject.selectdoctypeAction(table);
    }
    @Then("User will select acting as LEIs for terminate")
    public void user_will_select_acting_as_leis_for_terminate(DataTable table) {
        bulkEditTerminatePageObject.selectActingAsAction(table);
    }

    @And("User will select approval group LEIs for terminate")
    public void user_will_select_approval_group_for_terminate(DataTable table) {
        bulkEditTerminatePageObject.selectApprovalGroupAction(table);
    }

    @Then("User selects all documents that needs to be terminated")
    public void user_selects_all_documents_that_needs_to_be_terminated(){
        bulkEditTerminatePageObject.selectBulkTerminateDocuments();
    }
    @And("User clicks on Terminate button")
    public void user_clicks_on_terminate_button(){
        bulkEditTerminatePageObject.clickTerminateBtn();
    }
    @Then("User will be redirected to Lite users alert page")
    public void user_will_be_redirected_to_lite_users_alert_page(){
        bulkEditTerminatePageObject.liteUserPage();
    }
    @And("click on submit button")
    public void click_on_submit_button(){
        bulkEditTerminatePageObject.liteUser_submitPage();
    }

    @And("click on confirm button")
    public void click_on_confirm_button(){
        bulkEditTerminatePageObject.liteUser_confirmButton();
    }
}
