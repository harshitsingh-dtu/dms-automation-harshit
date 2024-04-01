package stepDefinations.DMS_Phase2;

import PageObjects.DMS_Phase2.DMS1571CreatenewDocumentfordoctypeDNPageObject;
import PageObjects.DMS_Phase2.DMS2199As_a_user_I_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.List;

public class DMS2199_As_a_user_I_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentStep extends PageObject {


    DMS2199As_a_user_I_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject;

    DMS1571CreatenewDocumentfordoctypeDNPageObject dms1571CreatenewDocumentfordoctypeDNPageObject;

    @When("user will select value for Document Status filter")
    public void user_will_select_value_for_Document_Status_filter(List<String> DocumentStatus){
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.Selectitemfor_DocumentStatus_Column(DocumentStatus);
    }

    @And("user will select value for Document Action filter")
    public void user_will_select_value_for_Document_Action_filter(List<String> DocumentAction){
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.Selectitemfor_DocumentAction_Column(DocumentAction);
    }

    @Then("User will click on Edit Button and redirect to Edit Screen then able to see USP Rider tab")
    public void User_will_click_on_Edit_Button_and_redirect_to_Edit_Screen_then_able_to__see_USP_Rider_tab(){
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditButton().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditButton().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditDocument_text().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isVisible());
    }
    @And("USer will Click on USP Rider tab and Redirected to USP Rider tab")
    public void USer_will_Click_on_USP_Rider_tab_and_Redirected_to_USP_Rider_tab(){
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().click();
        withAction().pause(Duration.ofSeconds(7)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRiderContainer().isVisible());
    }

    @Then("User Will Navigate Back to Listing Screen")
    public void User_Will_Navigate_Back_to_Listing_Screen(){
        getDriver().navigate().back();
        withAction().pause(Duration.ofSeconds(7)).build().perform();
    }

    @Then("User will click on Edit Button and able to see Edit Popup")
    public void User_will_click_on_Edit_Button_and_able_to_see_Edit_Popup(){
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditButton().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditButton().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEdit_Text().isVisible());

    }

    @And("User will Select Acting As to Edit Enforced Document")
    public void User_will_Select_Acting_As_to_Edit_Enforced_Document(){
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getActingAs_Input_ONEDIT_POPUP().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getActingAs_Input_ONEDIT_POPUP().click();
        withAction().sendKeys(Keys.ARROW_DOWN,Keys.RETURN).pause(Duration.ofSeconds(2)).build().perform();
    }

    @And("User will Select Action type then Click on submit Button and Redirected to Edit Document Screen")
    public void User_will_Select_Action_type_then_Click_on_submit_Button_and_Redirected_to_Edit_Document_Screen(DataTable dataTable){
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.SelectActionType(dataTable);
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSubmitButtonONEDIT_POPUP().isVisible());
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSubmitButtonONEDIT_POPUP().click();
        withAction().pause(Duration.ofSeconds(6)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getEditDocument_text().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRider_button().isVisible());
    }
    @And("user will click on next button and get Success message then redirected to edit document screen")
    public void user_will_click_on_next_button_and_get_Success_message_then_redirected_to_edit_document_screen(){
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().isVisible());
        dms1571CreatenewDocumentfordoctypeDNPageObject.getNext_button().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSuccessmessage().getText().contains("Document Created."));
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getEditdocument_text().isVisible());
    }

    @Then("User is able to see all the Information on USP Rider Template")
    public void User_is_able_to_see_all_the_Information_on_USP_Rider_Template(){
        withAction().pause(Duration.ofSeconds(4)).build().perform();
        if (DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getUSPRiderContainer().isVisible()){
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getPrimeBroker1Text_ON_USP_RIDER_tab().isVisible());
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getClient1Text_ON_USP_RIDER_tab().isVisible());
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getLEI_IDofPrimeBroker1_ON_USP_RIDER_tab().isVisible());
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getLEI_NameofPrimeBroker1_ON_USP_RIDER_tab().isVisible());
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getLEI_IDofClient1_ON_USP_RIDER_tab().isVisible());
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getLEI_NameofClient1_ON_USP_RIDER_tab().isVisible());
            Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getArrow_to_Show_Further_INFO_of_Template().isVisible());
        }
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getCancel_Button().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getBack_Button().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getReset_Current_changes_Button().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getSave_As_draft_Button().isVisible());
        Assert.assertTrue(DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.getNext_Button().isVisible());
    }

    @And("User is able to check USP Rider Document availability")
    public void User_is_able_to_check_USP_Rider_Document_availability(){
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.CheckUSPRiderDocumentAvailability();
    }

    @And("User is able to see template combination according to Document type")
    public void User_is_able_to_see_template_combination_according_to_Document_type(){
        DMS2199user_should_be_able_to_add_an_already_existing_USP_Rider_to_a_documentPageObject.CheckUSPRiderTemplateCount();
    }

    @Then("user is able to see Select parties section section with PrimeBroker-1 and PrimeBroker-2 and Client-1 and Client-2 filters")
    public void user_is_able_to_see_Select_parties_section_section_with_PrimeBroker1_and_PrimeBroker2_and_Client1_and_Client2_filters(){
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getSelectparties_text().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getPrimeBroker1Filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getPrimeBroker2Filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getClient1Filter().isVisible());
        Assert.assertTrue(dms1571CreatenewDocumentfordoctypeDNPageObject.getClient2Filter().isVisible());
    }

}
