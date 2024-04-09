package stepDefinations.DMS_Phase2;

import PageObjects.DMS_Phase2.DMS1528DocumentTemplatePageObject;
import PageObjects.DMS_Phase2.DMS1571CreatenewDocumentfordoctypeDNPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;
import java.util.List;

public class DMS1571CreatenewDocumentforDoctypeDNStep extends PageObject{



    DMS1571CreatenewDocumentfordoctypeDNPageObject dms1571CreatenewDocumentfordoctypeDNPageObject;
    DMS1528DocumentTemplatePageObject  dms1528DocumentTemplatePageObject;

    @Then("User will click and enter the document type and be able to see the filtered item list")
    public void User_will_click_and_enter_the_document_type_and_be_able_to_see_the_filtered_item_list(List<String> doctype) {
        dms1571CreatenewDocumentfordoctypeDNPageObject.Filtereddoctype(doctype);
    }

    @When("User will click on +Create new document button and redirected to Create new document screen")
    public void User_will_click_on_Create_new_document_button_and_redirected_to_Create_new_document_screen(){
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getCreateNewDocument_Button().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getCreateNewDocument_Button().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getCreatenewdocument_text().isVisible());
    }

    @When("User will click on Request to Create new document button and redirected to Request to Create new document screen")
    public void User_will_click_on_Request_to_Create_new_document_button_and_redirected_to_Request_to_Create_new_document_screen(){
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getRequest_to_CreateNewDocument_button().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getRequest_to_CreateNewDocument_button().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getRequest_to_CreateNewDocument_text().isVisible());
    }

    @And("User will Enter input for Document type")
    public void user_will_enter_input_for_document_type(DataTable dataTable) {
        dms1571CreatenewDocumentfordoctypeDNPageObject.EnterDocType(dataTable);
    }

    @Then("user will enter input for Acting As and able to see filtered item list when Doc type is 4 way")
    public void user_will_enter_input_for_acting_as_and_able_to_see_filtered_item_list_when_doc_type_is_four_way(List<String> Actingas) {
        dms1571CreatenewDocumentfordoctypeDNPageObject.FilteredActingAS(Actingas);
    }

    @Then("user will enter input for Acting As and able to see filtered item list when Doc type is DN")
    public void user_will_enter_input_for_acting_as_and_able_to_see_filtered_item_list_when_doc_type_is_dn(List<String> Actingas) {
        dms1571CreatenewDocumentfordoctypeDNPageObject.FilteredActingAS(Actingas);
    }

    @And("User will Enter input for Acting As")
    public void User_will_Enter_input_for_Acting_As(DataTable dataTable){
        dms1571CreatenewDocumentfordoctypeDNPageObject.EnterActingas(dataTable);
    }
    @And("User will Select input for Acting As")
    public void User_will_Select_input_for_Acting_As(){
        dms1571CreatenewDocumentfordoctypeDNPageObject.EnterinpurforActingas();
    }

//    @Then("user is able to see Select parties section with PrimeBroker-1 and ExecutingBroker-1 and Client-1 filters")
//    public void user_is_able_to_see_Select_parties_section_with_PrimeBroker1_and_ExecutingBroker1_and_Client1_filters(){
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectparties_text().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getPrimeBroker1Filter().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getExecutingBroker1Filter().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getClient1Filter().isVisible());
//    }

    @And("User will select parties all required parties")
    public void User_will_select_parties_all_required_parties(DataTable dataTable){
        dms1571CreatenewDocumentfordoctypeDNPageObject.EnterPrimeBroker1(dataTable);
//        dms1571CreatenewDocumentfordoctypeDNPageObject.EnterExecutingBroker1(dataTable);
//        dms1571CreatenewDocumentfordoctypeDNPageObject.EnterClient1(dataTable);
        dms1571CreatenewDocumentfordoctypeDNPageObject.randomEnterExecutingBroker1();
        dms1571CreatenewDocumentfordoctypeDNPageObject.randomEnterClient1();
        dms1571CreatenewDocumentfordoctypeDNPageObject.randomEnterPrimeBroker2();
        dms1571CreatenewDocumentfordoctypeDNPageObject.randomEnterClient2();
    }

    @And("User will select document template from document template dropdown")
    public void User_will_select_document_template_from_document_template_dropdown(DataTable dataTable){
        dms1571CreatenewDocumentfordoctypeDNPageObject.Selectdocumenttemplate(dataTable);
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }

