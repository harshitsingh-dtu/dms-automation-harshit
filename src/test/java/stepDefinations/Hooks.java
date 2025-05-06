package stepDefinations;

import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import de.taimos.totp.TOTP;
import io.cucumber.java.Before;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.annotations.Managed;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import net.serenitybdd.junit.runners.SerenityRunner;
import org.apache.commons.codec.binary.Base32;
import org.apache.commons.codec.binary.Hex;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.interactions.Actions;

import java.io.IOException;
import java.time.Duration;

@Slf4j
@RunWith(SerenityRunner.class)
public class Hooks extends PageObject {


    private String Email;
    private String Password;
    private OrgManagementPageObject orgManagementPageObject;
    private Actions act;
    ConfigFileReader configfileReader;

    @FindBy(xpath = "//input[@type='email']")
    private WebElementFacade username;

    @FindBy(xpath = "//div[text()='Sign in']")
    private WebElementFacade test;

    @FindBy(xpath = "//input[@placeholder='Password']")
    private WebElementFacade pass;
    @FindBy(xpath = "//*[@type='submit']")
    private static WebElementFacade submit;
    @FindBy(xpath = "//div[@id='idDiv_SAOTCS_HavingTrouble']/a")
    private WebElementFacade CantUseAuthenticator;
    @FindBy(xpath = "(//div[@class='table-row'])[2]")
    private WebElementFacade UseVerificationCode;
    @FindBy(xpath = "//input[@placeholder='Code']")
    private WebElementFacade TotpCode;
    @FindBy(xpath = "//input[@placeholder='Enter Email']")
    private WebElementFacade mail;


    @Managed
    WebDriver driver;

    @Before(order =1)
    public void loadCookies() {
        cookies.loadCookies(driver, configfileReader.getDataFromConfigFile("webdriver.base.url"));
    }
    @Before(order =2)
    public void beforeHookBrowserLaunch() throws IOException {
        open();
        login();
        cookies.saveCookies(driver);
    }

    public void login()
    {
        int retryCount = 3; // Set the maximum number of retries
        int attempts = 0;
        boolean success = false;

        while (attempts < retryCount && !success) {
            attempts++;
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            System.out.println("Attempt: " + attempts);
            try {
                $(username).click();
                $(username).sendKeys(configfileReader.getDataFromConfigFile("username"));
                $(submit).click();

                withAction().pause(Duration.ofSeconds(2)).build().perform();
                $(pass).sendKeys(configfileReader.getDataFromConfigFile("password"));
                $(submit).click();
                withAction().pause(Duration.ofSeconds(2)).build().perform();
                $(CantUseAuthenticator).click();
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                $(UseVerificationCode).click();
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                $(TotpCode).sendKeys(getTOTPCode(configfileReader.getDataFromConfigFile("secretKey")));
                $(submit).click();
                withAction().pause(Duration.ofSeconds(5)).build().perform();
                System.out.println("Code executed successfully.");
            } catch (NullPointerException e) {
                System.err.println("NullPointerException caught. Retrying...");
                withAction().pause(Duration.ofSeconds(2)).build().perform();
            } catch (Exception otherException) {
                System.err.println("An unexpected error occurred: " + otherException.getMessage());
                break; // Exit the loop for other exceptions
            }
        }

        if (!success) {
            System.out.println("Code failed after " + retryCount + " attempts.");
        }
    }

    private String getTOTPCode(String secretKey) {
        Base32 base32 = new Base32();
        byte[] bytes = base32.decode(secretKey);
        String hexKey = Hex.encodeHexString(bytes);
        return TOTP.getOTP(hexKey);
    }
}

