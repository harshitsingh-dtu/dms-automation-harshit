package stepDefinations.ProductGroup;

import PageObjects.Document.DocumentPageObject;
import PageObjects.ProductGroup.ProductGroupCreatePageObject;
import PageObjects.ProductGroup.ProductGroupValidationPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class ProductGroupCreateWorkflowPageStep extends PageObject {
    Actions act=new Actions(getDriver());
    DocumentPageObject documentPageObject;
    ProductGroupValidationPageObject productGroupValidationPageObject;
    ProductGroupCreatePageObject productGroupCreatePageObject;
    @Given("^User is on the Dashboard page and navigate to Product Group$")
    public void user_is_on_the_dashboard_page_and_navigate_to_product_group() {
        documentPageObject.clickMenuButton();
        act.pause(Duration.ofSeconds(5)).build().perform();
        productGroupValidationPageObject.clickProductGroupTab();
    }
    @When("^User clicks on Create Product Group$")
    public void user_clicks_on_create_product_group() {
        productGroupCreatePageObject.clickCreateProductGroup();
    }
    @And("^Enters the new (.*)$")
    public void enters_the_new_product_group_name(String productgroupname) {
        productGroupCreatePageObject.productGroupName(productgroupname);
    }
    @And("^Select the (.*)$")
    public void select_the_organisation(String organizationname) {
        productGroupCreatePageObject.Organisation(organizationname);
    }
    @Then("^Select (.*) asset class in Auth Products$")
    public void select_asset_class_in_auth_products(String AssetClass) {
        productGroupCreatePageObject.AssetClass(AssetClass);
    }
    @Then("^Select (.*) product family in Auth Products$")
    public void select_product_family_in_auth_products(String ProductFamily) {
        productGroupCreatePageObject.ProductFamily(ProductFamily);
    }
    @And("^Select (.*) in Auth Product$")
    public void select_product_in_auth_product(String Product) {
        productGroupCreatePageObject.Product(Product);
    }
    @Then("^Click on Add Product Line$")
    public void click_on_add_product_line() {
        productGroupCreatePageObject.AddProductLine();
    }
    @And("^Click on Submit$")
    public void click_on_submit() {
        productGroupCreatePageObject.Submit_btn();
    }
    @And("^verifies the Product Group$")
    public void verifies_the_product_group() {
        productGroupCreatePageObject.ProductGroupText();
    }

}
