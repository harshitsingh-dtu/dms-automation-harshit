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

    public WebElementFacade getNotificationIcon() {  return notificationIcon; }
    public WebElementFacade getAllNotifications() {  return allNotifications; }
    public WebElementFacade getAllNotificationsText() {  return allNotificationsText; }
    @FindBy(xpath ="//div[@role='alert']//div[text()='DMS User Status updated to in-active']")
    private WebElementFacade InactiveUser_notification;
    @FindBy(xpath ="//div[@role='alert']//div[text()='Updated Successfully']")
    private WebElementFacade checkNotificationLEIOrg;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Updated Successfully']")
    private  WebElementFacade checkNotification_assignRole;

    @FindBy(xpath = "//div[@role='alert']//div[text()='Updated Successfully']")
    private  WebElementFacade checkNotification_removeRole;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Document Template Updated successfully']")
    private WebElementFacade checkNotificationupdatetemplate;
    @FindBy(xpath = "//div[@role='alert']//div[text()='product group updated successfully']")
    private WebElementFacade checkNotificationUpdate;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Product Group Added Successfully']")
    private WebElementFacade checkNotification;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Records Updated successfully']")
    private WebElementFacade updateGroup_notification;
    @FindBy(xpath = "//div[@role='alert']//div[text()='Records Created successfully']")
    private WebElementFacade createGroup_notification;

    public void checknotificationfortemplateupdate(){
        try{
            checkNotificationupdatetemplate.waitUntilVisible();
            Assert.assertEquals("Document Template Updated successfully", checkNotificationupdatetemplate.getText().trim());
            log.info("Get the notification for Update document template");
        }
        catch (Exception e){
            log.error("Unable to get the notification for Update document template" +e);
            Assert.fail();
        }
    }
    public void checknotificationsforcreatecurrencycurrency(){
        try{
            createGroup_notification.waitUntilVisible();
            Assert.assertEquals("Records Created successfully", createGroup_notification.getText().trim());
            log.info("Get the notification for Currency group created successfully");
        }
        catch (Exception e){
            log.error("Unable to get notification for create currency group" +e);
            Assert.fail();
        }
    }
    public void checknotificationforupdatecurrencygroup(){
        try{
            updateGroup_notification.waitUntilVisible();
            Assert.assertEquals("Records Updated successfully", updateGroup_notification.getText().trim());
            log.info("Get the notification for Currency group updated successfully");
        }
        catch (Exception e){
            log.error("Unable to get the notification for update currency group" +e);
            Assert.fail();
        }
    }
    public void checknotificationforcreateproductgroup(){
        try{
            checkNotification.waitUntilVisible();
            Assert.assertEquals("Product Group Added Successfully", checkNotification.getText().trim());
            log.info("Get notification for create product group");
        }
        catch (Exception e){
            log.error("Unable to get notification for create product group" +e);
            Assert.fail();
        }
    }
    public void checknotificationforupdateproductgroup(){
        try{
            checkNotificationUpdate.waitUntilVisible();
            Assert.assertEquals("product group updated successfully", checkNotificationUpdate.getText().trim());
            log.info("Get the notification for Update product group");
        }catch (Exception e){
            log.error("Unable to get the notification for Update product group" +e);
            Assert.fail();
        }
    }
    public void clickNotificationIcon(){
        Assert.assertTrue(notificationIcon.isVisible());
        notificationIcon.waitUntilClickable().click();
        log.info("Clicked on the notification icon");
    }
    public void clickAllNotification(){
        act.pause(Duration.ofSeconds(5)).build().perform();
        Assert.assertTrue(allNotifications.isVisible());
        allNotifications.waitUntilClickable().click();
        log.info("Clicked on view all notification");
    }
    public void checkAllNotification(){
        act.pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(allNotificationsText.isVisible());
        //allNotificationsText.waitUntilClickable().click();
        log.info("Showing all notifications");
    }
    public void checkNotificationfortogglebutton(){
        try{
            InactiveUser_notification.waitUntilVisible();
            Assert.assertEquals("DMS User Status updated to in-active",InactiveUser_notification.getText().trim());
            log.info("Get the notification to change the status to inactive");
        }
        catch (Exception e){
            log.error("Unable to get the notification to change the status");
            Assert.fail();
        }
    }
    public void checknotificationforremoveLEIOrg(){
        try{
            checkNotificationLEIOrg.waitUntilVisible();
            Assert.assertEquals("Updated Successfully",checkNotificationLEIOrg.getText().trim());
            log.info("Get the notification to remove LEI/Org from the user");
        }
        catch (Exception e){
            log.error("Unable to get the notification to remove LEI/Org from user" +e);
            Assert.fail();
        }
    }
    public void checknotificationforaddLEIOrg(){
        try{
            checkNotificationLEIOrg.waitUntilVisible();
            Assert.assertEquals("Updated Successfully",checkNotificationLEIOrg.getText().trim());
            log.info("Get the notification to add LEI/Org to the user");
        }
        catch (Exception e){
            log.error("Unable to get the notification to add LEI/Org to user" +e);
            Assert.fail();
        }
    }

    public void checknotificationforremoverole(){
        try {
            checkNotification_removeRole.waitUntilVisible();
            Assert.assertEquals("Updated Successfully", checkNotification_removeRole.getText().trim());
            log.info("Get the notification for removing a role");
        }
        catch (Exception e){
            log.error("Unable to get the notification for removing a role" +e);
            Assert.fail();
        }
    }
    public void checknotificationforassignrole(){
        try{
            checkNotification_assignRole.waitUntilVisible();
            Assert.assertEquals("Updated Successfully", checkNotification_assignRole.getText().trim());
            log.info("Get the notification for assigning a role");
        }
        catch (Exception e){
            log.error("Unable to get the notification for assigning a role" +e);
            Assert.fail();
        }
    }
}
