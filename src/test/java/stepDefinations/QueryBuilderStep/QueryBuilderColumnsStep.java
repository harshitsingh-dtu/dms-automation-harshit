package stepDefinations.QueryBuilderStep;

import PageObjects.QueryBuilder.QueryBuilderColumnsPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import java.time.Duration;
public class QueryBuilderColumnsStep extends PageObject {
    QueryBuilderColumnsPageObject queryBuilderColumnsPageObject;
    @When("User is able to select Columns Selections")
    public void user_is_able_to_select_columns_selections() {
        queryBuilderColumnsPageObject.selectColumns();
    }
    @Then("User Enter the required column to be selected")
    public void user_enter_the_required_column_to_be_selected(DataTable table) {
        queryBuilderColumnsPageObject.selectSearchBar();
        queryBuilderColumnsPageObject.columnText_search(table);
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }
    @And("User verifies the same column in the document screen")
    public void user_verifies_the_same_column_in_the_document_screen(DataTable table) {
        queryBuilderColumnsPageObject.verifyColumn(table);
    }
}
