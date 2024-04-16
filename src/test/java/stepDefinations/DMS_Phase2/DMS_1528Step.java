package stepDefinations.DMS_Phase2;

import PageObjects.DMS_Phase2.DMS_1528PageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;
import java.util.List;


public class DMS_1528Step extends PageObject {

    DMS_1528PageObject dms1528PageObject;


    @And("User will click on create new template button and get redirected to create new document template screen")
    public void user_will_click_on_create_new_template_button_and_get_redirected_to_create_new_document_template_screen() {
        dms1528PageObject.getCreate_New_Template_Btn().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(dms1528PageObject.getCreateNewDocumentTemplate_Txt().isVisible());

    }

    @Then("user will enter template name organisation name and Doctype")
    public void user_will_enter_template_name_organisation_name_and_Doctype(DataTable datatable) {
        dms1528PageObject.Entertemplatename(datatable);
        dms1528PageObject.SelectOrganisationName(datatable);
        dms1528PageObject.SelectDocType(datatable);

    }

    @Then("user will enter template name organisation Name")
    public void user_will_enter_template_name_organisation_name(DataTable dataTable) {
        dms1528PageObject.Entertemplatename(dataTable);
        dms1528PageObject.SelectOrganisationName(dataTable);

    }
    @And("user will be able to see doctype for different case sensitive doctypename")
    public void user_will_be_able_to_see_doctype_for_different_case_sensitive_doctypenam(List<String> doctypeList){
        dms1528PageObject.casesensitivityforDoctype(doctypeList);
    }
    @And("user will be able to see the filtered list for doctype")
    public void user_will_be_able_to_see_the_filtered_list_of_doctype(List<String> doctype) {
        dms1528PageObject.filtereddoctype(doctype);
    }
    @And("user will click on next button and redirected Update screen of Template screen")
    public void user_will_click_on_next_button_and_redirected_Update_screen_of_Template_screen(){
        dms1528PageObject.getNext_Button().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        dms1528PageObject.getUpdate_document_template_text().waitUntilVisible();
        Assert.assertTrue(dms1528PageObject.getUpdate_document_template_text().isVisible());


    }
    @And("user will able to see Document Template information and Approval Workflow tab Enforcement Rules tab Legal Terms tab Discard  button Save as Draft button Next button")
    public void user_will_able_to_see_Document_Template_information_and_Approval_Workflow_tab_Enforcement_Rules_tab_Legal_Terms_tab_Discard_button_Save_as_Draft_button_Next_button(){
        Assert.assertTrue(dms1528PageObject.getDocument_template_information_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getTemplatename_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getOrganization_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getDoctype_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getApproval_workflowTab().isVisible());
        Assert.assertTrue(dms1528PageObject.getEnforcement_ruleTab().isVisible());
        Assert.assertTrue(dms1528PageObject.getLegal_termTab().isVisible());
        Assert.assertTrue(dms1528PageObject.getDiscardButton().isVisible());
        Assert.assertTrue(dms1528PageObject.getSave_as_draftButton().isVisible());
        Assert.assertTrue(dms1528PageObject.getNext_Button().isVisible());
    }

    @And("user is able to see approval workflow tab and their respective information")
    public void user_is_able_to_see_approval_workflow_tab_and_their_respective_information(){
        Assert.assertTrue(dms1528PageObject.getParticipants_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getInitiator_button().isVisible());
        Assert.assertTrue(dms1528PageObject.getPrimeBroker1_button().isVisible());
        Assert.assertTrue(dms1528PageObject.getExecutingBroker1_button().isVisible());
        Assert.assertTrue(dms1528PageObject.getClient1_button().isVisible());
        Assert.assertTrue(dms1528PageObject.getApprovalworkflow_table().isVisible());
    }

    @And("User will Drag participants and arrange them in approval sequence correspondence to their document action")
    public void User_will_Drag_participants_and_arrange_them_in_approval_sequence_correspondence_to_their_document_action(DataTable dataTable){
        dms1528PageObject.drapanddropforapprovalworkflow(dataTable);
    }

    @And("user will click on next button and redirected to Enforcement rule tab.")
    public void user_will_click_on_next_button_and_redirected_to_Enforcement_rule_tab(){
        dms1528PageObject.getNext_Button().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        dms1528PageObject.reachEnforcementrulepage();
        withAction().pause(Duration.ofSeconds(4)).click();
        dms1528PageObject.getFornewdocument_text().waitUntilVisible();
        Assert.assertTrue(dms1528PageObject.getFornewdocument_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getForamendment_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getFortermination_text().isVisible());


    }

    @And("User will select Enforcement rule for new document for amendment and for termination")
    public void User_will_select_Enforcement_rule_for_new_document_for_amendment_and_for_termination(DataTable dataTable){
        dms1528PageObject.provdeEnforcementrulefornewdoctype(dataTable);
        dms1528PageObject.provideEnforcementrulesforamendment(dataTable);
        dms1528PageObject.provideEnforcementrulesfortermination(dataTable);
    }

    @And("User will click on the next button and reached the Legal term Screen")
    public void User_will_click_on_the_next_button_and_reached_the_Legal_term_Screen(){
        dms1528PageObject.getNext_Button().click();
        withAction().pause(Duration.ofSeconds(7)).build().perform();
        Assert.assertTrue(dms1528PageObject.getConnecteduser_text().isVisible());

    }
    @And("user will be able to see no.of connected user and CK editor")
    public void user_will_be_able_to_see_no_of_connected_user_and_CK_editor(){
        Assert.assertTrue(dms1528PageObject.getConnecteduser_text().isVisible());
        Assert.assertTrue(dms1528PageObject.getCk_editor().isVisible());
    }

    @And("User will click on the CK editor and type text into document content")
    public void user_will_click_on_the_ck_editor_and_type_text_into_document_content(DataTable dataTable) {
        Assert.assertTrue(dms1528PageObject.getCk_editor().isVisible());
        dms1528PageObject.getCk_editor().click();
        dms1528PageObject.typetextintoCKEditordocumentcontent(dataTable);
    }

    @And("User will click on Submit button and redirect to Document template listing screen")
    public void user_will_click_on_submit_button_and_redirect_to_document_template_listing_screen() {
        dms1528PageObject.getSubmitbutton().click();
        withAction().pause(Duration.ofSeconds(6)).build().perform();
        Assert.assertTrue(dms1528PageObject.getDocumenttemplate_text().isVisible());
    }

}
