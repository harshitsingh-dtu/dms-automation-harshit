package PageObjects.Approval;

import PageObjects.DocumentTemplate.DocumentTemplateCreatePageObject;
import Utilities.ConfigFileReader;
import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.By;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.apache.commons.lang3.RandomStringUtils;
import org.awaitility.Awaitility;
import org.junit.Assert;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;
import java.time.Duration;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
@Slf4j
@Data
public class ApprovalgroupCreatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    ConfigFileReader configFileReader=new ConfigFileReader();
    @FindBy(xpath = "//button[text()='+ Create Approval Group']")
    private WebElementFacade createnew_btn;
    @FindBy(xpath = "//button[text()='Next']")
    private WebElementFacade next_btn;
    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organizationname_box;
    @FindBy(xpath = "//input[@placeholder='Select Doc Type']")
    private WebElementFacade doc_type_box;
    @FindBy(xpath = "//input[@placeholder='Select Org Type']")
    private WebElementFacade orgtype_box;
    @FindBy(xpath = "//div[text()='Select Leis']    ")
    private WebElementFacade leiname_box;
    @FindBy(xpath = "//input[@placeholder='Enter group name']")
    private WebElementFacade groupname_box;
    @FindBy(xpath = "//input[@placeholder='Search by group name']")
    private WebElementFacade Searchbar;
    @FindBy(xpath = "//table/tbody//td[1]")
    private WebElementFacade approvalGroupName;
    @FindBy(xpath = "//button[text()='Cancel']")
    private WebElementFacade cancel_btn;
    @FindBy(xpath = "//div[text()='Approval groups']")
    private WebElementFacade approvalGroupPage;
    @FindBy(xpath = "//div[text()='Group name already exists.']")
    private WebElementFacade alert_approval_group_exists;

    @FindBy(xpath = "//div[text()='Group name']//following-sibling::input")
    private WebElementFacade UpdateGroupName_Field;
    @FindBy(xpath = "//button[text()='+ Create Approval Group']")
    private WebElementFacade Create_approval_grp;




    static StringBuilder randomStr;
    public void clickcreatenew_btn(){
        try {createnew_btn.waitUntilClickable();
            createnew_btn.click();}
        catch (NoSuchElementException e){log.error("Create new button not found -->"+e);
            Assert.fail();}
    }
    public void user_fills_the_group_name(DataTable groupname){
        List<Map<String, String>> data = groupname.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {groupname_box.waitUntilClickable();
            withAction().moveToElement(groupname_box).click().sendKeys(dataTable.get("group name")).pause(Duration.ofSeconds(5)).build().perform();
        }
        catch (Exception e){log.error("user is unable to input the group name -->"+e);
            Assert.fail();}
    }
    public void user_generates_unique_group_name(DataTable groupname){
        List<Map<String, String>> data = groupname.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        randomStr =  DocumentTemplateCreatePageObject.randomStringGenerator();
        String fullGroupName = dataTable.get("group name")+randomStr;
        try {
            groupname_box.waitUntilClickable();
            groupname_box.type(fullGroupName);
            net.serenitybdd.core.Serenity.setSessionVariable("STORED_APPROVAL_GROUP_NAME").to(fullGroupName);
            log.info("Saved unique approval group name to session: " + fullGroupName);
        }
        catch (Exception e){log.error("user is unable to input the group name -->"+e);
            Assert.fail();}
    }
    public String validates_group_name(List<String> approvalgroup){
        approvalGroupPage.waitUntilVisible();
        Searchbar.waitUntilClickable().type(approvalgroup.get(1)+randomStr);
        approvalGroupName.waitUntilVisible();
        act.pause(Duration.ofSeconds(3)).build().perform();
        return(approvalgroup.get(1)+randomStr);
    }

    public void user_fills_the_organization_name(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {organizationname_box.waitUntilClickable();
            withAction().moveToElement(organizationname_box).click().sendKeys(dataTable.get("organisation name")).pause(Duration.ofSeconds(2)).sendKeys(Keys.DOWN,Keys.ENTER).pause(Duration.ofSeconds(2)).build().perform();
        }
        catch (Exception e){
            log.error("Unable to fill in the organisation name -->"+e);
            Assert.fail();
        }
    }

    public void user_fills_the_doc_type(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {doc_type_box.waitUntilClickable();
            act.moveToElement(doc_type_box).click().sendKeys(dataTable.get("doc type")).pause(Duration.ofSeconds(2)).sendKeys(Keys.DOWN,Keys.ENTER).pause(Duration.ofSeconds(2)).build().perform();
        }
        catch (Exception e){
            log.error("Unable to fill in the Doc type -->"+e);
            // Assert.fail();
        }
    }

    public void user_fills_the_leis(DataTable leis) {
        List<Map<String, String>> data = leis.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {leiname_box.waitUntilClickable();
            act.moveToElement(leiname_box).click().pause(Duration.ofSeconds(2)).sendKeys(dataTable.get("LEI's"),Keys.DOWN,Keys.RETURN).build().perform();}
        catch (Exception e){
            log.error("Unable to fill in the LEI name -->"+e);
            Assert.fail();
        }
    }
    public void user_fills_the_org_type(DataTable orgtype){
        List<Map<String, String>> data = orgtype.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try {orgtype_box.waitUntilClickable();
            act.moveToElement(orgtype_box).click().pause(Duration.ofSeconds(2)).sendKeys(dataTable.get("org type"),Keys.DOWN,Keys.RETURN).build().perform();}
        catch (Exception e){
            log.error("Unable to fill in the Org type -->"+e);
            Assert.fail();
        }
    }
    public void clicks_on_next(){
        try {next_btn.waitUntilClickable();
            next_btn.click();
        }
        catch (Exception e){
            log.error("Unable to move to the next screen -->"+e);
            Assert.fail();
        }
    }
    public void user_updatesApprovalGroupName(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);

        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",UpdateGroupName_Field);
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        UpdateGroupName_Field.click();
        UpdateGroupName_Field.clear();
        UpdateGroupName_Field.sendKeys(dataTable.get("Approval Group Name"));
        withAction().pause(Duration.ofSeconds(1)).build().perform();
    }

    public void validateNoOfUsersForApprovalGroup(String baseGroupName, int expectedCount) {

        String rowXpath =
                "//table//tbody/tr[td[starts-with(normalize-space(),'" + baseGroupName + "')]]";
        String usersCountXpath = rowXpath + "/td[6]";
        Awaitility.await()
                .atMost(Duration.ofSeconds(15))
                .pollInterval(Duration.ofSeconds(1))
                .untilAsserted(() -> {
                    WebElementFacade row =
                            find(By.xpath(rowXpath))
                                    .waitUntilVisible();
                    WebElementFacade usersCountCell =
                            row.find(By.xpath("./td[6]"))
                                    .waitUntilVisible();
                    getJavascriptExecutorFacade().executeScript(
                            "arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",
                            usersCountCell
                    );
                    String actualValue = usersCountCell.getText().trim();
                    if (!String.valueOf(expectedCount).equals(actualValue)) {
                        throw new AssertionError(
                                "No. of users mismatch for Approval Group starting with [" +
                                        baseGroupName + "]. Expected: " + expectedCount +
                                        ", Actual: " + actualValue
                        );
                    }
                });
    }
    public void validateGroupNameMaxLength() {
        WebElementFacade groupNameInput = find(By.xpath("//input[@data-testid='group-name-input']"));
        groupNameInput.waitUntilVisible();
        groupNameInput.clear();
        groupNameInput.sendKeys(RandomStringUtils.randomAlphabetic(256));
        int actualLength = groupNameInput.getValue().length();
        if (actualLength > 255) {
            throw new AssertionError("Approval group name field accepts more than 255 characters.");
        } else {
            log.info("Approval group name field correctly restricts input to 255 characters.");
        }
    }

}