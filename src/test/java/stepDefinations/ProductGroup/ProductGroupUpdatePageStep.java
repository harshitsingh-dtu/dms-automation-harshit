package stepDefinations.ProductGroup;

import PageObjects.ProductGroup.ProductGroupUpdatePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class ProductGroupUpdatePageStep extends PageObject {
    ProductGroupUpdatePageObject productGroupUpdatePageObject;
    @When("User clicks on search for the product group to update")
    public void user_clicks_on_search_for_the_product_group_to_update(DataTable table) {
        productGroupUpdatePageObject.clickProductGroupSearch_bar(table);
    }
    @When("Clicks on update button")
    public void clicks_on_update_button() {
        productGroupUpdatePageObject.clickProductGroupUpdate_btn();
    }
    @Then("User update the product line to update the group")
    public void user_update_the_product_line_to_update_the_group() {
        productGroupUpdatePageObject.clickUpdateProductGroup_AddProductLine();
    }
    @Then("Clicks on Submit Button")
    public void clicks_on_submit_button() {
        productGroupUpdatePageObject.submit_btn();
    }
}
