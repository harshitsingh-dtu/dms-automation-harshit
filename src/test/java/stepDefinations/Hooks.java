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
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.interactions.Actions;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.time.Duration;

@Data
@Slf4j
public class Hooks extends PageObject {

    private String Email;
    private String Password;
    private OrgManagementPageObject orgManagementPageObject;
    private Actions act;
    ConfigFileReader configfileReader;

    // =========================================================
    // ORIGINAL FIELDS - UNCHANGED
    // =========================================================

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

    // NEW: Logout page "Click here to login again" link
    // XPath confirmed via DevTools: data-testid="login-link"
    @FindBy(xpath = "//a[@data-testid='login-link']")
    private WebElementFacade clickHereToLoginAgain;

    // NEW: Dashboard sidebar icon - only present on authenticated ODC dashboard
    // Same element used by DocumentPageObject.clickMenuButton() line 232
    @FindBy(xpath = "//div[contains(@class,'sidebar-icon')]")
    private WebElementFacade sidebarIcon;

    // =========================================================
    // STATIC FIELDS
    // volatile added: prevents stale reads in parallel test runs
    // =========================================================
    static WebDriver driver;
    static volatile boolean cookiesResult = false;
    private static boolean globalSetupDone = false;

    // =========================================================
    // ORIGINAL @Before order=1 - UNCHANGED
    // =========================================================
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

    // =========================================================
    // @Before order=2
    //
    // FIX SUMMARY:
    // 1. deleteStaleCookieFile() - removes expired cookies.ser
    //    from previous Jenkins build before first scenario
    // 2. isOnLogoutPage() now detects BOTH the ODC logout page
    //    AND the SSO login page as "session not valid"
    // 3. recoverFromLogoutPage() handles both cases correctly
    // 4. waitForDashboardToLoad() confirms dashboard is ready
    //    before allowing any scenario step to run - eliminates
    //    AssertionError on first step of every scenario
    // =========================================================
    @Before(value = "not @PureApi", order = 2)
    public void beforeHookBrowserLaunch() throws IOException {
        if (!cookiesResult) {
            // PATH 1: No session - fresh login
            deleteStaleCookieFile();
            open();
            withAction().pause(Duration.ofSeconds(10)).build().perform();
            login();
            withAction().pause(Duration.ofSeconds(5)).build().perform();
        } else {
            // PATH 2: Cookie restore
            cookies.loadCookies(getDriver(), configfileReader.getDataFromConfigFile("webdriver.base.url"));
            withAction().pause(Duration.ofSeconds(5)).build().perform();

            if (isOnLogoutPage()) {
                log.warn("Session expired after cookie restore. Recovering...");
                recoverFromLogoutPage();
                cookiesResult = false;
                login();
                withAction().pause(Duration.ofSeconds(5)).build().perform();
            }
        }

        waitForDashboardToLoad();
    }

