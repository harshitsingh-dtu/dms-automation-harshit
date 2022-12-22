package stepDefinations;

import PageObjects.OrgManagementPageObject;
import io.cucumber.java.Before;
import net.serenitybdd.core.annotations.findby.By;
import net.serenitybdd.core.pages.PageObject;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class Hooks extends PageObject {
    OrgManagementPageObject orgManagementPageObject;
    Actions act=new Actions(getDriver());
    @Before
    public void beforeHook() throws InterruptedException {
        open();
        typeInto($("//input[@placeholder='Enter registered email id']"),"gydmfbsjoh@bear.com");
        $(By.xpath("//input[@id='mui-2']")).sendKeys("dummy_pass");
        $(By.xpath("//button[@type='submit']")).click();
        act.pause(Duration.ofSeconds(7)).build().perform();
    }


}
