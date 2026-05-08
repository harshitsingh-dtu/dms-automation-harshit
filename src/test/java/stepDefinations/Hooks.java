package stepDefinations;

import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import de.taimos.totp.TOTP;
import io.cucumber.java.Before;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.apache.commons.codec.binary.Base32;
import org.apache.commons.codec.binary.Hex;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.interactions.Actions;

import java.io.IOException;
import java.time.Duration;

@Data
@Slf4j
public class Hooks extends PageObject {

    private String Email;
    private String Password;
    private OrgManagementPageObject orgManagementPageObject;
    private Actions act;
    ConfigFileReader configfileReader;

    // === ORIGINAL FIELDS - UNCHANGED ===

    @FindBy(xpath = "//input[@placeholder='Enter email address']")
    private WebElementFacade username;

    @FindBy(xpath = "//div[text()='Sign in']")
    private WebElementFacade test;

    @FindBy(xpath = "//input[@placeholder='Password']")
    private WebElementFacade pass;

    @FindBy(xpath = "//button[text()='Login']")
    private WebElementFacade login;

    @FindBy(xpath = "//*[@type='submit']")
    private WebElementFacade submit;

    @FindBy(xpath = "//div[@id='idDiv_SAOTCS_HavingTrouble']/a")
    private WebElementFacade CantUseAuthenticator;

    @FindBy(xpath = "(//div[@class='table-row'])[2]")
    private WebElementFacade UseVerificationCode;

    @FindBy(xpath = "//input[@placeholder='Code']")
    private WebElementFacade TotpCode;

    @FindBy(xpath = "//input[@placeholder='Enter Email']")
    private WebElementFacade mail;

    // non-fed pop up screen
    @FindBy(xpath = "//h2[text()='Important Information']")
    private WebElementFacade Important_Info_PopUp;

    @FindBy(xpath = "//div[@class='t-checkbox']")
    private WebElementFacade CheckBox_tick;

    @FindBy(xpath = "//button[contains(text(),'I understand')]")
    private WebElementFacade Accept_Button;

    // === NEW FIELD: logout page "Click here to login again" link ===
    // XPath source: DevTools confirmed data-testid="login-link"
    // on odc-qa.docs.osttra.com/logout (screenshot confirmed)
    @FindBy(xpath = "//a[@data-testid='login-link']")
    private WebElementFacade clickHereToLoginAgain;

    // === ORIGINAL STATIC FIELDS - UNCHANGED ===
    static WebDriver driver;
    static boolean cookiesResult = false;
    private static boolean globalSetupDone = false;

    // === ORIGINAL @Before order=1 - UNCHANGED ===
    @Before(value = "not @PureApi", order = 1)
    public static void globalSetup() {
        if (!globalSetupDone) {
            try {
                Hooks obj = new Hooks();
                obj.open();
                WebElementFacade dummy = (WebElementFacade) driver.findElement(By.xpath("//input[@type='email']"));
                String abc = dummy.getShadowRoot().toString();
                System.out.println("Performing global setup once before all features..." + abc);
                dummy.waitUntilVisible();
                dummy.waitUntilClickable();
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", dummy);
                globalSetupDone = true;
            } catch (Exception e) {
                System.out.println("Throwing exception" + e);
            }
        }
    }

