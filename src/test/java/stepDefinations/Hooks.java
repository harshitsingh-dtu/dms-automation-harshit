package stepDefinations;

import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import de.taimos.totp.TOTP;
import io.cucumber.java.After;
import io.cucumber.java.Before;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.apache.commons.codec.binary.Base32;
import org.apache.commons.codec.binary.Hex;
import org.openqa.selenium.interactions.Actions;

import java.io.IOException;
import java.time.Duration;

@Slf4j
@Data
public class Hooks extends PageObject {
    private ConfigFileReader configfileReader;

    private String Email;
    private String Password;
    private OrgManagementPageObject orgManagementPageObject;
    private Actions act;

    @FindBy(xpath = "//input[@type='email']")
    private WebElementFacade username;

    @FindBy(xpath = "//div[text()='Sign in']")
    private WebElementFacade test;

    @FindBy(xpath = "//input[@placeholder='Password']")
    private WebElementFacade pass;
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

//    @Before(order =1)
//    public void beforeLaunch() throws IOException {
//        open();
//        withAction().pause(Duration.ofSeconds(8)).build().perform();
//    }

    @Before(order = 2)
    public void beforeHookBrowserLaunch() throws IOException {
        open();
        withAction().pause(Duration.ofSeconds(8)).build().perform();
        try {
            if ($(username).isDisplayed()) {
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
            }
        } catch (NullPointerException e) {
//            getDriver().navigate().refresh();
//            getDriver().quit();
//            getDriver().get(configfileReader.getDataFromConfigFile("webdriver.base.url"));
//            login();
        }
    }

    public void login()
    {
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
    }

    private String getTOTPCode(String secretKey) {
        Base32 base32 = new Base32();
        byte[] bytes = base32.decode(secretKey);
        String hexKey = Hex.encodeHexString(bytes);
        return TOTP.getOTP(hexKey);
    }


//    @Before("@bulkedit")
//    public void beforeHook_bulkedit() throws IOException {
//
//        System.out.println("Tests are running on " +System.getProperty("ENV"));
//        open();
////        List<Cookie> cookies = CookieReader.readCookie();
//
//        getDriver().manage().deleteAllCookies();
//        for (Cookie cookie : cookies) {
//            getDriver().manage().addCookie(cookie);
//        }
//        act.pause(Duration.ofSeconds(20)).build().perform();
//        getDriver().navigate().refresh();
//
//
//        typeInto(username,configfileReader.getDataFromConfigFile("usernamebulkedit"));
//        $(pass).sendKeys(configfileReader.getDataFromConfigFile("passwordbulkedit"));
//        $(submit).click();
//        log.info("User is able to log into the website");
//        withAction().pause(Duration.ofSeconds(10)).build().perform();
//        getDriver().navigate().refresh();
//        withAction().pause(Duration.ofSeconds(3)).build().perform();
//    }

    // code to send an email
//    @After
//    public void afterHook() throws IOException {
//        final String SSL_FACTORY = "javax.net.ssl.SSLSocketFactory";
//        // Get a Properties object
//        Properties props = System.getProperties();
//        props.setProperty("mail.smtp.host", "smtp.gmail.com");
//        props.setProperty("mail.smtp.socketFactory.class", SSL_FACTORY);
//        props.setProperty("mail.smtp.socketFactory.fallback", "false");
//        props.setProperty("mail.smtp.port", "465");
//        props.setProperty("mail.smtp.socketFactory.port", "465");
//        props.put("mail.smtp.auth", "true");
//        props.put("mail.debug", "true");
//        props.put("mail.store.protocol", "pop3");
//        props.put("mail.transport.protocol", "smtp");
//        final String username = "abcd@osttra.com";//
//        final String password = "XXXX";
//        try{
//            Session session = Session.getDefaultInstance(props,
//                    new Authenticator(){
//                        protected PasswordAuthentication getPasswordAuthentication() {
//                            return new PasswordAuthentication(username, password);
//                        }});
//
//            // -- Create a new message --
//            Message msg = new MimeMessage(session);
//
//            // -- Set the FROM and TO fields --
//            msg.setFrom(new InternetAddress("xxxx@gmail.com"));
//            msg.setRecipients(Message.RecipientType.TO,
//                    InternetAddress.parse("user120@example.com",false));
//            msg.setSubject("Hello");
//            msg.setText("How are you");
////            msg.setSentDate(new Date());
//            Transport.send(msg);
//            System.out.println("Message sent.");
//        }catch (MessagingException e){
//            System.out.println("Erreur d'envoi, cause: " + e);
//        }
//    }
}
