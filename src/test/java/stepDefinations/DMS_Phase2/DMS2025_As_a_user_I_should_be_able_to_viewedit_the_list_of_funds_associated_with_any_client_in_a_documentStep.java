package stepDefinations.DMS_Phase2;

import PageObjects.DMS_Phase2.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.bs.A;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.List;

@Slf4j
public class DMS2025_As_a_user_I_should_be_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentStep extends PageObject {

    DMS1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject;


    DMS2024_As_a_user_I_should_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject;
    DMS1707QueryBuilder_changes_as_per_DocType_levelPageObject dms1707QueryBuilder_changes_as_per_DocType_levelPageObject;
    DMS2199As_a_user_I_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject;
    DMS1528DocumentTemplatePageObject dms1528DocumentTemplatePageObject;
    DMS1553_As_aUser_I_Should_beAble_toCreateEditoOrViewDocumentTemplateAsPerAssignedRolesDoctypeLevelPageObject dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate;

    DMS1571CreatenewDocumentfordoctypeDNPageObject dms1571CreatenewDocumentfordoctypeDNPageObject;
    DMS2025_As_a_user_I_should_be_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject;


    @And("user will select Doctype for Document type filter")
    public void user_will_select_Doctype_for_Document_type_filter(DataTable dataTable){
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        dms1707QueryBuilder_changes_as_per_DocType_levelPageObject.EnterDoctype(dataTable);
    }
    @And("User will Select Action type, Click on submit Button and Redirected to Edit Document Screen")
    public void User_will_Select_Action_type_Click_on_submit_Button_and_Redirected_to_Edit_Document_Screen(DataTable dataTable){
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.SelectActionType(dataTable);
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSubmitButtonONEDIT_POPUP().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSubmitButtonONEDIT_POPUP().click();
        withAction().pause(Duration.ofSeconds(8)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditDocument_text().isVisible());
    }
    @And("User is able to see all the tab Disabled except ApprovalWorkflow and Preview&Submit")
    public void User_is_able_to_see_all_the_tab_Disabled_except_ApprovalWorkflow_and_PreviewandSubmit(){
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isEnabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isDisabled());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isEnabled());
    }
    @And("User will Click on +View Fund Detail button, redirected to side window for fund")
    public void User_will_Click_on_View_Fund_Detail_button_redirected_to_side_window_for_fund(){
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient1().isVisible());
        DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient1().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getFundsText_onSideWindow().isVisible());
    }

    @Then("User is not able to see Edit button on Fund side window")
    public void User_is_not_able_to_see_Edit_button_on_Fund_side_window(){
        Assert.assertFalse(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getEdit_button().isVisible());

    }

    @And("User is able to see all the tab Disabled except Enforcement Rules and Preview&Submit")
    public void User_is_able_to_see_all_the_tab_Disabled_except_Enforcement_Rules_and_PreviewandSubmit(){
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isEnabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isDisabled());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isEnabled());
    }

    @And("User is able to see all the tab Disabled except Legal Terms and Preview&Submit")
    public void User_is_able_to_see_all_the_tab_Disabled_except_Legal_Terms_and_PreviewandSubmit(){
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isEnabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isDisabled());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isEnabled());
    }

    @And("User is able to see all the tab Disabled except Limit Scope and Preview&Submit")
    public void User_is_able_to_see_all_the_tab_Disabled_except_Limit_Scope_and_PreviewandSubmit(){
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        dms1528DocumentTemplatePageObject.getApproval_workflowTab().waitUntilVisible();
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isEnabled());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isEnabled());
    }

    @And("User is able to see all the tab Disabled except Auth Scope and Preview&Submit")
    public void User_is_able_to_see_all_the_tab_Disabled_except_Auth_Scope_and_PreviewandSubmit(){
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isDisabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isDisabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isEnabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isDisabled());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isDisabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isEnabled());
    }

    @And("User is able to see all the tab are Enabled")
    public void User_is_able_to_see_all_the_tab_are_Enabled(){
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isEnabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isEnabled());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isEnabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isEnabled());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isEnabled());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isEnabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isEnabled());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isEnabled());
    }

    @Then("User is able to see Edit button on Fund side window")
    public void User_is_able_to_see_Edit_button_on_Fund_side_window(){
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getEdit_button().isVisible());
    }

    @And("User will Select Action type, click on Submit button and Redirected to Edit Document Screen")
    public void User_will_Select_Action_type_click_on_Submit_button_and_Redirected_to_Edit_Document_Screen(){
        DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.SelectAnyActiontype();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSubmitButtonONEDIT_POPUP().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSubmitButtonONEDIT_POPUP().click();
        withAction().pause(Duration.ofSeconds(9)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditDocument_text().isVisible());
    }

    @Then("User will able to see View Fund Details button")
    public void User_will_able_to_see_View_Fund_Details_button(){
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient1().isVisible());
    }

    @Then("User will able to see View Fund Details button for both Client")
    public void User_will_able_to_see_View_Fund_Details_button_for_both_Client(){
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient1().isVisible());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient2().isVisible());
    }

    @And("User will Click on Cancel and Click on +View Fund Detail button of Client2, redirected to side window for fund")
    public void User_will_Click_on_Cancel_and_Click_on_View_Fund_Detail_button_of_Client2_redirected_to_side_window_for_fund(){
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getCancel_button().isVisible());
        DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getCancel_button().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient2().isVisible());
        DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getViewFundDetails_Button_forClient2().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getFundsText_onSideWindow().isVisible());
    }

    @Then("User will click on Edit button, able to successfully add and remove a Fund")
    public void User_will_click_on_Edit_button_able_to_successfully_add_and_remove_a_Fund(List<String> Funds){
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getEdit_button().isVisible());
        DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getEdit_button().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.AddLEIthatDoesnotexistinsystem(Funds);
        Assert.assertTrue(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getAddFundsText_onSideWindow().isVisible());
        dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getAddFundsText_onSideWindow().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getAddedFundItem_On_FundSideWindow().isVisible());
        Assert.assertTrue(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getCrossButton_On_FundSideWindow().isVisible());
        dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getCrossButton_On_FundSideWindow().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        }



    @And("Click on save and Get success message for update fund and Side Window geting closed")
    public void Click_on_save_and_Get_success_message_for_update_fund_and_Side_Window_geting_closed(){
        Assert.assertTrue(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getSaveButtonOnFundSideWindow().isVisible());
        dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getSaveButtonOnFundSideWindow().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSuccessmessage().getText().contains("Funds updated successfully"));
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertFalse(dms2024Usershould_be_able_to_add_funds_to_a_new_document_for_every_clientPageObject.getFundsText_onSideWindow().isVisible());
    }

    @Then("User will Able to see Added Fund list on Side Window of Fund")
    public void User_will_Able_to_see_Added_Fund_list_on_Side_Window_of_Fund(){
        if (DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getLISTOFAddedFundForSideWindowOF_ViewFundDetails_Button().isVisible()){
            Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getLISTOFAddedFundForSideWindowOF_ViewFundDetails_Button().isVisible());
        }else {
            Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getNoRecordFound_When_FundsAreNotAdded().isVisible());
        }
    }

    @Then("User will click on Edit Button and Redirected to Edit Document Screen")
    public void User_will_click_on_Edit_Button_and_Redirected_to_Edit_Document_Screen(){
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditButton().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditButton().click();
        withAction().pause(Duration.ofSeconds(8)).build().perform();
        if (dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate.getNObuttonOnpopup().isVisible()){
            dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate.getNObuttonOnpopup().click();
        }
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditDocument_text().isVisible());

    }





}
