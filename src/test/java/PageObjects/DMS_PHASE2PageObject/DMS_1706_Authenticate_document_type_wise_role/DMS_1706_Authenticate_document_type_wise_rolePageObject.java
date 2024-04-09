package PageObjects.DMS_PHASE2PageObject.DMS_1706_Authenticate_document_type_wise_role;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data

public class DMS_1706_Authenticate_document_type_wise_rolePageObject extends PageObject {

    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organizationName_box;

    @FindBy(xpath = "//div[text()='No options']")
    private WebElementFacade noOptions;

    @FindBy(xpath = "//button[text()='View']")
    private WebElementFacade view_button;

    @FindBy(xpath = "//p[text()='Showing all document templates']")
    private WebElementFacade documentTemplate_screen;

    @FindBy(xpath = "//button[text()='+ Create New Template']")
    private WebElementFacade createNewTemplate_btn;

    public void user_fills_the_organization_name(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            organizationName_box.waitUntilClickable();
            withAction().moveToElement(organizationName_box).click().sendKeys(dataTable.get("Organization name")).pause(Duration.ofSeconds(2)).build().perform();
            withAction().pause(Duration.ofSeconds(2)).build().perform();
        }
        catch (Exception e){
            log.error("Unable to fill in the organisation name -->"+e);
            Assert.fail();
        }
    }
}