    // === @Before order=2 ===
    // Original code kept exactly.
    // FIX 1 added: after cookie restore, if logout page detected
    //              click the link and perform a fresh login.
    @Before(value = "not @PureApi", order = 2)
    public void beforeHookBrowserLaunch() throws IOException {
        if (!cookiesResult) {
            // PATH 1: No session - original code unchanged
            open();
            withAction().pause(Duration.ofSeconds(10)).build().perform();
            login();
            withAction().pause(Duration.ofSeconds(10)).build().perform();
        } else {
            // PATH 2: Cookie restore - original code unchanged
            cookies.loadCookies(getDriver(), configfileReader.getDataFromConfigFile("webdriver.base.url"));
            open();
            withAction().pause(Duration.ofSeconds(5)).build().perform();

            // FIX 1: Session validation after cookie restore
            // Problem: cookies.ser from a previous Jenkins build is stale.
            // open() with expired cookies -> app redirects to logout page
            // (odc-qa.docs.osttra.com/logout) -> first step AssertionErrors.
            // Fix: detect the logout page -> click "Click here to login again"
            //      -> navigates to SSO login -> perform fresh login.
            if (isOnLogoutPage()) {
                log.warn("Logout page after cookie restore - session expired. Recovering...");
                recoverFromLogoutPage();
                cookiesResult = false;
                login();
                withAction().pause(Duration.ofSeconds(5)).build().perform();
            }
        }
    }

    // === login() method ===
    // Original flow kept exactly (steps 1-5 unchanged).
    // FIX 2 added: TOTP timing safety inside step 4.
    // FIX 3 added: navigate().to() instead of refresh() in retry.
    // FIX 4 added: logout page check after each retry navigation.
    public void login() {
        int retryCount = 3;
        int attempts = 0;
        boolean success = false;

        while (attempts < retryCount && !success) {
            attempts++;
            log.info("Login Attempt: " + attempts);

            try {
                // 1. Wait dynamically for username, clear it (crucial for retries), and type
                username.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                username.clear();
                username.sendKeys(configfileReader.getDataFromConfigFile("username"));
                login.waitUntilClickable().click();

                // 2. Smartly handle the popup if it appears (Waits up to 5 seconds for it)
                boolean popupHandled = false;
                try {
                    Important_Info_PopUp.withTimeoutOf(Duration.ofSeconds(5)).waitUntilVisible();
                    log.info("Important Info Pop-up detected. Handling...");
                    CheckBox_tick.waitUntilClickable().click();
                    Accept_Button.waitUntilClickable().click();
                    popupHandled = true;
                } catch (Exception e) {
                    log.info("Important Info Pop-up did not appear. Proceeding to password...");
                }

                // 3. Explicitly wait for the password field to be ready before typing!
                pass.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                pass.clear();
                pass.sendKeys(configfileReader.getDataFromConfigFile("password"));
                submit.waitUntilClickable().click();

                // 4. Handle TOTP based on the original logic (if popup did not appear)
                if (!popupHandled) {
                    TotpCode.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                    TotpCode.clear();

                    // FIX 2: TOTP timing safety
                    // Problem: code generated with <=4s left in 30s window ->
                    // server receives it after window rolls -> rejects the code
                    // -> login fails. Worse on slow Jenkins machines under load.
                    // Fix: wait for next window if <=4s remain, then generate.
                    long secondsRemaining = 30 - (System.currentTimeMillis() / 1000L) % 30;
                    if (secondsRemaining <= 4) {
                        log.warn("TOTP window ending in " + secondsRemaining + "s - waiting for next window.");
                        withAction().pause(Duration.ofSeconds(secondsRemaining + 1)).build().perform();
                    }

                    TotpCode.sendKeys(getTOTPCode(configfileReader.getDataFromConfigFile("secretKey")));
                    submit.waitUntilClickable().click();
                }

                // 5. Brief pause to allow the dashboard/home page to fully render before saving cookies
                withAction().pause(Duration.ofSeconds(5)).build().perform();
                cookies.saveCookies(getDriver());

                log.info("Login executed successfully.");
                cookiesResult = true;
                success = true; // Break the loop safely

            } catch (Exception e) {
                log.warn("Login failed on attempt " + attempts + " due to: " + e.getMessage());

                // 6. Reset the page state so the next attempt starts fresh
                if (attempts < retryCount) {

                    // FIX 3: Navigate to base URL instead of refresh()
                    // Problem: refresh() on a stuck page just reloads the same
                    // error page. navigate().to(baseUrl) gets back to a clean
                    // state so the next attempt can fill credentials properly.
                    log.info("Navigating to base URL to retry...");
                    try {
                        getDriver().navigate().to(configfileReader.getDataFromConfigFile("webdriver.base.url"));
                    } catch (Exception navEx) {
                        getDriver().navigate().refresh();
                    }
                    withAction().pause(Duration.ofSeconds(5)).build().perform();

                    // FIX 4: Logout page check inside retry loop
                    // Problem: navigate().to(baseUrl) may land on the ODC logout
                    // page (odc-qa.docs.osttra.com/logout) - confirmed in screenshot.
                    // "You're Logged Out From The ODC" with "Click here to login again".
                    // This page has NO email input -> next retry fails immediately.
                    // Fix: if on logout page -> click the link -> SSO login page
                    //      -> next attempt can fill email/password/TOTP normally.
                    if (isOnLogoutPage()) {
                        log.warn("Retry landed on logout page - clicking login link to recover.");
                        recoverFromLogoutPage();
                    }
                }
            }
        }

        // Fail the test entirely if all retries are exhausted
        if (!success) {
            org.junit.Assert.fail("Failed to login securely after " + retryCount + " attempts.");
        }
    }

