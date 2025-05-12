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
//            Set<Cookie> allCookies = driver.manage().getCookies();
//            for (Cookie cookie : allCookies) {
//                System.out.println("Inside for");
//                System.out.println("Domain: " + cookie.getDomain() + ", Name: " + cookie.getName() + ", Value: " + cookie.getValue());
//            }
//            System.out.println("Cookies saved ---- "+ driver.manage().getCookies());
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
                driver.manage().addCookie(cookie);
            }
        } catch (IOException | ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
}