    // =========================================================
    // login()
    // Original flow preserved.
    // FIX 1: Autocomplete dropdown dismissed before clicking Login
    // FIX 2: TOTP timing safety (waits for next 30s window)
    // FIX 3: navigate().to(baseUrl) instead of refresh() on retry
    // FIX 4: Logout/SSO page recovery inside retry loop
    // =========================================================
    public void login() {
        int retryCount = 3;
        int attempts = 0;
        boolean success = false;

        while (attempts < retryCount && !success) {
            attempts++;
            log.info("Login Attempt: " + attempts);

            try {
                // 1. Enter email
                username.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();

                // FIX 1: Dismiss autocomplete dropdown
                // Chrome shows a suggestion dropdown after sendKeys() that covers
                // the Login button, causing click to fail. Steps:
                // a) click field to focus, b) clear via JS, c) type email,
                // d) press ESCAPE to dismiss dropdown, e) JS click Login button
                username.click();
                ((JavascriptExecutor) getDriver()).executeScript("arguments[0].value = '';", username);
                username.sendKeys(configfileReader.getDataFromConfigFile("username"));
                username.sendKeys(Keys.ESCAPE);
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                ((JavascriptExecutor) getDriver()).executeScript("arguments[0].click();", login.waitUntilPresent());

                // 2. Handle Important Information popup if it appears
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

                // 3. Enter password
                pass.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                pass.clear();
                pass.sendKeys(configfileReader.getDataFromConfigFile("password"));
                submit.waitUntilClickable().click();

                // 4. Handle TOTP
                if (!popupHandled) {
                    TotpCode.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                    TotpCode.clear();

                    // FIX 2: TOTP timing safety
                    // If <=4s remain in the 30s TOTP window, the server may receive
                    // the code after the window rolls over and reject it.
                    // Wait for next window before generating the code.
                    long secondsRemaining = 30 - (System.currentTimeMillis() / 1000L) % 30;
                    if (secondsRemaining <= 4) {
                        log.warn("TOTP window ending in " + secondsRemaining + "s - waiting for next window.");
                        withAction().pause(Duration.ofSeconds(secondsRemaining + 1)).build().perform();
                    }

                    TotpCode.sendKeys(getTOTPCode(configfileReader.getDataFromConfigFile("secretKey")));
                    submit.waitUntilClickable().click();
                }

                // 5. Save cookies
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                cookies.saveCookies(getDriver());
                log.info("Login executed successfully.");
                cookiesResult = true;
                success = true;

            } catch (Exception e) {
                log.warn("Login failed on attempt " + attempts + " due to: " + e.getMessage());

                if (attempts < retryCount) {
                    // FIX 3: Navigate to base URL instead of refresh()
                    // refresh() on logout/error page reloads the same page.
                    // navigate().to(baseUrl) gets back to a clean starting point.
                    log.info("Navigating to base URL to retry...");
                    try {
                        getDriver().navigate().to(configfileReader.getDataFromConfigFile("webdriver.base.url"));
                    } catch (Exception navEx) {
                        getDriver().navigate().refresh();
                    }
                    withAction().pause(Duration.ofSeconds(5)).build().perform();

                    // FIX 4: Recover if retry landed on logout or SSO login page
                    if (isOnLogoutPage()) {
                        log.warn("Retry landed on logout/SSO page - recovering...");
                        recoverFromLogoutPage();
                    }
                }
            }
        }

        if (!success) {
            org.junit.Assert.fail("Failed to login securely after " + retryCount + " attempts.");
        }
    }

    // =========================================================
    // ORIGINAL getTOTPCode - UNCHANGED
    // =========================================================
    private String getTOTPCode(String secretKey) {
        Base32 base32 = new Base32();
        byte[] bytes = base32.decode(secretKey);
        String hexKey = Hex.encodeHexString(bytes);
        return TOTP.getOTP(hexKey);
    }

    // =========================================================
    // waitForDashboardToLoad
    //
    // Waits up to 30s for the sidebar-icon to appear.
    // This element is ONLY present on the authenticated ODC
    // dashboard - it is the same element clickMenuButton() uses.
    //
    // WHY THIS IS NEEDED:
    // The @Before hook was finishing with only a time-based pause.
    // On Jenkins the page loads slower. Scenario step 1 ran before
    // the dashboard was ready -> AssertionError on every scenario.
    // This method guarantees the dashboard is fully loaded before
    // any scenario step executes.
    //
    // Emergency re-login if dashboard fails to load.
    // =========================================================
    private void waitForDashboardToLoad() {
        try {
            log.info("waitForDashboardToLoad: waiting for sidebar-icon...");
            sidebarIcon.withTimeoutOf(Duration.ofSeconds(30)).waitUntilVisible();
            log.info("waitForDashboardToLoad: dashboard ready.");
        } catch (Exception e) {
            String currentUrl = getDriver().getCurrentUrl();
            log.error("waitForDashboardToLoad: NOT loaded after 30s. URL=" + currentUrl);

            if (isOnLogoutPage()) {
                log.warn("waitForDashboardToLoad: logout/SSO page detected - emergency re-login.");
                try {
                    recoverFromLogoutPage();
                    cookiesResult = false;
                    login();
                    sidebarIcon.withTimeoutOf(Duration.ofSeconds(30)).waitUntilVisible();
                    log.info("waitForDashboardToLoad: emergency re-login successful.");
                } catch (Exception recoveryEx) {
                    org.junit.Assert.fail(
                            "Dashboard failed to load after login and emergency recovery. " +
                                    "URL: " + currentUrl + " | Error: " + recoveryEx.getMessage()
                    );
                }
            } else {
                org.junit.Assert.fail(
                        "Dashboard failed to load within 30 seconds. " +
                                "URL: " + currentUrl + " | Error: " + e.getMessage()
                );
            }
        }
    }

