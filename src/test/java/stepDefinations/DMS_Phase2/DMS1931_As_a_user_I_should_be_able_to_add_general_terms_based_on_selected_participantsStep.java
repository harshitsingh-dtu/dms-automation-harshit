package stepDefinations.DMS_Phase2;

import PageObjects.DMS_Phase2.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.junit.jupiter.api.Tag;

import java.time.Duration;
import java.util.List;

public class DMS1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsStep extends PageObject {

    DMS1928As_a_user_I_should_be_able_to_open_the_details_of_any_request_directly_from_the_listing_screenPageObject dms1928AsausershouldbeAbletoOpentheDetailsofanyRequestDirectlyFromtheListingScreenPageObject;


    DMS1553_As_aUser_I_Should_beAble_toCreateEditoOrViewDocumentTemplateAsPerAssignedRolesDoctypeLevelPageObject dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate;

    DMS2199As_a_user_I_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject;
    DMS1528DocumentTemplatePageObject dms1528DocumentTemplatePageObject;
    DMS1571CreatenewDocumentfordoctypeDNPageObject dms1571CreatenewDocumentfordoctypeDNPageObject;
    DMS2025_As_a_user_I_should_be_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject;

    DMS1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject;


    @Then("User will able to see General term Along with all the other tabs")
    public void User_will_able_to_see_General_term_Along_with_all_the_other_tabs(){
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getApproval_workflowTab().isVisible());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getEnforcement_ruleTab().isVisible());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getLegal_termTab().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthScopeButton().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getLimitscope_tab().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isVisible());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isVisible());
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getPreviewANDSubmit_Tab().isVisible());

    }

    @And("User will click on the next button and reached the General term Screen")
    public void User_will_click_on_the_next_button_and_reached_the_general_term_Screen(){
        dms1528DocumentTemplatePageObject.getNext_Button().click();
        withAction().pause(Duration.ofSeconds(6)).build().perform();
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactSpecifiedOffices_Text_on_GeneralTermTab().isVisible());



    }

    @Then("User is able to see all the Static information for all the tabs")
    public void User_is_able_to_see_all_the_Static_information_for_all_the_tabs(){
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAllInfoFORDocument().isVisible());
        String DocumentINFO_on_GeneralTerm = DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAllInfoFORDocument().getText();
        dms1528DocumentTemplatePageObject.getApproval_workflowTab().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertEquals(DocumentINFO_on_GeneralTerm, DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAllInfoFORDocument().getText());
    }

    @And("User will Click on General term tab and Redirected to General term tab")
    public void User_will_Click_on_General_term_tab_and_Redirected_to_General_term_tab(){
        Assert.assertTrue(DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().isVisible());
        DMS2025user_able_to_viewedit_the_list_of_funds_associated_with_any_client_in_a_documentPageObject.getGeneral_Term_Tab().click();
        withAction().pause(Duration.ofSeconds(6)).build().perform();
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactSpecifiedOffices_Text_on_GeneralTermTab().isVisible());
    }

    @Then("User is able to see Static information and all the fields and Dropdown under ContactSpecified offices")
    public void User_is_able_to_see_Static_information_and_all_the_information_under_ContactSpecified_offices(){
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumentversionid_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAllowedcurrencies_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyprimebroker1_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyClient1text().isVisible());
        if (dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().getText().equals("4 Way")){
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyprimebroker2_text().isVisible());
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyClient2text().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAddressfield_for_PrimeBroker2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactfield_for_PrimeBroker2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getActionOfficeDropdown_for_PrimeBroker2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getRelationshipDropdown_for_PrimeBroker2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getSpecifiedOfficeDropdown_for_PrimeBroker2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getNOTEStextField_for_PrimeBroker2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAddressfield_for_Client2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactfield_for_Client2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getActionOfficeDropdown_for_Client2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getRelationshipDropdown_for_Client2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getSpecifiedOfficeDropdown_for_Client2().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getNOTEStextField_for_PrimeClient2().isVisible());
        } else if (dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().getText().equals("DN")) {
            Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyExecutingBroker1_text().isVisible());

            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAddressfield_For_ExecutingBroker().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactfield_For_ExecutingBroker().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getActionOfficeDropdown_For_ExecutingBroker().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getRelationshipDropdown_For_ExecutingBroker().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getSpecifiedOfficeDropdown_For_ExecutingBroker().isVisible());
            Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getNOTEStextField_For_ExecutingBroker().isVisible());
        }
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactSpecifiedOffices_Text_on_GeneralTermTab().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAddressfield_for_PrimeBroker1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactfield_for_PrimeBroker1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getActionOfficeDropdown_for_PrimeBroker1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getRelationshipDropdown_for_PrimeBroker1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getSpecifiedOfficeDropdown_for_PrimeBroker1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getNOTEStextField_for_PrimeBroker1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getAddressfield_for_Client1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getContactfield_for_Client1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getActionOfficeDropdown_for_Client1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getSpecifiedOfficeDropdown_for_Client1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getNOTEStextField_for_PrimeClient1().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getCancel_Button().isVisible());
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getResetCurrentChanges_Button().isVisible());
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getSave_as_draftButton().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().isVisible());
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }

    @Then("User will Click on Specified Officies Dropdown and Select some offices")
    public void User_will_Click_on_Specified_Officies_Dropdown_and_Select_some_offices(){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.SelectMultipleSpecifiedOfficies();
    }

    @Then("User will Enter input in Address field and Check field accept maximum 100 Character only")
    public void User_will_Enter_input_in_Address_field_and_Check_field_accept_maximum_100_Character_only(){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.checkCharacterlengthofAddressField();
    }

    @Then("User will Enter input in Contact field and Check field accept maximum 100 Character only")
    public void User_will_Enter_input_in_Contact_field_and_Check_field_accept_maximum_100_Character_only(){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.checkCharacterlengthofContactField();
    }

    @Then("User will Enter input in Notes field and Check field accept maximum 1000 Character only")
    public void User_will_Enter_input_in_Notes_field_and_Check_field_accept_maximum_1000_Character_only(){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.checkCharacterlengthofNotesField();
    }


    @Then("User will click on relationship dropdown and able to below relationships")
    public void User_will_click_on_relationship_dropdown_and_able_to_below_relationships(List<String> itemlist){
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.FilteredItemForRelationship(itemlist);
    }

    @And("User will Enter data in the Field")
    public void User_will_Enter_data_in_the_Field(DataTable dataTable){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.EnterInput_for_Address_contact_Notes(dataTable);
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.EnterRandomInput_for_ActingOffice_Relationship_SpecifiedOffice();
    }

    @Then("User will Click on Next Button and redirected to Auth Scope Screen Successfully")
    public void User_will_Click_on_Next_Button_and_redirected_to_Auth_Scope_Screen_Successfully(){
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAuthproducts_text().isVisible());
    }



    @Then("User will click the Back button, confirm the popup by clicking Yes, and then be redirected to the Legal Term tab")
    public void User_will_click_the_Back_button_confirm_the_popup_by_clicking_Yes_and_then_be_redirected_to_the_Legal_Term_tab(){
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getBack_Button().isVisible());
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getBack_Button().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate.getYesbuttonOnpopup().isVisible());
        dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate.getYesbuttonOnpopup().click();
        withAction().pause(Duration.ofSeconds(7)).build().perform();
        if (dms1528DocumentTemplatePageObject.getConnecteduser_text().isVisible()) {
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getConnecteduser_text().isVisible());
        }else {
            Assert.assertTrue(dms1528DocumentTemplatePageObject.getCk_editor().isVisible());
        }

    }

    @Then("User will click the Cancel button, confirm the popup by clicking Yes, and then be redirected to the All Document Screen")
    public void User_will_click_the_Cancel_button_confirm_the_popup_by_clicking_Yes_and_then_be_redirected_to_the_All_Document_Screen(){
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getCancel_Button().isVisible());
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getCancel_Button().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate.getYesbuttonOnpopup().isVisible());
        dms1553_AsaUserIShouldbeabletoCreateEditoOrViewDocumentTemplate.getYesbuttonOnpopup().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.getDocuments_text().isVisible());
    }

    @Then("User is able to see confirmation popup, switching tabs without saving change, need to click on 'Yes' to proceed with redirection")
    public void User_is_able_to_see_confirmation_popup_switching_tabs_without_saving_change_need_to_click_on_Yes_to_proceed_with_redirection(){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.CheckConfirmationPOPUPWhileChangingTab();

    }

    @Then("User will do some Changes and click on Reset Current Changes button to Reset Current ChangesSuccessfully")
    public void User_will_do_some_Changes_and_click_on_Reset_Current_Changes_button_to_Reset_Current_ChangesSuccessfully(DataTable dataTable){
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.CheckTheFunctionalityOFResetCurrentChangesButton(dataTable);
    }

    @Then("User will Click on the save as Draft Button and able to see success message")
    public void User_will_Click_on_the_save_as_Draft_Button_and_able_to_see_success_message(){
        Assert.assertTrue(dms1528DocumentTemplatePageObject.getSave_as_draftButton().isVisible());
        dms1528DocumentTemplatePageObject.getSave_as_draftButton().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(dms1928AsausershouldbeAbletoOpentheDetailsofanyRequestDirectlyFromtheListingScreenPageObject.getMessageforUpdateStatus().getText().contains("General terms saved successfully"));
    }

    @And("Testing Method")
    public void Testing_Method(DataTable dataTable){
//        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.EnterInput_for_Address_contact_Notes(dataTable);
        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.CheckTheFunctionalityOFResetCurrentChangesButton(dataTable);

//        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.EnterRandomInput_for_ActingOffice_Relationship_SpecifiedOffice();
//        DMS1931user_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject.CheckConfirmationPOPUPWhileChangingTab();

    }


}





