package stepDefinations.Document;

import PageObjects.Documents.DocumentCreateNewPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;
import java.util.List;

public class DocumentCreateNewPageStep extends PageObject {
    DocumentCreateNewPageObject documentCreateNewPageObject;
    DocumentPageObject documentPageObject;
    @Given("User is on Document Page")
    public void user_is_on_document_page() {
        withAction().pause(Duration.ofSeconds(10)).build().perform();
        documentPageObject.clickMenuButton();
        documentPageObject.clickDocumentTab();
    }
    @Then("User clicks on Create New Document")
    public void user_clicks_on_create_new_document() {
        documentCreateNewPageObject.clickNewDocument();
    }
    @Then("User select document type,acting as")
    public void user_select_document_typeacting_as(DataTable table) {
        documentCreateNewPageObject.user_select_document_type(table);
        documentCreateNewPageObject.user_select_acting_as(table);
    }
    @When("User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2")
    public void user_select_parties_as_prime_broker1_client1_prime_broker2_and_client2(DataTable table) {
        documentCreateNewPageObject.clickSelectPartiesAsPB1(table);
        documentCreateNewPageObject.randomEnterClient1();
        documentCreateNewPageObject.randomEnterPrimeBroker2();
        documentCreateNewPageObject.randomEnterClient2();
//        documentCreateNewPageObject.clickSelectPartiesAsClient1(table);
//        documentCreateNewPageObject.clickSelectPartiesAsPB2(table);
//        documentCreateNewPageObject.clickSelectPartiesAsClient2(table);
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
    public void user_enters_terms_in_legal_terms(DataTable table) {
        documentCreateNewPageObject.clickSelectLegalTerms(table);
    }
    @Then("User add Auth line in Auth Scope")
    public void user_add_auth_line_in_auth_scope() {
        documentCreateNewPageObject.clickSelectAuthScope();
    }
    @Then("User will select Auth Product Group")
    public void user_will_select_auth_product_group(DataTable table) {
        documentCreateNewPageObject.clickSelectAuthProductGroup(table);
    }
    @Then("User will add Currencies")
    public void user_will_add_currencies(DataTable table) {
        documentCreateNewPageObject.clickSelectCurrenciesGroup(table);
    }
    @Then("User will input Auth Tenor value")
    public void user_will_input_auth_tenor_value(DataTable table) {
        documentCreateNewPageObject.clickSelectAuthTenorvalue(table);
    }
    @Then("User will select tenor in Auth Tenor")
    public void user_select_tenor_in_auth_tenor(DataTable table) {
        documentCreateNewPageObject.clickSelectAuthTenor(table);
    }
    @Then("User will click on Add Auth Line and click Next")
    public void user_will_click_on_add_auth_line_and_click_next() {
        documentCreateNewPageObject.clickAuthLineandNext();
    }
    @Then("User select limits in Limit Scope")
    public void user_select_limits_in_limit_scope() {
        documentCreateNewPageObject.clickSelectLimitScope();
    }
    @Then("User will input Calculation Type")
    public void user_will_input_calculation_type(DataTable table) {
        documentCreateNewPageObject.clickSelectCalculationType(table);
    }
    @Then("User will input Limit Value")
    public void user_will_input_limit_value(DataTable table) {
        documentCreateNewPageObject.clickSelectLimitValue(table);
    }
    @Then("User will input Netting Type")
    public void user_will_input_netting_type(DataTable table) {
        documentCreateNewPageObject.clickSelectNettingType(table);
    }
    @Then("User will input Delta")
    public void user_will_input_delta(DataTable table) {
        documentCreateNewPageObject.clickSelectDelta(table);
    }
    @Then("User will input Product family")
    public void user_will_input_product_family(DataTable table) {
        documentCreateNewPageObject.clickSelectProductFamily(table);
    }
    @Then("User will input Exclude CLS from calculation")
    public void user_will_input_exclude_cls_from_calculation(DataTable table) {
        documentCreateNewPageObject.clickSelectExcludeCLS(table);
    }
    @Then("User Final Preview & Submit the Document")
    public void user_final_preview_submit_the_document() {
        documentCreateNewPageObject.clickPreviewAndSubmit();
    }

// Started from hare


    @When("Verify Document templates dropdown")
    public void verify_document_templates_dropdown()
    {
        documentCreateNewPageObject.templatesDropdown();
        Assert.assertTrue( documentCreateNewPageObject.getSelect_temp_dropdown().isVisible());
    }

    @When("Verify user is able to select Templates")
    public void verify_user_is_able_to_select_templates(DataTable table)
    {
        documentCreateNewPageObject.SelectTemplates(table);
    }

    @When("Verify user is able to see Template Preview")
    public void verify_user_is_able_to_see_template_preview()
    {
        documentCreateNewPageObject.verify_temp_preview();
        Assert.assertTrue(documentCreateNewPageObject.getTemp_preview().isVisible());
    }

    @When("Verify ApprovalWorkflow , Enforcement Rule , Legal Term Text and dropdown button are visible of templates")
    public void verify_approval_workflow_enforcement_rule_legal_term_text_and_dropdown_button_are_visible_of_templates()
    {
        Assert.assertTrue(documentCreateNewPageObject.getApproval_workflow().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getEnforcement_rule().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getLegal_term().isVisible());


    }

    @When("verify prefilled data")
    public void verify_prefilled_data() {
        documentCreateNewPageObject.verify_prefilled_data();
    }

    @Then("Verify user is on Edit Document page")
    public void verify_user_is_on_edit_document_page()
    {
        Assert.assertTrue(documentCreateNewPageObject.getEdit_document().isVisible());
    }

    @Then("Verify user able to add currency")
    public void verify_user_able_to_add_currency(List<String> selectcurrencyList)
    {
        documentCreateNewPageObject.Validate_Add_currency_from_AuthScope(selectcurrencyList);

    }
    @Then("Verify user able to remove currency")
    public void verify_user_able_to_remove_currency(List<String> remove_currencyList)
    {
        documentCreateNewPageObject.Validate_Remove_currency_from_AuthScope(remove_currencyList);

    }


}