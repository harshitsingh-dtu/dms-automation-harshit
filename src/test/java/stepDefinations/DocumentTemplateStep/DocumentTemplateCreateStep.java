package stepDefinations.DocumentTemplateStep;

import PageObjects.Document.DocumentPageObject;
import PageObjects.Document.DocumentTemplateCreatePageObject;
import PageObjects.Document.DocumentTemplatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class DocumentTemplateCreateStep extends PageObject {
    DocumentPageObject documentPageObject;
    DocumentTemplatePageObject documentTemplatePageObject;
    DocumentTemplateCreatePageObject documentTemplateCreatePageObject;
    @Given("^User has logged in$")
    public void user_has_logged_in() throws Throwable {
    }

    @Then("^User will go to Document template screen$")
    public void user_will_go_to_document_template_screen() throws Throwable {
        documentPageObject.clickMenuButton();
        documentTemplatePageObject.clickDocumentTemplateTab();
    }

    @And("^User will be redirected to create screen after clicking create New template button$")
    public void user_will_be_redirected_to_create_screen_after_clicking_create_new_template_button() throws Throwable {
        documentTemplateCreatePageObject.clickCreatebtn();
        documentTemplateCreatePageObject.checkifOnCreateTemplatescreen();
    }
    @Then("^User will be able to see all the elements on the create new template screen$")
    public void user_will_be_able_to_see_all_the_elements_on_the_create_new_template_screen() throws Throwable {
       documentTemplateCreatePageObject.checkAllelementsOnCreateScreen();
    }
    @And("^User is able to type into the fields$")
    public void user_is_able_to_type_into_the_fields() throws Throwable {
        documentTemplateCreatePageObject.typeIntoFields();
    }
    @And("^User will click next and gets redirected to other create screen$")
    public void user_will_click_next_and_gets_redirected_to_other_create_screen() throws Throwable {
        documentTemplateCreatePageObject.clickTemplateNextbtn();
    }
    @When("^User will click on the Approval Workflow tab$")
    public void user_will_click_on_the_approval_workflow_tab() throws Throwable {
        documentTemplateCreatePageObject.clickApprovalWorkflow_btn();
    }
    @Then("^User will use drag and drop option required for approval sequence and click next$")
    public void user_will_use_drag_and_drop_option_required_for_approval_sequence_and_click_next() throws Throwable {
        documentTemplateCreatePageObject.selectApprovalWorkflow();
    }
    @When("^User will click on the enforcement rules tab$")
    public void user_will_click_on_the_enforcement_rules_tab() throws Throwable {
        documentTemplateCreatePageObject.clickEnforcementRules_btn();
    }
    @And("^User will fill the required enforcement rules and click next$")
    public void user_will_fill_the_required_enforcement_rules_and_click_next() throws Throwable {
        documentTemplateCreatePageObject.typeinto_fornewdocument();
        documentTemplateCreatePageObject.typeinto_forammendment();
        documentTemplateCreatePageObject.typeinto_fortermination();
        documentTemplateCreatePageObject.clickNext_btn();
    }
    @And("^User will fill the required legal terms$")
    public void user_will_fill_the_required_legal_terms() throws Throwable {
        documentTemplateCreatePageObject.typeintoLegalTerms();
    }
    @And("^Click submit for document template$")
    public void click_submit_for_document_template() throws Throwable {
        documentTemplateCreatePageObject.clickSubmit_btn();
    }
}