//    @And("User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data")
//    public void user_will_able_to_see_template_preview_for_approval_workflow_enforcement_rules_and_legal_terms_with_there_respective_data() {
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getTemplatepreview_text().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalworkflow().isVisible());
//        dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalworkflow().click();
//        withAction().pause(Duration.ofSeconds(3)).build().perform();
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumentactionstext().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalsequencecolumntext().isVisible());
//        dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalworkflow().click();
//        withAction().pause(Duration.ofSeconds(3)).build().perform();
//        dms1571CreatenewDocumentfordoctypeDNPageObject.getEnforcementrule().click();
//        withAction().pause(Duration.ofSeconds(3)).build().perform();
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getFornewdocumentenforcementcolumntext().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getForamendmentcolumntext().isVisible());
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getForterminationcolumntext().isVisible());
//        dms1571CreatenewDocumentfordoctypeDNPageObject.getEnforcementrule().click();
//        dms1571CreatenewDocumentfordoctypeDNPageObject.getLegalterm().click();
//        withAction().pause(Duration.ofSeconds(3)).build().perform();
//        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getParaforlegaltems().isVisible());
//        dms1571CreatenewDocumentfordoctypeDNPageObject.getLegalterm().click();
//    }
    @And("User will able to see Template preview for Approval workflow Enforcement rules and legal terms with there respective data")
    public void user_will_able_to_see_template_preview_for_approval_workflow_enforcement_rules_and_legal_terms_with_there_respective_data() {
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getTemplatepreview_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalworkflow().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalworkflow().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        if (dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumentactionstext().isVisible()) {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumentactionstext().isVisible());
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalsequencecolumntext().isVisible());
        }else {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNoDataFound_text_forApprovalWorkflow().isVisible());
        }
        dms1571CreatenewDocumentfordoctypeDNPageObject.getApprovalworkflow().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        dms1571CreatenewDocumentfordoctypeDNPageObject.getEnforcementrule().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        if (dms1571CreatenewDocumentfordoctypeDNPageObject.getFornewdocumentenforcementcolumntext().isVisible()) {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getFornewdocumentenforcementcolumntext().isVisible());
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getForamendmentcolumntext().isVisible());
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getForterminationcolumntext().isVisible());
        }else {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNoDataFound_text_forEnforcementrule().isVisible());
        }
        dms1571CreatenewDocumentfordoctypeDNPageObject.getEnforcementrule().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        dms1571CreatenewDocumentfordoctypeDNPageObject.getLegalterm().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        if (dms1571CreatenewDocumentfordoctypeDNPageObject.getParaforlegaltems().isVisible()) {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getParaforlegaltems().isVisible());
        }else {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNoDataFound_text_forlegalterm().isVisible());
        }
        dms1571CreatenewDocumentfordoctypeDNPageObject.getLegalterm().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }



    @And("user will click on next button and redirected to edit document screen")
    public void user_will_click_on_next_button_and_redirected_to_edit_document_screen(){
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getEditdocument_text().isVisible());
    }

    @And("User will able to see Document version information section with all respective information")
    public void User_will_able_to_see_Document_version_information_section_with_all_respective_information(){
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumentversionid_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAllowedcurrencies_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyprimebroker1_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyClient1text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getViewDetailButton_FOR_Client1().isVisible());
        if (dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().getText().equals("DN")){
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyExecutingBroker1_text().isVisible());
        } else if (dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().getText().equals("4 Way")) {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyprimebroker2_text().isVisible());
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyClient2text().isVisible());
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getViewDetailButton_FOR_Client2().isVisible());
        }
        dms1571CreatenewDocumentfordoctypeDNPageObject.statuscheckforselectedparties();
    }

    @Given("User will click on Auth Scope tab and redirected to Auth Scope screen")
    public void user_will_click_on_auth_scope_tab_and_redirected_to_auth_scope_tab() {
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthproducts_text().isVisible());
    }

    @Given("User will be able to See all the Information, filters, buttons and required popupwindow")
    public void user_will_be_able_to_see_all_the_information_section_filters_button_and_required_popupwindow() {
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthproducts_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectproductgroup_filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAssertclass_filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectproductfamily_filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectproduct_filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthCurrencies_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthtenor_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthtenorvalue_filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelecttenor_filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAddauthlinebutton().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAddCurrencies_button().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getAddCurrencies_button().click();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getCurrenciesandcurrenciespair_popuptext().isVisible());
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        dms1571CreatenewDocumentfordoctypeDNPageObject.getCancelbutton_currenciespopup().click();
    }

    @And("User will click on limit Scope tab and redirected to limit Scope screen")
    public void user_will_click_on_limit_scope_tab_and_redirected_to_limit_scope_screen() {
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getCalculationtype_dropdown().isVisible());
    }

    @And("User will be able to See all the Information like all dropdowns and buttons")
    public void user_will_be_able_to_see_all_the_information_like_all_dropdowns_and_buttons() {
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getCalculationtype_dropdown().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNettingType_dropdown().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getExcludeCLSfromcalculation_dropdown().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDelta_dropdown().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitvalue_dropdown().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAddlimit_button().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectproductfamily_filter().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.limitscopecheck();
    }



}
