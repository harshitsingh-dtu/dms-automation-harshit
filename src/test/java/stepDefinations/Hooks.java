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

    @Before(order =1)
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

    @Before(order =2)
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

    public void login()
    {
        int retryCount = 2; // Set the maximum number of retries
        int attempts = 0;
        boolean success = false;
        while (attempts < retryCount && !success) {
            attempts++;
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            System.out.println("Attempt: " + attempts);
            try {
                username.waitUntilVisible().waitUntilClickable();
                $(username).click();
                $(username).sendKeys(configfileReader.getDataFromConfigFile("username"));
                $(login).click();
                withAction().pause(Duration.ofSeconds(5)).build().perform();
                if($(Important_Info_PopUp).isCurrentlyVisible())
                {
                    withAction().pause(Duration.ofSeconds(2)).build().perform();
                    $(CheckBox_tick).click();
                    withAction().pause(Duration.ofSeconds(2)).build().perform();
                    $(Accept_Button).click();
                    withAction().pause(Duration.ofSeconds(2)).build().perform();
                }
                $(pass).sendKeys(configfileReader.getDataFromConfigFile("password"));
                $(submit).click();
                withAction().pause(Duration.ofSeconds(2)).build().perform();
//                $(CantUseAuthenticator).click();
//                withAction().pause(Duration.ofSeconds(1)).build().perform();
//                $(UseVerificationCode).click();
//                withAction().pause(Duration.ofSeconds(1)).build().perform();
                $(TotpCode).sendKeys(getTOTPCode(configfileReader.getDataFromConfigFile("secretKey")));
                $(submit).click();
//                    cookies.saveCookies(getDriver());
                withAction().pause(Duration.ofSeconds(8)).build().perform();
                cookies.saveCookies(getDriver());
                System.out.println("Code executed successfully.");
                cookiesResult = true;
                break;
            } catch (NullPointerException e) {
                System.out.println("NullPointerException caught. Retrying..." + e);
                withAction().pause(Duration.ofSeconds(2)).build().perform();
            } catch (Exception otherException) {
                System.out.println("An unexpected error occurred: " + otherException.getMessage());
            }
        }

    }

    private String getTOTPCode(String secretKey) {
        Base32 base32 = new Base32();
        byte[] bytes = base32.decode(secretKey);
        String hexKey = Hex.encodeHexString(bytes);
        return TOTP.getOTP(hexKey);
    }
}
