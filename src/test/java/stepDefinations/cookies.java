package stepDefinations;

import org.openqa.selenium.Cookie;
import org.openqa.selenium.WebDriver;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Set;

public class cookies {

    private static final String COOKIE_FILE_PATH = "src/test/resources/cookies.ser";

    public static void saveCookies(WebDriver driver) {
        try (ObjectOutputStream oos = new ObjectOutputStream(Files.newOutputStream(Paths.get(COOKIE_FILE_PATH)))) {
            oos.writeObject(driver.manage().getCookies());
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @SuppressWarnings("unchecked")
    public static void loadCookies(WebDriver driver, String domainUrl) {
        File cookieFile = new File(COOKIE_FILE_PATH);
        if (!cookieFile.exists()) return;

        try (ObjectInputStream ois = new ObjectInputStream(Files.newInputStream(cookieFile.toPath()))) {
            Set<Cookie> cookies = (Set<Cookie>) ois.readObject();

            driver.get(domainUrl);  // Required before adding cookies

            for (Cookie cookie : cookies) {
                try {
                    driver.manage().addCookie(cookie);
                } catch (Exception e) {
                    // Skip individual invalid/expired cookies silently
                    System.out.println("Skipping cookie: " + cookie.getName() + " - " + e.getMessage());
                }
            }

            // FIX: Refresh AFTER adding cookies so the browser sends the session
            // cookies with the next request. Without this, driver.get(domainUrl)
            // above loaded the page WITHOUT cookies - the server already redirected
            // to the SSO login page before cookies were added. The refresh makes
            // the browser re-request the page WITH cookies, so if the session is
            // still valid the ODC dashboard loads directly instead of SSO login.
            driver.navigate().refresh();

        } catch (IOException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}