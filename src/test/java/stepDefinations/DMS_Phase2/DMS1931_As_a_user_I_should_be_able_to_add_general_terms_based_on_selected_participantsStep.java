package stepDefinations.DMS_Phase2;

import PageObjects.DMS_Phase2.*;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.junit.jupiter.api.Tag;

import java.time.Duration;

public class DMS1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsStep extends PageObject {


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
        //////////
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumentversionid_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getDocumenttype_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getAllowedcurrencies_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyprimebroker1_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyExecutingBroker1_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectedpartyClient1text().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.statuscheckforselectedparties();
        ///////////
    }
}
