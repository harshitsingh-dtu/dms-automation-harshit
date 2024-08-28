package stepDefinations;

import PageObjects.Login.LoginPageObject;
import PageObjects.OrgManagement.OrgManagementPageObject;
import Utilities.ConfigFileReader;
import Utilities.CookieReader;
import io.cucumber.java.After;
import io.cucumber.java.Before;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Cookie;
import org.openqa.selenium.interactions.Actions;

//import javax.activation.DataHandler;
//import javax.activation.DataSource;
//import javax.activation.FileDataSource;
//import javax.mail.*;
//import javax.mail.internet.InternetAddress;
//import javax.mail.internet.MimeBodyPart;
//import javax.mail.internet.MimeMessage;
//import javax.mail.internet.MimeMultipart;
import java.io.IOException;
import java.time.Duration;
import java.util.List;
import java.util.Properties;
import java.io.IOException;
import java.time.Duration;
import java.util.List;

@Slf4j
@Data
public class Hooks extends PageObject {
    LoginPageObject loginPageObject;
    ConfigFileReader configfileReader = new ConfigFileReader();
    private String Email;
    private String Password;
    OrgManagementPageObject orgManagementPageObject;
    Actions act = new Actions(getDriver());
    @FindBy(xpath = "//input[@placeholder='Enter registered email id']")
    private WebElementFacade username;

    @FindBy(xpath = "//input[@id='mui-2']")
    private WebElementFacade pass;
    @FindBy(xpath = "//button[@type='submit']")
    private WebElementFacade submit;

    public WebElementFacade getUsername() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return username;
    }

    public WebElementFacade getSubmit() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return submit;
    }

    @FindBy(xpath = "//input[@placeholder='Enter Email']")
    private WebElementFacade mail;

    @Before
    public void beforeHookBrowserLaunch() throws IOException {
        open();
//        List<Cookie> cookies = CookieReader.readCookie();
//
//        getDriver().manage().deleteAllCookies();
//        for (Cookie cookie : cookies) {
//            getDriver().manage().addCookie(cookie);
//        }
        act.pause(Duration.ofSeconds(3)).build().perform();
//        getDriver().navigate().refresh();
//
//
//        typeInto(username,configfileReader.getDataFromConfigFile("username"));
//        $(pass).sendKeys(configfileReader.getDataFromConfigFile("password"));
//        $(submit).click();
        log.info("User is able to log into the website");
    }
    @Before("@bulkedit")
    public void beforeHook_bulkedit() throws IOException {

        System.out.println("Tests are running on " +System.getProperty("ENV"));
        open();
//        List<Cookie> cookies = CookieReader.readCookie();
//
//        getDriver().manage().deleteAllCookies();
//        for (Cookie cookie : cookies) {
//            getDriver().manage().addCookie(cookie);
//        }
        act.pause(Duration.ofSeconds(20)).build().perform();
        getDriver().navigate().refresh();


        typeInto(username,configfileReader.getDataFromConfigFile("usernamebulkedit"));
        $(pass).sendKeys(configfileReader.getDataFromConfigFile("passwordbulkedit"));
        $(submit).click();
        log.info("User is able to log into the website");



    }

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
