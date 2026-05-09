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
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.OutputType;
import java.io.File;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.interactions.Actions;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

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

    // Logout page recovery - data-testid confirmed via DevTools
    @FindBy(xpath = "//a[@data-testid='login-link']")
    private WebElementFacade clickHereToLoginAgain;

    // Dashboard ready indicator - same element used by clickMenuButton()
    // in DocumentPageObject. Present ONLY on authenticated ODC dashboard.
    @FindBy(xpath = "//div[contains(@class,'sidebar-icon')]")
    private WebElementFacade sidebarIcon;

    // =========================================================
    // STATIC FIELDS - volatile added for thread safety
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
    // Every checkpoint logs + takes a screenshot into the Serenity
    // report so you can see EXACTLY what the browser showed at each
    // stage of the hook when analysing a failed Jenkins build.
    // =========================================================
    @Before(value = "not @PureApi", order = 2)
    public void beforeHookBrowserLaunch() throws IOException {

        if (!cookiesResult) {
            // PATH 1: Fresh login
            reportStep("HOOK START - Fresh Login Path",
                    "No active session. Deleting stale cookies and performing fresh login.");

            deleteStaleCookieFile();
            open();
            withAction().pause(Duration.ofSeconds(10)).build().perform();

            takeDebugScreenshot("01_before_login_SSO_page");

            login();

            withAction().pause(Duration.ofSeconds(5)).build().perform();
            takeDebugScreenshot("02_after_login_completed");

        } else {
            // PATH 2: Cookie restore
            reportStep("HOOK START - Cookie Restore Path",
                    "Active session found. Restoring cookies from cookies.ser.");

            cookies.loadCookies(getDriver(), configfileReader.getDataFromConfigFile("webdriver.base.url"));
            withAction().pause(Duration.ofSeconds(5)).build().perform();

            takeDebugScreenshot("03_after_cookie_restore");

            if (isOnLogoutPage()) {
                reportStep("SESSION EXPIRED DETECTED",
                        "Logout page found after cookie restore. URL: " + getDriver().getCurrentUrl() +
                                ". Performing recovery login.");

                takeDebugScreenshot("04_session_expired_logout_page");

                recoverFromLogoutPage();
                cookiesResult = false;
                login();
                withAction().pause(Duration.ofSeconds(5)).build().perform();

                takeDebugScreenshot("05_after_recovery_login");
            } else {
                reportStep("SESSION VALID",
                        "Cookie restore successful. URL: " + getDriver().getCurrentUrl());
            }
        }

        // Wait for dashboard - the single most important check
        waitForDashboardToLoad();

        reportStep("HOOK COMPLETE - Dashboard Ready",
                "sidebar-icon confirmed visible. URL: " + getDriver().getCurrentUrl() +
                        ". Scenario steps can now execute safely.");

        takeDebugScreenshot("06_dashboard_loaded_hook_complete");
    }

    // =========================================================
    // login() - Original flow exactly preserved
    // Debug screenshots + Serenity report steps added at each
    // stage so the Jenkins report shows exactly where login failed.
    // =========================================================
    public void login() {
        int retryCount = 3;
        int attempts = 0;
        boolean success = false;

        while (attempts < retryCount && !success) {
            attempts++;
            log.info("Login Attempt: " + attempts);
            reportStep("LOGIN ATTEMPT " + attempts + " of " + retryCount,
                    "Starting login. URL: " + getDriver().getCurrentUrl());

            try {
                // 1. Enter email
                username.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                username.clear();
                username.sendKeys(configfileReader.getDataFromConfigFile("username"));
                login.waitUntilClickable().click();
                reportStep("LOGIN - Email Entered", "Email submitted. Waiting for next screen.");

                // 2. Handle popup if it appears
                boolean popupHandled = false;
                try {
                    Important_Info_PopUp.withTimeoutOf(Duration.ofSeconds(5)).waitUntilVisible();
                    log.info("Important Info Pop-up detected. Handling...");
                    takeDebugScreenshot("login_important_info_popup");
                    CheckBox_tick.waitUntilClickable().click();
                    Accept_Button.waitUntilClickable().click();
                    popupHandled = true;
                    reportStep("LOGIN - Popup Handled", "Important Information popup dismissed.");
                } catch (Exception e) {
                    log.info("Important Info Pop-up did not appear. Proceeding to password...");
                }

                // 3. Enter password
                pass.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                takeDebugScreenshot("login_password_screen");
                pass.clear();
                pass.sendKeys(configfileReader.getDataFromConfigFile("password"));
                submit.waitUntilClickable().click();
                reportStep("LOGIN - Password Submitted", "Password entered and submitted.");

                // 4. Handle TOTP
                if (!popupHandled) {
                    TotpCode.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                    TotpCode.clear();

                    long secondsRemaining = 30 - (System.currentTimeMillis() / 1000L) % 30;
                    if (secondsRemaining <= 4) {
                        log.warn("TOTP window ending in " + secondsRemaining + "s - waiting for next window.");
                        reportStep("LOGIN - TOTP Window Safety",
                                "Only " + secondsRemaining + "s left in TOTP window. Waiting for next window.");
                        withAction().pause(Duration.ofSeconds(secondsRemaining + 1)).build().perform();
                    }

                    takeDebugScreenshot("login_totp_screen");
                    TotpCode.sendKeys(getTOTPCode(configfileReader.getDataFromConfigFile("secretKey")));
                    submit.waitUntilClickable().click();
                    reportStep("LOGIN - TOTP Submitted", "TOTP code entered and submitted.");
                }

                // 5. Save cookies
                withAction().pause(Duration.ofSeconds(3)).build().perform();
                cookies.saveCookies(getDriver());

                log.info("Login executed successfully.");
                cookiesResult = true;
                success = true;
                reportStep("LOGIN SUCCESS",
                        "Login completed on attempt " + attempts + ". Cookies saved. URL: " + getDriver().getCurrentUrl());

            } catch (Exception e) {
                log.warn("Login failed on attempt " + attempts + " due to: " + e.getMessage());
                takeDebugScreenshot("login_FAILED_attempt_" + attempts);
                reportStep("LOGIN FAILED - Attempt " + attempts,
                        "Error: " + e.getMessage() + " | URL: " + getDriver().getCurrentUrl());

                if (attempts < retryCount) {
                    log.info("Navigating to base URL to retry...");
                    try {
                        getDriver().navigate().to(configfileReader.getDataFromConfigFile("webdriver.base.url"));
                    } catch (Exception navEx) {
                        getDriver().navigate().refresh();
                    }
                    withAction().pause(Duration.ofSeconds(5)).build().perform();

                    if (isOnLogoutPage()) {
                        log.warn("Retry landed on logout page - clicking login link.");
                        takeDebugScreenshot("login_retry_logout_page_attempt_" + attempts);
                        reportStep("LOGIN RETRY - Logout Page Detected",
                                "Retry navigated to logout page. Clicking login link to recover. URL: " + getDriver().getCurrentUrl());
                        recoverFromLogoutPage();
                    }
                }
            }
        }

        if (!success) {
            takeDebugScreenshot("login_FINAL_FAILURE_all_retries_exhausted");
            reportStep("LOGIN COMPLETE FAILURE",
                    "All " + retryCount + " login attempts failed. See screenshots above for details.");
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
    // Waits up to 30s for sidebar-icon (the ODC dashboard menu).
    // This is the same element clickMenuButton() uses. When this
    // returns, ALL first-step navigation calls will succeed.
    // =========================================================
    private void waitForDashboardToLoad() {
        try {
            log.info("waitForDashboardToLoad: waiting for sidebar-icon...");
            reportStep("DASHBOARD WAIT - Started",
                    "Waiting up to 30s for ODC dashboard to fully load. URL: " + getDriver().getCurrentUrl());

            sidebarIcon
                    .withTimeoutOf(Duration.ofSeconds(30))
                    .waitUntilVisible();

            takeDebugScreenshot("dashboard_loaded_confirmed");
            log.info("waitForDashboardToLoad: dashboard ready.");

        } catch (Exception e) {
            String currentUrl = getDriver().getCurrentUrl();
            takeDebugScreenshot("dashboard_FAILED_to_load");
            reportStep("DASHBOARD WAIT - FAILED",
                    "Dashboard did not load in 30s. URL: " + currentUrl + " | Error: " + e.getMessage());
            log.error("waitForDashboardToLoad: NOT loaded after 30s. URL=" + currentUrl);

            // Emergency recovery if on logout page
            if (isOnLogoutPage()) {
                takeDebugScreenshot("dashboard_wait_found_logout_page");
                reportStep("DASHBOARD WAIT - Emergency Re-login",
                        "Logout page found during dashboard wait. Attempting emergency re-login.");
                try {
                    recoverFromLogoutPage();
                    cookiesResult = false;
                    login();
                    sidebarIcon
                            .withTimeoutOf(Duration.ofSeconds(30))
                            .waitUntilVisible();
                    takeDebugScreenshot("dashboard_loaded_after_emergency_login");
                    reportStep("DASHBOARD WAIT - Emergency Re-login SUCCESS",
                            "Dashboard loaded after emergency re-login. URL: " + getDriver().getCurrentUrl());
                } catch (Exception recoveryEx) {
                    takeDebugScreenshot("dashboard_emergency_login_FAILED");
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
    // takeDebugScreenshot
    // Takes a named screenshot and attaches it to the Serenity
    // HTML report using Serenity.takeScreenshot(). The name
    // appears as a label in the Jenkins report so you can see
    // exactly what the browser showed at each hook checkpoint.
    //
    // Naming convention used (visible in Jenkins report):
    //   01_before_login_SSO_page
    //   02_after_login_completed
    //   03_after_cookie_restore
    //   04_session_expired_logout_page    <- tells you session dropped
    //   05_after_recovery_login
    //   06_dashboard_loaded_hook_complete
    //   login_FAILED_attempt_1            <- tells you login failed
    //   login_retry_logout_page_attempt_1
    //   login_FINAL_FAILURE_all_retries_exhausted
    //   dashboard_FAILED_to_load          <- tells you page issue
    // =========================================================
    private void takeDebugScreenshot(String label) {
        // Saves PNG directly via WebDriver TakesScreenshot.
        // Serenity.recordReportData() / Serenity.takeScreenshot() both require
        // BaseStepListener which is NOT available inside @Before hooks in this
        // version of Serenity. Using WebDriver directly is the only reliable way.
        // Screenshots are saved to target/hook-screenshots/ and archived by Jenkins.
        // Add to Jenkinsfile: archiveArtifacts 'target/hook-screenshots/*.png'
        try {
            String fileTimestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("HHmmss"));
            String fileName = "target/hook-screenshots/HOOK_" + fileTimestamp + "_" + label + ".png";
            Files.createDirectories(Paths.get("target/hook-screenshots"));
            byte[] bytes = ((TakesScreenshot) getDriver()).getScreenshotAs(OutputType.BYTES);
            Files.write(Paths.get(fileName), bytes);
            log.info("=== [HOOK SCREENSHOT] " + label + " | " + fileName + " | URL: " + getDriver().getCurrentUrl());
        } catch (Exception e) {
            log.warn("[HOOK SCREENSHOT FAILED] " + label + " | " + e.getMessage());
        }
    }

    // =========================================================
    // reportStep
    // Adds a named step with description to the Serenity HTML
    // report using Serenity.reportThat(). These appear as green
    // info steps in the Jenkins report between the scenario steps,
    // showing exactly what the hook did at each checkpoint.
    //
    // In Jenkins report you will see:
    //   [HOOK] HOOK START - Fresh Login Path
    //   [HOOK] LOGIN ATTEMPT 1 of 3
    //   [HOOK] LOGIN - Email Entered
    //   [HOOK] LOGIN - Password Submitted
    //   [HOOK] LOGIN - TOTP Submitted
    //   [HOOK] LOGIN SUCCESS
    //   [HOOK] DASHBOARD WAIT - Started
    //   [HOOK] HOOK COMPLETE - Dashboard Ready
    //   --- then your scenario steps ---
    // =========================================================
    private void reportStep(String title, String detail) {
        // Serenity.recordReportData() and Serenity.reportThat() both require
        // BaseStepListener which is NOT registered during @Before hooks in this
        // Serenity version. They throw "CurrentListener is null" internally and
        // print a full ERROR stack trace that pollutes logs — even when caught.
        // SOLUTION: log-only approach. These logs appear in two places:
        //   1. Jenkins Console Output — searchable via === [HOOK] markers
        //   2. Serenity HTML report "Output" tab — Serenity captures slf4j
        //      output automatically per scenario into the Output tab.
        //      Open scenario in report -> click "Output" tab -> see all hooks.
        String timestamp = LocalDateTime.now().format(DateTimeFormatter.ofPattern("HH:mm:ss"));
        log.info("================================================");
        log.info("=== [HOOK] " + title);
        log.info("=== DETAIL : " + detail);
        log.info("=== TIME   : " + timestamp);
        log.info("================================================");
    }

    // =========================================================
    // deleteStaleCookieFile
    // =========================================================
    private void deleteStaleCookieFile() {
        try {
            java.nio.file.Path cookiePath = Paths.get("src/test/resources/cookies.ser");
            if (Files.exists(cookiePath)) {
                Files.delete(cookiePath);
                log.info("deleteStaleCookieFile: deleted stale cookies.ser.");
            } else {
                log.info("deleteStaleCookieFile: no stale cookies.ser found.");
            }
        } catch (Exception e) {
            log.warn("deleteStaleCookieFile: could not delete - " + e.getMessage());
        }
    }

    // =========================================================
    // isOnLogoutPage
    // =========================================================
    private boolean isOnLogoutPage() {
        try {
            String url = getDriver().getCurrentUrl();
            if (url != null && url.contains("docs.osttra.com/logout")) {
                log.warn("isOnLogoutPage: logout URL -> " + url);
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
    // =========================================================
    private void recoverFromLogoutPage() {
        try {
            log.info("recoverFromLogoutPage: clicking login-link...");
            clickHereToLoginAgain
                    .withTimeoutOf(Duration.ofSeconds(8))
                    .waitUntilVisible()
                    .click();
            withAction().pause(Duration.ofSeconds(3)).build().perform();
            log.info("recoverFromLogoutPage: success.");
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