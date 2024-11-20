package stepDefinations.Document;

import PageObjects.Documents.DocumentCreateNewPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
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
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        documentCreateNewPageObject.clickNewDocument();
    }
    @Then("User clicks on edit icon")
    public void user_click_on_edit_icon() {
        documentCreateNewPageObject.clickEditDocument();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }
    @And("Search for document version ID")
    public void Search_for_document_version_ID(DataTable table){
        documentCreateNewPageObject.search_document_using_version_id(table);
    }

    @Then("User validates the document version ID on Edit screen")
    public void user_validates_document_version_ID(List<String> docVersionID) {
        Assert.assertTrue(documentCreateNewPageObject.getDocVersionID_Edit().getText().contains(docVersionID.get(1)));
    }

    @Then("User validates document type on Edit screen")
    public void user_validates_document_Type(List<String> docVersionID) {
        Assert.assertTrue(documentCreateNewPageObject.getDocType_Edit().getText().contains(docVersionID.get(1)));
    }

    @Then("User validates allowed currency on edit screen")
    public void user_validates_allowedCurrency(List<String> docVersionID) {
        Assert.assertTrue(documentCreateNewPageObject.getAllowedCurrency().getText().contains(docVersionID.get(1)));
    }
    @Then("User validates the PB,EB and Client on edit screen")
    public void user_validates_PB_EB_Client(DataTable table) {
        Assert.assertTrue(documentCreateNewPageObject.validate_PB_EB_Client(table));
    }
    @Then("User validates the tabs on edit screen")
    public void user_validates_all_Tabs() {
        Assert.assertTrue(documentCreateNewPageObject.getApprovalWorkflow_btn().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getApprovalEnforcement_btn().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getDocumentTerms().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getGeneralTerms().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getAuthScope_tab().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getLimitScope_tab().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getUspRiderTab().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getPreviewAndSubmit_tab().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getCancel_btn().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSaveAsDraft_btn().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getNext_btn().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getResetCurrentChanges_btn().isVisible());
    }

    @Then("User validates the enforcement screen")
    public void user_validates_enforcement_screen() {
        Assert.assertTrue(documentCreateNewPageObject.getEnforcenew().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getEnforceammendment().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getEnforcetermination().isVisible());
    }
    @And("Set the ENFORCEMENT RULES")
    public void setTheENFORCEMENT_RULES(DataTable table)
    {
        documentCreateNewPageObject.Enforcement_rule(table);
    }
    @And("User validates Document terms screen")
    public void Validate_Document_screen()
    {
        withAction().pause(Duration.ofSeconds(8)).build().perform();
        Assert.assertTrue(documentCreateNewPageObject.getTextboxDocumentTerms().isVisible());
    }
    @And("User will be able to See all the Information like all dropdowns and buttons")
    public void user_will_be_able_to_see_all_the_information_like_all_dropdowns_and_buttons() {
        Assert.assertTrue(documentCreateNewPageObject.getCalculationtype_dropdown().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getNettingType_dropdown().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getExcludeCLSfromcalculation_dropdown().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getDelta_dropdown().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getLimitvalue_dropdown().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getAddlimit_button().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSelectproductfamily_filter().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getNolimitscopedefine_text().isVisible());
    }

    @Then("User select document type,acting as")
    public void user_select_document_typeacting_as(DataTable table) {
        documentCreateNewPageObject.user_select_document_type(table);
        documentCreateNewPageObject.user_select_acting_as(table);
    }
    @Then("User validates document type")
    public void user_validate_doc_type() {
        Assert.assertTrue(documentCreateNewPageObject.getDocTypeValue_4way().isDisplayed());
    }
    @Then("User validates the document version ID")
    public void user_validate_docVersionID(List<String> docVersionID) {
        Assert.assertTrue(documentCreateNewPageObject.getDocVersionID().getText().contains(docVersionID.get(1)));
    }
    @Then("User validates the EB-1 Data")
    public void user_validate_EB_LEI(DataTable table) {
        Assert.assertTrue(documentCreateNewPageObject.checkEB1Data(table));
    }
    @Then("User validate the allowed currency")
    public void user_validate_allowedCurrency() {
        documentCreateNewPageObject.validateAllowedCurrency();
        Assert.assertTrue(documentCreateNewPageObject.getAllowedCurrencyFX().isDisplayed());
        Assert.assertTrue(documentCreateNewPageObject.getAllowedCurrencyBullion().isDisplayed());
    }
    @Then("User select acting as")
    public void user_select_acting_as(DataTable table) {
        documentCreateNewPageObject.user_select_acting_as(table);
    }
    @When("User select unique parties as Client1,PrimeBroker2")
    public void user_select_parties_as_prime_broker1_client1(DataTable table) {
        documentCreateNewPageObject.generateRandomPB1();
        documentCreateNewPageObject.clickSelectPartiesAsClient1(table);
        documentCreateNewPageObject.clickSelectPartiesAsPB2(table);
        documentCreateNewPageObject.generateRandomClient2();
    }
    @When("User validates the PB and Client")
    public void validate_PB_Client() {
        Assert.assertTrue(documentCreateNewPageObject.getSelectPB1().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSelectPB2().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSelectClient1().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSelectClient2().isVisible());
    }
    @When("User validates the PB,EB and Client")
    public void validatePB_EB_Client() {
        Assert.assertTrue(documentCreateNewPageObject.getSelectPB1().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSelectEB().isVisible());
        Assert.assertTrue(documentCreateNewPageObject.getSelectClient1().isVisible());
    }

    @When("User select the LEIs")
    public void user_select_LEIs(DataTable table) {
        documentCreateNewPageObject.selectLEI(table);
    }
    @When("User select parties as PrimeBroker1, Client1, PrimeBroker2 and Client2")
    public void user_select_parties_as_prime_broker1_client1_prime_broker2_and_client2(DataTable table) {
        documentCreateNewPageObject.clickSelectPartiesAsPB1(table);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        documentCreateNewPageObject.clickSelectPartiesAsClient1(table);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        documentCreateNewPageObject.clickSelectPartiesAsPB2(table);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        documentCreateNewPageObject.clickSelectPartiesAsClient2(table);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
    }
    @Then("User clicks on Next button")
    public void user_clicks_on_next_button() {
        documentCreateNewPageObject.clickNextbtn();
    }
    @Then("User clicks on Cancel button")
    public void user_clicks_on_cancel_button() {
        documentCreateNewPageObject.clickCancelbtn();
    }
    @Then("User select participants in Approval workflow")
    public void user_select_participants_in_approval_workflow() {
        documentCreateNewPageObject.clickSelectApprovalWorkflow();
    }
    @Then("User clicks on enforcement rules tab")
    public void User_clicks_on_enforcement_rules_tab_on_document_template_update_screen(){
        documentCreateNewPageObject.getEnforcementRuleTab_documentTemplateScreen().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        documentCreateNewPageObject.getRedirected_enforcementRuleTab().waitUntilVisible();
    }
    @Then("User select rules in Enforcement rule")
    public void user_select_rules_in_enforcement_rule() {
        documentCreateNewPageObject.clickSelectEnforcementRules();
    }

    @Then("User will select Auth Product Group")
    public void user_will_select_auth_product_group(DataTable table) {
        documentCreateNewPageObject.clickSelectAuthProductGroup(table);
    }
    @Then("User will add Currencies")
    public void user_will_add_currencies(DataTable table) {
        documentCreateNewPageObject.clickSelectCurrenciesGroup(table);
    }
    @Then("User adds Currencies")
    public void user_add_currencies() {
        documentCreateNewPageObject.clickonCurrencies();
    }
    @Then("User adds bullion Currencies")
    public void user_add_Bullion_currencies() {
        documentCreateNewPageObject.getAuthCurrencies().waitUntilVisible().click();
        documentCreateNewPageObject.getAdd_XAG().click();
        documentCreateNewPageObject.getSubmit_btn().click();
    }
    @Then("User adds bullion Currencies-pair")
    public void user_add_Bullion_currencies_pair() {
        documentCreateNewPageObject.getAuthCurrencies().waitUntilVisible().click();
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        documentCreateNewPageObject.getCurrenciesPair().click();
        documentCreateNewPageObject.getAdd_EUR_XAU().click();
        documentCreateNewPageObject.getSubmit_btn().click();
    }

    @Then("User will input Auth Tenor value")
    public void user_will_input_auth_tenor_value(DataTable table) {
        documentCreateNewPageObject.clickSelectAuthTenorvalue(table);
    }
    @Then("User clicks on Auth Scope Tab")
    public void user_click_on_Auth_Scope() {
        documentCreateNewPageObject.clickOnAuthScopeTab();
    }
    @Then("User validate Non-Zero Value notification is displayed")
    public void user_Non_Zero_Validation() {
        Assert.assertTrue(documentCreateNewPageObject.getNon_ZeroValidation().isDisplayed());
    }
    @Then("User validates No Auth Lines are there")
    public void no_authLines_exists() {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(documentCreateNewPageObject.getNo_Auth_lines().isDisplayed());
    }

    @Then("User deletes the Auth lines created")
    public void user_Deleted_AuthLines() {
        documentCreateNewPageObject.deleteAuthLines();
    }
    @Then("User clicks on copy icon for auth scope")
    public void user_copy_AuthLines() {
        documentCreateNewPageObject.getCopy_AuthLine().waitUntilVisible().click();
    }
    @Then("User clicks on Reset Current Changes button")
    public void click_on_Reset_Current_Changes() {
        documentCreateNewPageObject.getReset_Current_Changes().waitUntilVisible().click();
    }
    @Then("User clicks on Auth Scope Tab in Final Preview")
    public void user_click_on_Auth_Scope_inPReview() {
        documentCreateNewPageObject.getAuthScope_InPreview().waitUntilVisible().click();
    }

    @Then("User clicks on Expand Icon")
    public void user_click_Expand_Icon() {
        documentCreateNewPageObject.clickOnExpandIcon();
    }
    @Then("User clicks on one Expand Icon and validates it")
    public void user_click_one_Expand_Icon() {
        documentCreateNewPageObject.clickOnOneExpandIcon();
    }
    @Then("User will select tenor in Auth Tenor")
    public void user_select_tenor_in_auth_tenor(DataTable table) {
        documentCreateNewPageObject.clickSelectAuthTenor(table);
    }
    @Then("User will click on Add Auth Line and click Next")
    public void user_will_click_on_add_auth_line_and_click_next() {
        documentCreateNewPageObject.clickAuthLineandNext();
    }
    @Then("User clicks on Add Auth Line")
    public void user_clicks_on_add_auth_line() {
        documentCreateNewPageObject.clickAuthLine();
    }
    @Then("User clicks on edit icon in Auth line")
    public void user_click_on_edit_Auth_line() {
        Assert.assertTrue(documentCreateNewPageObject.getEdit_In_Auth_Line().isVisible());
        documentCreateNewPageObject.getEdit_In_Auth_Line().click();
    }

    @Then("User validates Auth Scope data")
    public void user_validate_AuthScope() {
        documentCreateNewPageObject.validateAuthScope();
    }
    @Then("User validates Auth Scope is visible")
    public void user_validate_AuthScope_isVisible() {
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(documentCreateNewPageObject.getAuthCurrencies().isVisible());
    }

    @Then("User validates Limit Scope is visible")
    public void user_Validates_LimitScope() {
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(documentCreateNewPageObject.getCalculationType_tab().isVisible());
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
    @Then("User refreshes the browser")
    public void RefreshBrowser(){
        getDriver().navigate().refresh();
        withAction().pause(Duration.ofSeconds(8)).build().perform();
    }

    @Then("User clicks on Preview & Submit tab")
    public void user_clicks_on_preview_submit_tab() {
        documentCreateNewPageObject.clickPreviewAndSubmitTab();
    }

    @Then("User clicks on Limit Scope")
    public void user_clicks_on_Limit_Scope() {
        documentCreateNewPageObject.clickLimitScope();
    }

    @Then("User validates the Copy icon and clicks on it")
    public void user_validates_and_clicks_on_Copy_icon() {
        documentCreateNewPageObject.clickCopyIcon();
    }

    @Then("User clicks on Discard button")
    public void user_clicks_on_Discard() {
        documentCreateNewPageObject.getDiscard_btn().click();
    }
    @Then("user validates copy icon should not be there")
    public void user_validates_no_copy_icon() {
        documentCreateNewPageObject.noCopyIcon();
    }
    @Then("User validates participants in Approval workflow in copied document")
    public void user_validates_participants_in_approval_workflow() {
        Assert.assertTrue(documentCreateNewPageObject.validateApprovalWorkflowForCopiedDocument());
        documentCreateNewPageObject.clickNextbtn();
    }
    @Then("User validates participants in Limit Scope")
    public void user_validates_participants_in_Limit_workflow() {
        documentCreateNewPageObject.validateLimitScope();
        documentCreateNewPageObject.clickNextbtn();
    }
    @Then("User validate the \"Notification recipient email ID\" text")
    public void user_validates_Notification_Email_text() {
        documentCreateNewPageObject.validateEmailText();
    }
    @Then("User waits for some time, refreshes the page and validates the status")
    public void user_refresh_and_Validate() {
        documentCreateNewPageObject.refresh_and_validate();
    }
    @Then("User validates the document status")
    public void user_Validate_Document_status(List<String> docStatus) {
        documentCreateNewPageObject.validate_document_status();
        Assert.assertEquals(docStatus.get(1).toLowerCase(),documentCreateNewPageObject.getStatus().getText().toLowerCase());
    }
    @Then("User approves the document")
    public void user_approves_document() {
        documentCreateNewPageObject.approveDocument();
    }

    @Then("User will click on Submit Button")
    public void submitButton() {
        documentCreateNewPageObject.getSubmit_btn().waitUntilVisible().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
    }
    @Then("User clicks on Terminate button")
    public void terminateButton() {
        documentCreateNewPageObject.getTerminate_btn().waitUntilVisible().click();
        withAction().pause(Duration.ofSeconds(1)).build().perform();
    }
    @And("Click on Yes button of popup")
    public void clickOnYesButtonOfPopup()
    {
        Assert.assertTrue(documentCreateNewPageObject.getPopup_Yes_btn().isVisible());
        documentCreateNewPageObject.getPopup_Yes_btn().click();
        withAction().pause(Duration.ofSeconds(7)).build().perform();
    }
    @And("User validates the notification for Document Termination")
    public void document_terminated_notification()
    {
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        Assert.assertTrue(documentCreateNewPageObject.getDoc_terminated_Notification().isVisible());
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }

    @Then("User select the approval group")
    public void user_select_approval_group() {
        documentCreateNewPageObject.approvalGroupSelect();
    }
    @Then("Verify renaming of Legal term to document terms")
    public void Verify_renaming_of_Legal_term_to_document_terms() {
        documentCreateNewPageObject.CheckDocumentTerms();
    }
    @Then("Verify renaming of Legal term to document terms in document comparison")
    public void Verify_renaming_to_document_terms_comparison() {
        documentCreateNewPageObject.CheckDocumentTermsComparison();
    }
    @When("User on Final Preview & Submit tab of Document")
    public void user_on_final_preview_submit_tab_of_document() {
        documentCreateNewPageObject.PreviewAndSubmit();
    }
    @Then("Verify renaming of Legal term to document terms on final submit & preview")
    public void Verify_renaming_of_Legal_term_to_document_terms_on_final_submit_and_preview() {
        documentCreateNewPageObject.CheckDocumentTermsTab();
    }
// Started from hare


    @When("User clicks on document terms tab")
    public void documentTerms()
    {
        documentCreateNewPageObject.getDocumentTerms().waitUntilClickable();
        documentCreateNewPageObject.getDocumentTerms().click();
        withAction().pause(Duration.ofSeconds(8)).build().perform();
    }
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
    @When("User select unique parties as Client1,PrimeBroker1")
    public void user_select_parties_as_PB1_client1(DataTable table) {
        documentCreateNewPageObject.clickSelectPartiesAsPB1(table);
        documentCreateNewPageObject.clickSelectPartiesAsClient1(table);
        documentCreateNewPageObject.generateRandomPB2();
        documentCreateNewPageObject.generateRandomClient2();
    }
    @Then("User validates document Copied successfully pop-up")
    public void verify_Document_Created_popUp()
    {
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        Assert.assertTrue(documentCreateNewPageObject.getDocCreatedSuccessfully().isDisplayed());
    }
    @When("user will select value for Document Status filter value")
    public void user_select_document_filter(DataTable table) {
        documentCreateNewPageObject.selectDocumentStatus(table);
    }
    @When("Verify that No Terminate button is visible")
    public void Verify_No_Terminate_Button() {
        Assert.assertFalse(documentCreateNewPageObject.getTerminate_btn().isVisible());
    }
    @When("User validates the BullionTrade and Volatility Swap in Preview")
    public void Verify_Bullion_And_Volatility() {
        Assert.assertTrue(documentCreateNewPageObject.getVolatilitySwap_inPreview().getText().contains("Volatility Swap"));
        Assert.assertTrue(documentCreateNewPageObject.getBullionExotic_inPreview().getText().contains("Volatility Swap"));
        Assert.assertTrue(documentCreateNewPageObject.getBullionVanilla_inPreview().getText().contains("Volatility Swap"));
    }
    @When("User validates the BullionTrade and Volatility Swap in view as PDF")
    public void BullionTradeAndVolatilitySwapInPDF() {
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView(true);", documentCreateNewPageObject.getVolatilitySwap_inPreview());
        Verify_Bullion_And_Volatility();
    }

    @When("User clicks on view as PDF button")
    public void Click_view_as_pdf() {
        documentCreateNewPageObject.getViewAsPDF_btn().waitUntilVisible().click();
    }
    @When("User validates the DN document on listing screen")
    public void ValidateDocument() {
        Assert.assertTrue(documentCreateNewPageObject.getDN_doc_Listing_screen().isVisible());
    }

}