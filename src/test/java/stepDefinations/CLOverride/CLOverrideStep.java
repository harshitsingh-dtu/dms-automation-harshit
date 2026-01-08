package stepDefinations.CLOverride;

import PageObjects.CLOverride.CLOverridePageObject;
import PageObjects.Documents.DocumentPageObject;
import PageObjects.OrgManagement.OrgManagementPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.List;

@Slf4j
public class CLOverrideStep extends PageObject {
    DocumentPageObject documentPageObject;
    CLOverridePageObject CLOverridePageObject;
    OrgManagementPageObject OrgManagementPageObject;

    @Given("User is on the CL override screen")
    public void user_is_on_the_CLOverride_update_screen() {
        documentPageObject.clickMenuButton();
        OrgManagementPageObject.getOrganization_btn().waitUntilClickable();
        OrgManagementPageObject.getOrganization_btn().click();
        CLOverridePageObject.getCLOverrideTab().waitUntilClickable();
        CLOverridePageObject.getCLOverrideTab().click();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
    }
    @Given("User validates the CL override Page")
    public void user_is_on_the_organization_update_screen() {
        Assert.assertTrue(CLOverridePageObject.getCLOverridePage().isDisplayed());
    }
    @Given("User will select the Doc type for CL Overrride")
    public void user_selectDocType(DataTable table) {
        CLOverridePageObject.selectDocType(table);
    }
    @Then("User Enters the text PB Column")
    public void enterTextInPB(String text) {
        CLOverridePageObject.enterTextInPB(text);
    }
    @Given("User clicks on Save button for PB Override")
    public void user_save_Changes_on_the_PB_Override() {
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",CLOverridePageObject.getPB_Override_SaveIcon());
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        CLOverridePageObject.getPB_Override_SaveIcon().click();
    }
    @Then("User clicks on Audit button for CL Override")
    public void user_ClickOnAudiButton() {
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",CLOverridePageObject.getPB_Override_AuditIcon());
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        CLOverridePageObject.getPB_Override_AuditIcon().click();
    }
    @Then("User Validates the CL Override Audit history Screen")
    public void user_Validate_CL_OverrideScreen() {
        getJavascriptExecutorFacade().executeScript("arguments[0].scrollIntoView({ block: 'center', inline: 'center' });",CLOverridePageObject.getCL_OverrideHistoryScreen());
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        Assert.assertTrue(CLOverridePageObject.getCL_OverrideHistoryScreen().isDisplayed());
    }
    @Then("User Validates the data on Cl Override Audit history Screen")
    public void user_Validate_Audit_HistoryData(DataTable table) {
        Assert.assertTrue(CLOverridePageObject.ValidateDataInHistoryTab(table));
    }
    @Then("User removes the PB value")
    public void user_remove_the_OverrideID() {
        CLOverridePageObject.removeTextInPB();
        withAction().pause(Duration.ofSeconds(10)).build().perform();
    }
}