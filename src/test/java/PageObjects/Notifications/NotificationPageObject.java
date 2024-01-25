package PageObjects.Notifications;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
@Slf4j
@Data
public class NotificationPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//div[@class='notification-icon profile-icon']")
    private WebElementFacade notificationIcon;
    @FindBy(xpath = "//*[text()='View all Notifications']")
    private WebElementFacade allNotifications;
    @FindBy(xpath = "//*[text()='Showing all notifications']")
    private WebElementFacade allNotificationsText;
    @FindBy(xpath = "//*[text()='Forgot password']")
    private WebElementFacade ForgotPassword;
    @FindBy(xpath = "//*[text()=\"Email is required\"]")
    private WebElementFacade emailRequired;

    public WebElementFacade getNotificationIcon() {  return notificationIcon; }
    public WebElementFacade getAllNotifications() {  return allNotifications; }
    public WebElementFacade getAllNotificationsText() {  return allNotificationsText; }

    public void clickNotificationIcon(){
        Assert.assertTrue(notificationIcon.isVisible());
        notificationIcon.waitUntilClickable().click();
    }
    public void clickAllNotification(){
        act.pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(allNotifications.isVisible());
        allNotifications.waitUntilClickable().click();
    }
    public void checkAllNotification(){
        act.pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(allNotificationsText.isVisible());
        allNotificationsText.waitUntilClickable().click();
    }

    public void clickForgotPassword(){
        act.pause(Duration.ofSeconds(2)).build().perform();
        $(ForgotPassword).click();
        Assert.assertTrue(ForgotPassword.isVisible());

    }

    public void emailRequiredNotification(){
        act.pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(emailRequired.isVisible());

    }

    public void waitTime(int dur){
        act.pause(Duration.ofSeconds(dur)).build().perform();
    }
}
