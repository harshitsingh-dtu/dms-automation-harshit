package stepDefinations.ProductGroup;

import PageObjects.ProductGroup.ProductGroupAddNewPageObject;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class AddNewProductGroupPageStep extends PageObject {
    ProductGroupAddNewPageObject productGroupAddNewPageObject;
    @When("User clicks on search for the product group to add")
    public void user_clicks_on_search_for_the_product_group_to_add() {
        productGroupAddNewPageObject.clickProductGroupSearch_bar();
    }
    @Then("User Add New Product Line to the product group")
    public void user_add_new_product_line_to_the_product_group() {
        productGroupAddNewPageObject.clickAddNewProductGroup_AddProductLine();
    }
}