    // =========================================================
    // deleteStaleCookieFile
    //
    // Deletes cookies.ser before the first scenario of every build.
    // Jenkins workspace keeps cookies.ser from previous builds.
    // Those cookies are expired and cause immediate session failure.
    // =========================================================
    private void deleteStaleCookieFile() {
        try {
            java.nio.file.Path cookiePath = Paths.get("src/test/resources/cookies.ser");
            if (Files.exists(cookiePath)) {
                Files.delete(cookiePath);
                log.info("deleteStaleCookieFile: deleted stale cookies.ser.");
            }
        } catch (Exception e) {
            log.warn("deleteStaleCookieFile: could not delete - " + e.getMessage());
        }
    }

    // =========================================================
    // isOnLogoutPage
    //
    // Returns true when the browser is NOT on the ODC dashboard.
    // Detects THREE states that mean "session is not valid":
    //
    // 1. docs.osttra.com/logout    = ODC logout page
    // 2. sso.osttra.com/saml/login = SSO login page
    //    (confirmed from logs: expired cookies redirect here)
    // 3. data-testid=logout-content DOM element (DOM fallback)
    // 4. null/empty URL            = driver/browser issue
    //
    // OLD BUG: only checked for "/logout" so when loadCookies()
    // redirected to SSO login page it returned false (session valid)
    // causing waitForDashboardToLoad() to fail after 30s.
    // =========================================================
    private boolean isOnLogoutPage() {
        try {
            String url = getDriver().getCurrentUrl();

            if (url == null || url.trim().isEmpty()) {
                log.warn("isOnLogoutPage: URL null/empty - session invalid.");
                return true;
            }
            if (url.contains("docs.osttra.com/logout")) {
                log.warn("isOnLogoutPage: ODC logout page -> " + url);
                return true;
            }
            if (url.contains("sso.osttra.com/saml/login")) {
                log.warn("isOnLogoutPage: SSO login page (session expired) -> " + url);
                return true;
            }
            boolean logoutDomPresent = !getDriver()
                    .findElements(By.xpath("//div[@data-testid='logout-content']"))
                    .isEmpty();
            if (logoutDomPresent) {
                log.warn("isOnLogoutPage: logout-content DOM found.");
                return true;
            }
            return false;
        } catch (Exception e) {
            log.warn("isOnLogoutPage error: " + e.getMessage());
            return false;
        }
    }

    // =========================================================
    // recoverFromLogoutPage
    //
    // Handles two session-invalid states:
    //
    // CASE 1 - SSO login page (sso.osttra.com/saml/login):
    //   Already on login form. No link to click.
    //   Just return - login() will fill credentials directly.
    //
    // CASE 2 - ODC logout page (docs.osttra.com/logout):
    //   Has "Click here to login again" (data-testid=login-link).
    //   Click it to navigate to SSO login page, then login() runs.
    // =========================================================
    private void recoverFromLogoutPage() {
        try {
            String url = getDriver().getCurrentUrl();

            if (url != null && url.contains("sso.osttra.com/saml/login")) {
                log.info("recoverFromLogoutPage: already on SSO login page - no action needed.");
                return;
            }

            log.info("recoverFromLogoutPage: clicking login-link on ODC logout page...");
            clickHereToLoginAgain
                    .withTimeoutOf(Duration.ofSeconds(8))
                    .waitUntilVisible()
                    .click();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            log.info("recoverFromLogoutPage: clicked - now on SSO login page.");

        } catch (Exception e) {
            log.warn("recoverFromLogoutPage: link click failed - navigating to base URL.");
            try {
                getDriver().navigate().to(configfileReader.getDataFromConfigFile("webdriver.base.url"));
                withAction().pause(Duration.ofSeconds(4)).build().perform();
            } catch (Exception navEx) {
                log.warn("recoverFromLogoutPage: navigation also failed: " + navEx.getMessage());
            }
        }
    }
}