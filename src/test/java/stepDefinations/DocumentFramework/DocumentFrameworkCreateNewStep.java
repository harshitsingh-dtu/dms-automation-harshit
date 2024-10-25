package stepDefinations.DocumentFramework;

import PageObjects.DocumentFrameworkPageObject.DocumentFrameworkPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;
import java.util.List;

public class DocumentFrameworkCreateNewStep extends PageObject {
    DocumentFrameworkPageObject DocumentFrameworkPageObject;
    DocumentPageObject DocumentPageObject;

    @Given("User is on Document Framework Page")
    public void user_is_on_document_Framework_page() {
        withAction().pause(Duration.ofSeconds(10)).build().perform();
        DocumentPageObject.clickMenuButton();
        DocumentFrameworkPageObject.getDocument_tab().click();
        DocumentFrameworkPageObject.getDocument_Framework_tab().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(DocumentFrameworkPageObject.getDocument_Framework_Page().isDisplayed());
    }
    @And("user will select Column Values on Document Framework screen")
    public void user_will_select_LEIsfor_the_filter(DataTable table){
        DocumentFrameworkPageObject.filterAndSelectColumnValues_DF(table);
    }
    @Then("User validates the Document Framework status as approved")
    public void user_refresh_and_Validate() {
        DocumentFrameworkPageObject.refresh_and_validateStatus();
    }
    @Then("^User will use drag and drop option required for approval sequence in DF$")
    public void user_will_use_drag_and_drop_option_required_for_approval_sequence_and_click_next() {
        DocumentFrameworkPageObject.selectApprovalWorkflow();
    }
}