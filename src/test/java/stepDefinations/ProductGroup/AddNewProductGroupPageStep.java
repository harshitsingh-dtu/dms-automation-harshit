package stepDefinations.ProductGroup;

import PageObjects.ProductGroup.ProductGroupAddNewPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class AddNewProductGroupPageStep extends PageObject {
    ProductGroupAddNewPageObject productGroupAddNewPageObject;
    @When("User clicks on search for the product group to add")
    public void user_clicks_on_search_for_the_product_group_to_add(DataTable table) {
        productGroupAddNewPageObject.clickProductGroupSearch_bar(table);
    }
    @Then("User Add Asset Class, Product Family, Product to the product group")
    public void user_add_new_product_line_to_the_product_group(DataTable table) {
        productGroupAddNewPageObject.clickAddNewProductGroup_AddAssetClass(table);
        productGroupAddNewPageObject.clickAddNewProductGroup_AddProductFamily(table);
        productGroupAddNewPageObject.clickAddNewProductGroup_AddProduct(table);
        productGroupAddNewPageObject.addProductLine_btn();
    }
    @Then("User Add Asset Class, Product Family, Product to the Auth Scope")
    public void user_asset_Details(DataTable table) {
        productGroupAddNewPageObject.clickAddNewProductGroup_AddAssetClass(table);
        productGroupAddNewPageObject.clickAddNewProductGroup_AddProductFamily(table);
        productGroupAddNewPageObject.clickAddNewProductGroup_AddProduct(table);
    }
}
