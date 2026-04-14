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

    //non-fed pop up screen
    @FindBy(xpath = "//h2[text()='Important Information']")
    private WebElementFacade Important_Info_PopUp;
    @FindBy(xpath = "//div[@class='t-checkbox']")
    private WebElementFacade CheckBox_tick;
    @FindBy(xpath = "//button[contains(text(),'I understand')]")
    private WebElementFacade Accept_Button;


    static WebDriver driver;
    static boolean cookiesResult= false;

    private static boolean globalSetupDone = false;

    @Before(value = "not @PureApi", order =1)
    public static void globalSetup() {
        if (!globalSetupDone) {
            try{
                Hooks obj = new Hooks();
                obj.open();
                WebElementFacade dummy = (WebElementFacade) driver.findElement(By.xpath("//input[@type='email']"));
                String abc = dummy.getShadowRoot().toString();
                System.out.println("Performing global setup once before all features..."+abc);
                dummy.waitUntilVisible();
                dummy.waitUntilClickable();
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", dummy);
                globalSetupDone = true;
            }
            catch (Exception e) {
                System.out.println("Throwing exception"+ e);
            }
        }
    }

    @Before(value = "not @PureApi", order =2)
    public void beforeHookBrowserLaunch() throws IOException {
        if(!cookiesResult)
        {
            open();
            withAction().pause(Duration.ofSeconds(10)).build().perform();
            login();
            withAction().pause(Duration.ofSeconds(10)).build().perform();
        }
        else{
            cookies.loadCookies(getDriver(), configfileReader.getDataFromConfigFile("webdriver.base.url"));
            open();
            withAction().pause(Duration.ofSeconds(5)).build().perform();
        }

    }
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

                // 4. Handle TOTP based on the original logic (if popup didn't appear)
                if (!popupHandled) {
                    TotpCode.withTimeoutOf(Duration.ofSeconds(15)).waitUntilVisible().waitUntilClickable();
                    TotpCode.clear();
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
                    log.info("Refreshing the page to retry...");
                    getDriver().navigate().refresh();
                    withAction().pause(Duration.ofSeconds(3)).build().perform();
                }
            }
        }

        // Fail the test entirely if all retries are exhausted
        if (!success) {
            org.junit.Assert.fail("Failed to login securely after " + retryCount + " attempts.");
        }
    }

    private String getTOTPCode(String secretKey) {
        Base32 base32 = new Base32();
        byte[] bytes = base32.decode(secretKey);
        String hexKey = Hex.encodeHexString(bytes);
        return TOTP.getOTP(hexKey);
    }
}
