package stepDefinations.DMS_Phase2Step;

import PageObjects.DocumentFrameworkPageObject.DocumentCountPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import lombok.extern.slf4j.Slf4j;

import java.time.Duration;
import java.util.List;
import java.util.Map;

@Slf4j
public class DMGS_8959_Step extends PageObject {
    DocumentCountPageObject documentCountPageObject;

    @And("User verifies {string} column is visible")
    public void user_verifies_column_visible_df(String columnName) {
        WebElementFacade col = find(By.xpath("//span[contains(text(), '" + columnName + "')]"));
        evaluateJavascript("arguments[0].scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'});", col);
        col.waitUntilVisible();
        Assert.assertTrue("Column '" + columnName + "' should be visible on Document Framework screen", col.isVisible());
        log.info("Verified column '" + columnName + "' is visible on DF screen");
    }

    @And("User verifies {string} filter is visible")
    public void user_verifies_filter_visible_df(String filterName) {
        WebElementFacade filter = find(By.xpath("//span[text()='" + filterName + "']/following::input[@placeholder='Select'][1]"));
        evaluateJavascript("arguments[0].scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'});", filter);
        filter.waitUntilVisible();
        Assert.assertTrue("Filter for '" + filterName + "' should be visible on Document Framework screen", filter.isVisible());
        log.info("Verified filter for '" + filterName + "' is visible on DF screen");
    }

    @Then("User verifies {string} is available in query fields")
    public void user_verifies_is_available_in_query_fields(String fieldName) {
        WebElementFacade selectFieldInput = find(By.xpath("//input[@placeholder='Select field']"));
        selectFieldInput.waitUntilVisible().click();
        withAction().sendKeys(fieldName).build().perform();
        withAction().pause(Duration.ofSeconds(1)).build().perform();
        WebElementFacade option = find(By.xpath("//div[@role='presentation']//*[text()='" + fieldName + "']"));
        Assert.assertTrue("Field '" + fieldName + "' should be available in the query builder fields options", option.isVisible());
        // Clean up the input to avoid side effects
        selectFieldInput.sendKeys(Keys.chord(Keys.CONTROL, "a"), Keys.BACK_SPACE);
        log.info("Verified field '" + fieldName + "' is available in Query Builder fields");
    }

    @Then("User verifies {string} column is visible on bulk edit page")
    public void user_verifies_column_visible_on_bulk_edit_page(String colName) {
        WebElementFacade col = find(By.xpath("//th[text()='" + colName + "']"));
        Assert.assertTrue("Column '" + colName + "' should be visible on bulk edit page", col.isVisible());
        log.info("Verified column '" + colName + "' is visible on bulk edit page");
    }

    @Then("User verifies {string} column is visible on Approval Request report")
    public void user_verifies_column_visible_on_approval_request(String colName) {
        WebElementFacade col = find(By.xpath("//div[contains(text(), '" + colName + "')]"));
        Assert.assertTrue("Column '" + colName + "' should be visible on Approval Request report", col.isVisible());
        log.info("Verified column '" + colName + "' is visible on Approval Request report");
    }

    @And("User verifies {string} filter is visible on Approval Request report")
    public void user_verifies_filter_visible_on_approval_request(String filterPlaceholder) {
        WebElementFacade filter = find(By.xpath("//input[@placeholder='" + filterPlaceholder + "']"));
        Assert.assertTrue("Filter '" + filterPlaceholder + "' should be visible on Approval Request report", filter.isVisible());
        log.info("Verified filter '" + filterPlaceholder + "' is visible on Approval Request report");
    }

    @Then("User verifies {string} column is visible on Documents Access Request report")
    public void user_verifies_column_visible_on_docs_access_request(String colName) {
        WebElementFacade col = find(By.xpath("//div[contains(text(), '" + colName + "')]"));
        Assert.assertTrue("Column '" + colName + "' should be visible on Documents Access Request report", col.isVisible());
        log.info("Verified column '" + colName + "' is visible on Documents Access Request report");
    }

    @And("User verifies {string} filter is visible on Documents Access Request report")
    public void user_verifies_filter_visible_on_docs_access_request(String filterPlaceholder) {
        WebElementFacade filter = find(By.xpath("//input[@placeholder='" + filterPlaceholder + "']"));
        Assert.assertTrue("Filter '" + filterPlaceholder + "' should be visible on Documents Access Request report", filter.isVisible());
        log.info("Verified filter '" + filterPlaceholder + "' is visible on Documents Access Request report");
    }

    @Then("User verifies {string} column is visible on Approval Agreements report")
    public void user_verifies_column_visible_on_approval_agreements(String colName) {
        WebElementFacade col = find(By.xpath("//table[@class='doc-table']//th[text()='" + colName + "']"));
        evaluateJavascript("arguments[0].scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'});", col);
        col.waitUntilVisible();
        Assert.assertTrue("Column '" + colName + "' should be visible on Approval Agreements report", col.isVisible());
        log.info("Verified column '" + colName + "' is visible on Approval Agreements report");
    }

    @And("User verifies {string} filter is visible on Approval Agreements report")
    public void user_verifies_filter_visible_on_approval_agreements(String filterName) {
        WebElementFacade filter = find(By.xpath("//th[contains(.,'" + filterName + "')]//input"));
        Assert.assertTrue("Filter for '" + filterName + "' should be visible on Approval Agreements report", filter.isVisible());
        log.info("Verified filter for '" + filterName + "' is visible on Approval Agreements report");
    }

    @Then("User verifies {string} column is visible in history report")
    public void user_verifies_column_visible_in_history_report(String colName) {
        WebElementFacade col = find(By.xpath("//th/div[contains(text(),'" + colName + "')]"));
        Assert.assertTrue("Column '" + colName + "' should be visible in Agreement History report", col.isVisible());
        log.info("Verified column '" + colName + "' is visible in history report");
    }

    @When("User opens Approval Agreements History report")
    public void ClickOnTheTrackButtonToOpenApprovalAgreementsHistory() {
        documentCountPageObject.clickFirstRowTrackButton();
    }

    @And("User verifies data is populated in the \"Last Updated By\" column")
    public void userVerifiesDataIsPopulatedInTheLastUpdatedByColumn() {
        String cellData = documentCountPageObject.getLastUpdatedByColumnData();
        Assert.assertNotNull("Regression Failure: The data cell was completely null!", cellData);
        Assert.assertFalse("Regression Failure: The filtered row returned an empty cell!", cellData.trim().isEmpty());
        Assert.assertTrue("Regression Failure: The populated data '" + cellData + "' does not look like a valid email address!",
                cellData.contains("@") && cellData.contains(".com"));
        log.info("Successfully verified populated email data in column: {}", cellData);
    }

    @When("^User applies filter on Document Screen$")
    public void userAppliesFilterOnDocumentScreen(DataTable dataTable) {
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            String columnName = row.get("Column Name");
            String filterValue = row.get("value");
            log.info("Filtering column '{}' by value: {}", columnName, filterValue);
            documentCountPageObject.applyFilterToColumn(columnName, filterValue);
        }
    }

}
