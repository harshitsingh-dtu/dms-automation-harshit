package stepDefinations.Document;

import PageObjects.Documents.DocumentDeletePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;

public class DocumentDeletePageStep extends PageObject {
    DocumentDeletePageObject documentDeletePageObject;
    @Given("User will search the document to be deleted")
    public void user_will_search_the_document_to_be_deleted(DataTable table) {
        documentDeletePageObject.searchDocument(table);
    }
    @Then("User will be click on delete icon from action column for the document")
    public void user_will_be_click_on_delete_icon_from_action_column_for_the_document() {
        documentDeletePageObject.clickDeleteBtn();
    }
    @Then("User is able to verify the status of document after deleting")
    public void user_is_able_to_verify_the_status_of_document_after_deleting(DataTable table) {
//        documentDeletePageObject.searchDocument(table);
//        documentDeletePageObject.verifyDeletedDocument();
    }

}