    // === ORIGINAL getTOTPCode - UNCHANGED ===
    private String getTOTPCode(String secretKey) {
        Base32 base32 = new Base32();
        byte[] bytes = base32.decode(secretKey);
        String hexKey = Hex.encodeHexString(bytes);
        return TOTP.getOTP(hexKey);
    }

    // === NEW HELPER: isOnLogoutPage ===
    // Checks if browser is on the ODC logout page.
    // URL check: "docs.osttra.com/logout" - does NOT match SSO login page.
    // DOM check: div[data-testid="logout-content"] - confirmed via DevTools.
    // Called from: beforeHookBrowserLaunch (FIX 1) and login() retry (FIX 4).
    private boolean isOnLogoutPage() {
        try {
            String url = getDriver().getCurrentUrl();
            if (url != null && url.contains("docs.osttra.com/logout")) {
                log.warn("isOnLogoutPage: logout URL detected -> " + url);
                return true;
            }
            // DOM fallback - data-testid confirmed via DevTools on logout page
            boolean logoutDomPresent = !getDriver()
                    .findElements(By.xpath("//div[@data-testid='logout-content']"))
                    .isEmpty();
            if (logoutDomPresent) {
                log.warn("isOnLogoutPage: logout-content DOM element found.");
                return true;
            }
            return false;
        } catch (Exception e) {
            log.warn("isOnLogoutPage check error: " + e.getMessage());
            return false;
        }
    }

    // === NEW HELPER: recoverFromLogoutPage ===
    // Clicks "Click here to login again" on odc-qa.docs.osttra.com/logout.
    // The link (data-testid="login-link") goes to SSO login page so the
    // next step can fill email/password/TOTP normally.
    // Falls back to direct base URL navigation if the link is not clickable.
    // Called from: beforeHookBrowserLaunch (FIX 1) and login() retry (FIX 4).
    private void recoverFromLogoutPage() {
        try {
            log.info("recoverFromLogoutPage: clicking login-link...");
            clickHereToLoginAgain
                    .withTimeoutOf(Duration.ofSeconds(8))
                    .waitUntilVisible()
                    .click();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            log.info("recoverFromLogoutPage: clicked successfully - now on SSO login page.");
        } catch (Exception e) {
            log.warn("recoverFromLogoutPage: link click failed (" + e.getMessage() + ") - navigating to base URL.");
            try {
                getDriver().navigate().to(configfileReader.getDataFromConfigFile("webdriver.base.url"));
                withAction().pause(Duration.ofSeconds(4)).build().perform();
            } catch (Exception navEx) {
                log.warn("recoverFromLogoutPage: base URL navigation also failed: " + navEx.getMessage());
            }
        }
    }
}