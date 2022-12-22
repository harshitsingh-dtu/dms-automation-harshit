package base;


import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.*;

import java.util.NoSuchElementException;

public class BasePage extends PageObject {
    /******* Common Functionality ************/

    // Find Element
    public WebElementFacade getElement(String locator) {

        try {

            return find(getBy(locator));

        } catch (NoSuchElementException e) {

            e.getMessage();

        }

        return null;
    }
    private By getBy(String locator) {

        By by = null;

        try {

            if (locator.startsWith("id=")) {

                locator = locator.substring(3);
                by = By.id(locator);
            } else if (locator.startsWith("xpath=")) {

                locator = locator.substring(6);
                System.out.println(locator);
                by = By.xpath(locator);
            } else if (locator.startsWith("css=")) {

                locator = locator.substring(4);
                by = By.cssSelector(locator);
            } else if (locator.startsWith("name=")) {

                locator = locator.substring(5);
                by = By.name(locator);
            } else if (locator.startsWith("link=")) {

                locator = locator.substring(5);
                by = By.linkText(locator);
            }
            return by;

        } catch (Throwable t) {

            t.getMessage();
        }

        return null;

    }

    public void click(String locator) {
        //waitFor(getElement(locator)).waitUntilClickable().click();
        waitFor(getElement(locator)).click();
    }

    public void type(String locator, String value) {

        waitFor(getElement(locator)).sendKeys(value);
    }

    public String getText(String locator) {

        return waitFor(getElement(locator)).getText();
    }

    public void moveMouseTo(String locator) {

        WebElement moveTo = waitFor(getElement(locator));
        withAction().moveToElement(moveTo).perform();
    }
    public void scrollToWebElement(WebDriver driver, WebElementFacade  element)
    {
        JavascriptExecutor js = (JavascriptExecutor)driver;
        int y = element.getLocation().getY();
        js.executeScript("window.scrollBy(0,"+y+")", element);
    }

    public void dropdownSelect(String locator){
        getElement(locator).sendKeys(Keys.ARROW_DOWN, Keys.RETURN);
    }
}
