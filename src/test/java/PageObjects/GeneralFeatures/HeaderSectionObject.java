package PageObjects.GeneralFeatures;

import lombok.Data;
import java.util.List;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import net.thucydides.core.annotations.findby.By;
import org.junit.Assert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

@Slf4j
@Data
public class HeaderSectionObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//div[text()='qa']")
    private WebElementFacade env;
    @FindBy(xpath = "//span[text()='Messages']")
    private WebElementFacade message;
    @FindBy(xpath = "//div[@class='thumbnail']")
    private WebElementFacade userIcon;
    @FindBy(xpath = "//div[@class='user-details']/b")
    private WebElementFacade userName;
    @FindBy(xpath = "//span[text()='Help']")
    private WebElementFacade HelpSection;
    @FindBy(xpath = "//img[@alt='logo']")
    private WebElementFacade Applogo;
    private WebElement searchText;
    @FindBy(xpath = "//ul[@class='support-list']/li[1]//a")
    private WebElementFacade mail;
    @FindBy(xpath = "//ul[@class='support-list']/li[2]//a")
    private WebElementFacade web;
    @FindBy(xpath = "//button[@class='osttra-modal-close']")
    private WebElementFacade closeIcon;
    @FindBy(xpath = "//*[text()='fx-support@osttra.com']")
    private WebElementFacade supportEmail;
    @FindBy(xpath = "//div[@data-testid='profile-menu-trigger']")
    private WebElementFacade profileMenuTrigger;
    @FindBy(xpath = "//div[@data-testid='profile-menu-dropdown']")
    private WebElementFacade profileMenuDropdown;

    public void validateEnv(){
        env.waitUntilVisible();
    }
    public void validateAppLogo(){
        Applogo.waitUntilVisible();
        Assert.assertTrue(Applogo.isDisplayed());
    }
    public void validateMessage(){
        message.waitUntilVisible();
        Assert.assertTrue(message.isDisplayed());
    }
    public void validateUserDetails(){
        userIcon.waitUntilVisible();
        Assert.assertTrue(userIcon.isDisplayed());
        Assert.assertTrue(userName.isDisplayed());
    }
    public void validateHelpSection(){
        HelpSection.waitUntilVisible();
        Assert.assertTrue(HelpSection.isDisplayed());
    }
    public void clickOnTExt(String text){
        WebElementFacade element = element(By.xpath("//*[text() = '"+text+"']"));
        element.withTimeoutOf(Duration.ofSeconds(10)).waitUntilVisible().waitUntilClickable();
        element.click();
    }
    public void clickProfileMenu() {
        log.info("Attempting to click the profile menu...");
        profileMenuTrigger.withTimeoutOf(Duration.ofSeconds(10)).waitUntilVisible();
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", profileMenuTrigger);
        withAction().pause(Duration.ofMillis(500)).build().perform();
        try {
            profileMenuTrigger.waitUntilClickable().click();
        } catch (Exception e) {
            log.info("Standard click on profile menu failed, falling back to JavaScript click.");
            getJavascriptExecutorFacade().executeScript("arguments[0].click();", profileMenuTrigger);
        }

        withAction().pause(Duration.ofSeconds(1)).build().perform();
        Assert.assertTrue("Profile menu dropdown failed to open.", profileMenuDropdown.isCurrentlyVisible());
        log.info("Successfully opened the profile menu.");
    }
    public void verifyScreenHeader(String expectedHeaderRaw) {
        String expectedHeader = expectedHeaderRaw.trim();
        log.info("Verifying if the screen header is: '" + expectedHeader + "'");
        String headerXpath = "//div[@data-testid='main-wrapper']//*[" +
                "(contains(translate(@class, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'title') or " +
                "contains(translate(@class, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'head') or " +
                "self::strong or self::h1 or self::h2 or self::h3 or self::h4 or self::header) " +
                "and normalize-space(.)=\"" + expectedHeader + "\"]";

        boolean isFound = false;
        int maxRetries = 5;
        for (int i = 0; i < maxRetries; i++) {
            try {
                List<WebElementFacade> elements = findAll(By.xpath(headerXpath));

                for (WebElementFacade el : elements) {
                    if (el.isCurrentlyVisible()) {
                        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", el);
                        withAction().pause(Duration.ofMillis(500)).build().perform();
                        isFound = true;
                        break;
                    }
                }

                if (isFound) break;

                // If not found, pause and let React finish rendering before trying again
                withAction().pause(Duration.ofSeconds(1)).build().perform();

            } catch (Exception e) {
                log.warn("DOM mutated while searching for header. Retrying... (" + (i + 1) + "/" + maxRetries + ")");
                withAction().pause(Duration.ofSeconds(1)).build().perform();
            }
        }

        if (!isFound) {
            // Final explicit wait attempt for clear error logging if the element truly never appeared
            try {
                WebElementFacade finalCheck = find(By.xpath(headerXpath));
                finalCheck.withTimeoutOf(Duration.ofSeconds(5)).waitUntilVisible();
                getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", finalCheck);
                isFound = true;
            } catch (Exception e) {
                log.error("Failed to find screen header: '" + expectedHeader + "'");
                Assert.fail("Expected screen header '" + expectedHeader + "' was not found inside the main content area. Verify if the page loaded correctly.");
            }
        }

        Assert.assertTrue("Assertion Failed: Header text '" + expectedHeader + "' is not visible.", isFound);
        log.info("Validation Passed: Successfully verified the screen header: '" + expectedHeader + "'");
    }

    public void verifyPopupHeaderAndClose(String expectedHeaderRaw) {
        String expectedHeader = expectedHeaderRaw.trim();
        log.info("Verifying if the popup modal header is: '" + expectedHeader + "'");
        String popupHeaderXpath = "//div[@role='dialog']//*[@data-testid='action-modal-title'] | " +
                "//div[@role='dialog']//h2";
        // The specific locator for the Cancel button
        String cancelBtnXpath = "//button[@data-testid='btn-action-modal-cancel'] | " +
                "//div[@role='dialog']//button[normalize-space(text())='Cancel']";
        try {
            // 1. Verify the Modal Header
            WebElementFacade modalHeader = find(By.xpath(popupHeaderXpath));
            modalHeader.withTimeoutOf(Duration.ofSeconds(10)).waitUntilVisible();
            String actualText = modalHeader.getText().trim();
            Assert.assertEquals("Popup modal header text mismatch.", expectedHeader.toLowerCase(), actualText.toLowerCase());
            log.info("Validation Passed: Successfully verified the popup modal header: '" + expectedHeader + "'");
            // 2. Click the Cancel Button to close the modal and resume the test
            WebElementFacade cancelBtn = find(By.xpath(cancelBtnXpath));
            getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", cancelBtn);
            withAction().pause(Duration.ofMillis(500)).build().perform();

            try {
                cancelBtn.waitUntilClickable().click();
            } catch (Exception e) {
                getJavascriptExecutorFacade().executeScript("arguments[0].click();", cancelBtn);
            }
            log.info("Successfully clicked 'Cancel' to dismiss the modal.");
            // Give the overlay time to fade out
            withAction().pause(Duration.ofSeconds(1)).build().perform();

        } catch (Exception e) {
            log.error("Failed to validate or close the popup modal for: '" + expectedHeader + "'");
            Assert.fail("Popup modal validation failed: " + e.getMessage());
        }
    }

}
