package PageObjects.CLOverride;

import Utilities.ConfigFileReader;
import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;

import java.text.SimpleDateFormat;
import java.time.Duration;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class CLOverridePageObject extends PageObject {
    Actions act = new Actions(getDriver());
    ConfigFileReader configFileReader = new ConfigFileReader();

    @FindBy(xpath = "//div[text()='CreditLink override']")
    private WebElementFacade CLOverrideTab;
    @FindBy(xpath = "//header[text()='Organisations']")
    private WebElementFacade CLOverridePage;
    @FindBy(xpath = "(//div[@class='lei-list-header']//input)[1]")
    private WebElementFacade CLOverrideDocTypeDD;
    @FindBy(xpath = "//div[@class='lei-list-header']//button[@title='Clear']")
    private WebElementFacade CLOverrideDocTypeDD_Clear;
    @FindBy(xpath = "(//div[@class='override-id-input']//input)[1]")
    private WebElementFacade PB_Override_Box;
    @FindBy(xpath = "//tbody//button[@title='Clear']")
    private WebElementFacade Clear_textBox;

    @FindBy(xpath = "(//button[@aria-label='Edit'])[1]")
    private WebElementFacade PB_Override_SaveIcon;
    @FindBy(xpath = "(//button[@aria-label='History'])[1]")
    private WebElementFacade PB_Override_AuditIcon;
    @FindBy(xpath = "//*[text()='CL Override History']")
    private WebElementFacade CL_OverrideHistoryScreen;
    @FindBy(xpath = "(//table[@class='audit-table']//tbody//tr)[1]//td[3]")
    private WebElementFacade CL_OverrideUpdatedByFirstRow;
    @FindBy(xpath = "//li[span[text()='PB Override ID']]")
    private WebElementFacade CL_OverrideEventChangesFirstRow;


    public void selectDocType(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);

        //clearing Drop Down Value
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });", CLOverrideDocTypeDD);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        CLOverrideDocTypeDD.click();
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        CLOverrideDocTypeDD_Clear.click();

        //Entering the DocType Value in Drop-Down
        withAction().moveToElement(CLOverrideDocTypeDD).click().sendKeys(dataTable.get("Doc Type")).sendKeys(Keys.ARROW_DOWN).sendKeys(Keys.ENTER);
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }

    public String getCurrentTimeStamp()
        {
            Calendar cal = Calendar.getInstance();
            SimpleDateFormat dateFormat = new SimpleDateFormat("d MMMM yyyy HH");
            return dateFormat.format(cal.getTime());
        }
    public void enterTextInPB(String text) {
        //generating a unique name
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",PB_Override_Box);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        if (Clear_textBox.isCurrentlyVisible()) {
            Clear_textBox.click();
        }
        withAction().moveToElement(PB_Override_Box).click().sendKeys(text+" "+getCurrentTimeStamp()).build().perform();
        withAction().pause(Duration.ofSeconds(1)).build().perform();

    }
    public void removeTextInPB() {
        //generating a unique name
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",PB_Override_Box);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        if (Clear_textBox.isCurrentlyVisible()) {
            Clear_textBox.click();
        }
    }

    public boolean ValidateDataInHistoryTab(DataTable table) {
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable = data.get(0);

        if(dataTable.get("Event Changes").contains("PB Override ID was Added")) {
            //EventChanges
            String baseExpected = dataTable.get("Event Changes");
            int lastQuoteIndex = baseExpected.lastIndexOf("'");
            String expectedWithTimestamp = baseExpected.substring(0, lastQuoteIndex)
                    + " " + getCurrentTimeStamp() + "'";

            // Perform the checks
            boolean isUpdatedByCorrect = CL_OverrideUpdatedByFirstRow.getText().equalsIgnoreCase(dataTable.get("Updated By"));
            boolean isEventChangesCorrect = CL_OverrideEventChangesFirstRow.getText().equalsIgnoreCase(expectedWithTimestamp);

            // Returns true only if BOTH conditions are met
            return isUpdatedByCorrect && isEventChangesCorrect;
        }
        else {
            // Perform the checks
            boolean isUpdatedByCorrect = CL_OverrideUpdatedByFirstRow.getText().equalsIgnoreCase(dataTable.get("Updated By"));
            boolean isEventChangesCorrect = CL_OverrideEventChangesFirstRow.getText().equalsIgnoreCase(dataTable.get("Event Changes"));
            return isUpdatedByCorrect && isEventChangesCorrect;
        }
    }

}