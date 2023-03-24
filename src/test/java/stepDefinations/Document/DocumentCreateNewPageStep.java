package stepDefinations.Document;

import PageObjects.Document.DocumentCreateNewPageObject;
import PageObjects.Document.DocumentPageObject;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class DocumentCreateNewPageStep extends PageObject {

    DocumentCreateNewPageObject documentCreateNewPageObject;
    DocumentPageObject documentPageObject;
    @Given("User is on Document Page")
    public void user_is_on_document_page() {
        documentPageObject.clickMenuButton();
        documentPageObject.clickDocumentTab();
    }
    @When("User clicks on Create New Document")
    public void user_clicks_on_create_new_document() {
        documentCreateNewPageObject.clickNewDocument();
    }
    @Then("User select (.*) document type")
    public void user_select_document_type(String DocumentType) {
        documentCreateNewPageObject.clickSelectDocType(DocumentType);
    }
    @Then("User select (.*) acting as")
    public void user_select_acting_as(String ActingAs) {
        documentCreateNewPageObject.clickSelectActingAs(ActingAs);
    }
    @Then("User select parties as Prime Broker & Clients")
    public void user_select_parties_as_prime_broker_and_clients() {
        documentCreateNewPageObject.clickSelectParties();
    }
    @Then("User clicks on Next button")
    public void user_clicks_on_next_button() {
        documentCreateNewPageObject.clickNextbtn();
    }
    @Then("User select participants in Approval workflow")
    public void user_select_participants_in_approval_workflow() {
        documentCreateNewPageObject.clickSelectApprovalWorkflow();
    }
    @Then("User select rules in Enforcement rule")
    public void user_select_rules_in_enforcement_rule() {
        documentCreateNewPageObject.clickSelectEnforcementRules();
    }
    @Then("User enters terms in Legal Terms")
    public void user_enters_terms_in_legal_terms() {
        documentCreateNewPageObject.clickSelectLegalTerms();
    }
    @Then("User add Auth line in Auth Scope")
    public void user_add_auth_line_in_auth_scope() {
        documentCreateNewPageObject.clickSelectAuthScope();
    }
    @Then("User select limits in Limit Scope")
    public void user_select_limits_in_limit_scope() {
        documentCreateNewPageObject.clickSelectLimitScope();
    }
    @Then("User Final Preview & Submit the Document")
    public void user_final_preview_submit_the_document() {
        documentCreateNewPageObject.clickPreviewAndSubmit();
    }
}