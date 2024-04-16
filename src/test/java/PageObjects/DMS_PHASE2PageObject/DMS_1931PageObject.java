package PageObjects.DMS_PHASE2PageObject;

import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

@Data
@Slf4j
public class DMS_1931PageObject extends PageObject {
    Random random = new Random();

    @FindBy(xpath = "//*[@placeholder='Select Doc type']")
    private WebElementFacade selectDocType;
    @FindBy(xpath = "//*[@role='presentation']//ul//li")
    private List<WebElementFacade> doctype_filter_list;
    @FindBy(xpath = "//*[@placeholder='Select Orgtype']")
    private WebElementFacade selectActingAs;
    @FindBy(xpath = "//*[@role='presentation']//ul//li")
    private List<WebElementFacade> actingAs_filter_list;
    public void select_random_doctype(){
        try{
            List<String> doctype=new ArrayList<>();
            selectDocType.waitUntilVisible();
            withAction().moveToElement(selectDocType).click().build().perform();
            int randomIndex = random.nextInt(doctype_filter_list.size());
            withAction().moveToElement(selectDocType).sendKeys(doctype_filter_list.get(randomIndex)).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

        }
        catch (Exception e){
            log.info("Unable to select Document type-->"+e);
            Assert.fail();
        }
    }
    public void select_random_actingAs(){
        try{
            List<String> doctype=new ArrayList<>();
            selectActingAs.waitUntilVisible();
            withAction().moveToElement(selectActingAs).click().build().perform();
            int randomIndex = random.nextInt(actingAs_filter_list.size());
            withAction().moveToElement(selectActingAs).sendKeys(actingAs_filter_list.get(randomIndex)).pause(Duration.ofSeconds(2)).sendKeys(Keys.ARROW_DOWN,Keys.RETURN).build().perform();

        }
        catch (Exception e){
            log.info("Unable to select Document type-->"+e);
            Assert.fail();
        }
    }
}
