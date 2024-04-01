package stepDefinations.DMS_PHASE2.RequestsDocumentCreation;

import PageObjects.DMS_PHASE2.Notifications.NotificationsPageObject;
import PageObjects.DMS_PHASE2.RequestsDocumentCreation.RequestsDocumentCreationPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;
import java.util.List;

@Slf4j
@Data

public class RequestsDocumentCreationStep extends PageObject {

    RequestsDocumentCreationPageObject requestsDocumentCreationPageObject;

    NotificationsPageObject notificationsPageObject;

    @And("User will be able to remove the roles if assigned")
    public void User_will_be_able_to_remove_the_roles_if_assigned(List<String> roles){
        requestsDocumentCreationPageObject.removeRole(roles);
    }
    @Then("Check if above combination is present or not if present then remove it")
    public void Check_if_above_combination_is_present_or_not_if_present_then_remove_it(DataTable table){
        requestsDocumentCreationPageObject.checkCombination_present(table);
    }
    @When("User will input LEI, Org type and Doc type mapping and click add")
    public void User_will_input_LEI_Org_type_and_Doc_type_mapping_and_click_add(DataTable table){
        notificationsPageObject.docType(table);
        notificationsPageObject.select_LEI(table);
        notificationsPageObject.selectOrgType(table);
        notificationsPageObject.click_Add_btn();
    }
    @And("Clicks on submit button")
    public void Clicks_on_submit_button(){
        if (requestsDocumentCreationPageObject.getSubmit_btn().isEnabled()){
            requestsDocumentCreationPageObject.getSubmit_btn().click();
        }
    }
    @Then("User should be able to see update message")
    public void User_should_be_able_to_see_update_message(){
        Assert.assertEquals("Updated Successfully",requestsDocumentCreationPageObject.getCheckNotification_Updated().getText().trim());
        log.info("Updated message is visible");
        withAction().pause(Duration.ofSeconds(8)).build().perform();
    }
    @Then("Request Document Creation button should be visible")
    public void Request_Document_Creation_button_should_be_visible(){
        Assert.assertTrue(requestsDocumentCreationPageObject.getRequestDocumentCreation_btn().isVisible());
        log.info("Request Document Creation button is visible");
    }
    @When("User will click on Request Document Creation button")
    public void User_will_click_on_Request_Document_Creation_button(){
        requestsDocumentCreationPageObject.getRequestDocumentCreation_btn().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }
    @And("User will click on Doc type filter")
    public void User_will_click_on_Doc_type_filter(){
        requestsDocumentCreationPageObject.getSelect_docType().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }
    @Then("User should be able to see only 4 Way in dropdown")
    public void User_should_be_able_to_see_only_4_Way_in_dropdown(){
        Assert.assertFalse(requestsDocumentCreationPageObject.getDN_text().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getFourWay_text().isVisible());
        Assert.assertEquals("4 Way",requestsDocumentCreationPageObject.getFourWay_text().getText().trim());
        log.info("Only 4 Way is visible");
    }
    @Then("User should be able to see corresponding information on Request Document Creation screen")
    public void User_should_be_able_to_see_corresponding_information_on_Request_Document_Creation_screen(){
        Assert.assertTrue(requestsDocumentCreationPageObject.getSelect_docType().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getActingAs_dropdown().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getAllowedCurrencies_text().isDisplayed());
        Assert.assertTrue(requestsDocumentCreationPageObject.getAllowedCurrencies_checkbox().isPresent());
        Assert.assertTrue(requestsDocumentCreationPageObject.getDiscard_btn().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getSubmitRequest_btn().isVisible());
        log.info("All corresponding information is visible on Request Document Creation screen");
    }
    @Then("User should be able to see only DN in dropdown")
    public void User_should_be_able_to_see_only_DN_in_dropdown(){
        Assert.assertFalse(requestsDocumentCreationPageObject.getFourWay_text().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getDN_text().isVisible());
        Assert.assertEquals("DN",requestsDocumentCreationPageObject.getDN_text().getText().trim());
        log.info("Only DN is visible");
    }
    @Then("User will be able to input Doc type on Request Document Creation screen")
    public void User_will_be_able_to_input_Doc_type_on_Request_Document_Creation_screen(DataTable table){
        requestsDocumentCreationPageObject.enter_docType(table);
    }
    @And("User will be able to input Acting As on Request Document Creation screen")
    public void User_will_be_able_to_input_Acting_As_on_Request_Document_Creation_screen(){
        requestsDocumentCreationPageObject.enter_actingAs();
    }
    @And("User will select the parties on Request Document Creation screen and click submit request")
    public void User_will_select_the_parties_on_Request_Document_Creation_screen_and_click_submit_request(DataTable table){
        notificationsPageObject.EnterPrimeBroker1(table);
        notificationsPageObject.randomEnterClient1();
        requestsDocumentCreationPageObject.randomEnterPrimeBroker2();
        requestsDocumentCreationPageObject.randomEnterClient2();
        requestsDocumentCreationPageObject.getSubmitRequest_btn().waitUntilEnabled();
        requestsDocumentCreationPageObject.getSubmitRequest_btn().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }
    @And("User will select the parties for DN on Request Document Creation screen and click submit request")
    public void User_will_select_the_parties_for_DN_on_Request_Document_Creation_screen_and_click_submit_request(DataTable table){
        notificationsPageObject.EnterPrimeBroker1(table);
        notificationsPageObject.randomEnterExecutingBroker1();
        notificationsPageObject.randomEnterClient1();
        requestsDocumentCreationPageObject.getSubmitRequest_btn().waitUntilEnabled();
        requestsDocumentCreationPageObject.getSubmitRequest_btn().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }
    @Then("User should be able to see the popup on Request Document Creation screen")
    public void User_should_be_able_to_see_the_popup_on_Request_Document_Creation_screen(){
        Assert.assertTrue(requestsDocumentCreationPageObject.getPopup_alert().isVisible());
    }
    @When("User will select the reviewer and click submit")
    public void User_will_select_the_reviewer_and_click_submit(){
        requestsDocumentCreationPageObject.select_Reviewer();
        requestsDocumentCreationPageObject.getSubmit_btn().waitUntilEnabled();
        requestsDocumentCreationPageObject.getSubmit_btn().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
    }
    @Then("User should be able to see message request for document creation")
    public void User_should_be_able_to_see_message_request_for_document_creation(){
        Assert.assertEquals("Your request for document creation has been submitted successfully.",requestsDocumentCreationPageObject.getMessageRequest_documentCreation().getText().trim());
        log.info("Message request for document creation is visible");
    }
    @And("User will click on Got it button and redirected to the access request listing screen")
    public void User_will_click_on_Got_it_button_and_redirected_to_the_access_request_listing_screen(){
       requestsDocumentCreationPageObject.getGotIt_btn().click();
       withAction().pause(Duration.ofSeconds(6)).build().perform();
       Assert.assertTrue(requestsDocumentCreationPageObject.getDocumentAccessRequest().isVisible());
       log.info("Redirected to Document access request screen");
    }
    @And("User will click on Acting As and corresponding result should be visible")
    public void User_will_click_on_Acting_As_and_corresponding_result_should_be_visible(){
        requestsDocumentCreationPageObject.getActingAs_dropdown().waitUntilClickable();
        requestsDocumentCreationPageObject.getActingAs_dropdown().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(requestsDocumentCreationPageObject.getClient_text().isVisible());
    }
    @Then("User will be able to validate all the elements present on the popup screen")
    public void User_will_be_able_to_validate_all_the_elements_present_on_the_popup_screen(){
        Assert.assertTrue(requestsDocumentCreationPageObject.getPopup_alert().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getDefineReviewer_text().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getSelectReviewer_text().isVisible());
        Assert.assertTrue(requestsDocumentCreationPageObject.getSelect_Reviewer().isVisible());
        log.info("All elements are visible on the popup screen");
    }
    @Then("User will click on Create new document")
    public void User_will_click_on_Create_new_document(){
        requestsDocumentCreationPageObject.getCreate_NewDocument().waitUntilVisible();
        requestsDocumentCreationPageObject.getCreate_NewDocument().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }
    @Then("User will be able to input Doc type on Request Document Creation screen and request to create new document would be visible")
    public void User_will_be_able_to_input_Doc_type_on_Request_Document_Creation_screen_and_request_to_create_new_document_would_be_visible(DataTable table){
        requestsDocumentCreationPageObject.enter_docType(table);
        Assert.assertTrue(requestsDocumentCreationPageObject.getRequestCreateNewDocument_text().isVisible());
    }
    @Then("User will be able to input Doc type on create new document screen")
    public void User_will_be_able_to_input_Doc_type_on_create_new_document_screen(DataTable table){
        requestsDocumentCreationPageObject.enter_docType(table);
    }
    @And("User will select the parties on create new document screen")
    public void User_will_select_the_parties_on_create_new_document_screen_and_click_submit_request(DataTable table){
        notificationsPageObject.EnterPrimeBroker1(table);
        notificationsPageObject.randomEnterClient1();
        requestsDocumentCreationPageObject.randomEnterPrimeBroker2();
        requestsDocumentCreationPageObject.randomEnterClient2();
    }
    @And("User will be able to see request to create new document text")
    public void User_will_be_able_to_see_request_to_create_new_document_text(){
        Assert.assertTrue(requestsDocumentCreationPageObject.getRequestCreateNewDocument_text().isVisible());
    }
    @And("User will select the parties for 4 Way on request create document screen and click submit request")
    public void User_will_select_the_parties_for_4_Way_on_request_create_document_screen_and_click_submit_request(DataTable table){
        notificationsPageObject.EnterPrimeBroker1(table);
        notificationsPageObject.randomEnterClient1();
        requestsDocumentCreationPageObject.clickSelectPartiesAsPB2(table);
        requestsDocumentCreationPageObject.randomEnterClient2();
        requestsDocumentCreationPageObject.getSubmitRequest_btn().waitUntilEnabled();
        requestsDocumentCreationPageObject.getSubmitRequest_btn().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }
    @When("User will input reviewer and click submit")
    public void User_will_input_reviewer_and_click_submit(DataTable table){
        requestsDocumentCreationPageObject.input_Reviewer(table);
        requestsDocumentCreationPageObject.getSubmit_btn().waitUntilEnabled();
        requestsDocumentCreationPageObject.getSubmit_btn().click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
    }
    @And("User will input Acting As on Request Document Creation screen")
    public void User_will_input_Acting_As_on_Request_Document_Creation_screen(DataTable table){
        requestsDocumentCreationPageObject.input_actingAs(table);
    }
}
