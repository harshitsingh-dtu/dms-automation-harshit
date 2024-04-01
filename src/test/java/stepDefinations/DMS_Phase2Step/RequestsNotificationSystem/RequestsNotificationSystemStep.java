package stepDefinations.DMS_PHASE2.RequestsNotificationSystem;

import PageObjects.DMS_PHASE2.Notifications.NotificationsPageObject;
import PageObjects.DMS_PHASE2.RequestsNotificationSystem.RequestsNotificationSystemPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;

import java.time.Duration;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
@Slf4j
@Data

public class RequestsNotificationSystemStep extends PageObject {

    RequestsNotificationSystemPageObject requestsNotificationSystemPageObject;

    NotificationsPageObject notificationsPageObject;

    @And("User will select the parties for DN on request create document screen and click submit request")
    public void User_will_select_the_parties_for_DN_on_request_create_document_screen_and_click_submit_request(DataTable table){
        notificationsPageObject.EnterPrimeBroker1(table);
        requestsNotificationSystemPageObject.EnterExecutingBroker1(table);
        notificationsPageObject.randomEnterClient1();
        requestsNotificationSystemPageObject.getSubmitRequest_btn().waitUntilEnabled();
        requestsNotificationSystemPageObject.getSubmitRequest_btn().click();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }
    @Then("Check if User will be able to see notification in the dialogue box for request to create document")
    public void Check_if_User_will_be_able_to_see_notification_in_the_dialogue_box_for_request_to_create_document(){
        requestsNotificationSystemPageObject.notificationRequestCreateDocument_dialogueBox();
    }
}
