package stepDefinations.GeneralFeatures;

import PageObjects.Notifications.NotificationPageObject;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
public class NotificationValidationPageStep extends PageObject {
    NotificationPageObject notificationPageObject;
    @Given("User will go to landing screen")
    public void user_will_go_to_landing_screen() {
    }
    @Then("User will click on notifications icon")
    public void user_will_click_on_notifications_icon() {
        notificationPageObject.clickNotificationIcon();
    }
    @Then("User will be click on selected or view all notifications")
    public void user_will_be_click_on_selected_or_view_all_notifications() {
        notificationPageObject.clickAllNotification();
    }
    @Then("User is able to verify the notification status")
    public void user_is_able_to_verify_the_notification_status() {
        notificationPageObject.checkAllNotification();
    }

    @Then("User clicks on Forgot password")
    public void user_clicks_on_Forgot_Password() {
        notificationPageObject.clickForgotPassword();
    }

    @Then("User is able to verify the Email is required notification")
    public void user_verifies_email_required() {
        notificationPageObject.emailRequiredNotification();
    }

    @Then("User waits for \"([^\"]*)\" seconds")
    public void user_waits(String dur) {
        int time = Integer.parseInt(dur);
        notificationPageObject.waitTime(time);
    }
}
