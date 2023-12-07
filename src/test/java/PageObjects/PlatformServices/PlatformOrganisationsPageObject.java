package PageObjects.PlatformServices;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;

import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Slf4j
@Data
public class PlatformOrganisationsPageObject extends PageObject {
    @FindBy(xpath = "//input[@placeholder='Search by Organisation name/ Parent LEI ID']")
    private WebElementFacade search_ByOrganisationName;
    @FindBy(xpath = "//label[text()='Last updated by']")
    private WebElementFacade filter_LastUpdatedBy;
    @FindBy(xpath = "//input[@placeholder='Start date & time']")
    private  WebElementFacade Filter_date;
    @FindBy(xpath = "//input[@placeholder='Search']")
    private  WebElementFacade filter_status;
    @FindBy(xpath = "//label[text()='Child LEIs']")
    private WebElementFacade tab_childLEIs;
    @FindBy(xpath = "//label[text()='Platform Users']")
    private WebElementFacade tab_platformUsers;
    @FindBy(xpath = "//div[text()='Parent LEI ID']")
    private WebElementFacade viewDetailScreen_column_parentLEIID;
    @FindBy(xpath = "//div[text()='Parent Org name']")
    private WebElementFacade viewDetailScreen_column_parentOrgName;
    @FindBy(xpath = "//div[text()='Active users']")
    private WebElementFacade viewDetailScreen_column_ActiveUsers;
    @FindBy(xpath = "//div[text()='Total users']")
    private WebElementFacade viewDetailScreen_column_TotalUsers;
    @FindBy(xpath = "//div[text()='Address']")
    private WebElementFacade viewDetailScreen_column_Adress;
    @FindBy(xpath = "//div[text()='Organisations type']")
    private WebElementFacade viewDetailScreen_column_Organisationstype;
    @FindBy(xpath = "//div[text()='Source application']")
    private WebElementFacade viewDetailScreen_column_Sourceapplication;
    @FindBy(xpath = "//div[text()='Legacy users']")
    private WebElementFacade viewDetailScreen_column_Legacyusers;
    @FindBy(xpath = "//div[text()='LEIs ID']")
    private WebElementFacade viewDetailScreen_column_LEIsID;
    @FindBy(xpath = "//div[text()='Legal entity name']")
    private WebElementFacade viewDetailScreen_column_Legalentityname;
    @FindBy(xpath = "//div[text()='Legal entity Address']")
    private WebElementFacade viewDetailScreen_column_LegalentityAddress;
    @FindBy(xpath = "//div[text()='Email id']")
    private WebElementFacade viewDetailScreen_column_Emailid;
    @FindBy(xpath = "//div[text()='Contact Number']")
    private WebElementFacade viewDetailScreen_column_ContactNumber;
    @FindBy(xpath = "//div[text()='Status']")
    private WebElementFacade viewDetailScreen_column_Status;
    @FindBy(xpath = "//div[text()='Password Status']")
    private WebElementFacade viewDetailScreen_column_PasswordStatus;
    @FindBy(xpath = "//div[text()=\"User's full name\"]")
    private WebElementFacade viewDetailScreen_column_Usersfullname;

    public void search__ByOrganisationName(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String, String> dataTable_map = data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {
            withAction().moveToElement(search_ByOrganisationName).click().sendKeys(dataTable.get("search")).pause(Duration.ofSeconds(6)).build().perform();
        }catch (Exception e){
            log.error("Unable to search "+e);
            Assert.fail();
        }
    }


}
