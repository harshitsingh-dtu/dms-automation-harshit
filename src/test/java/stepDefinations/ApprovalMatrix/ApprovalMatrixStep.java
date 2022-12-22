package stepDefinations.ApprovalMatrix;

import PageObjects.ApprovalMatrixPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class ApprovalMatrixStep extends PageObject {
    ApprovalMatrixPageObject approvalMatrixPageObject;

    @Given("^user is on approval matrix listing screen$")
    public void user_is_on_approval_matrix_listing_screen() throws Throwable {
        approvalMatrixPageObject.navigateToApprovalMatrixListingScreen();
    }
    @Then("^user will be able to see create approval matrix button$")
    public void user_will_be_able_to_see_create_approval_matrix_button() throws Throwable {
        approvalMatrixPageObject.checkifcreateApprovalMatrixbtn();
    }
    @And("^user will be able to see search bar$")
    public void user_will_be_able_to_see_search_bar() throws Throwable {
        approvalMatrixPageObject.checkifsearchbar();
    }

    @And("^user will be able to see organization name, LEIs name, org type, doc type, created on, action$")
    public void user_will_be_able_to_see_organization_name_leis_name_org_type_doc_type_created_on_action() throws Throwable {
        approvalMatrixPageObject.checkifAllcolumns();
    }

    @And("^user will be able to see update button$")
    public void user_will_be_able_to_see_update_button() throws Throwable {
        approvalMatrixPageObject.checkifupdatebtn();
    }
    @When("^user seaches for a approval matrix$")
    public void user_seaches_for_a_approval_matrix() throws Throwable {
        approvalMatrixPageObject.searchapprovalMatrix();
    }

    @Then("^corresponding search is shown on the listing page$")
    public void corresponding_search_is_shown_on_the_listing_page() throws Throwable {

    }
    @Then("^check if create approval button is visible$")
    public void check_if_create_approval_button_is_visible() throws Throwable {
        approvalMatrixPageObject.checkifcreateApprovalMatrixbtn();
    }

    @And("^when clicked, user redirects to the create screen$")
    public void when_clicked_user_redirects_to_the_create_screen() throws Throwable {
        approvalMatrixPageObject.clickcreatebtn();
    }
    @Then("^check if update button is visible$")
    public void check_if_update_button_is_visible() throws Throwable {
        approvalMatrixPageObject.checkifupdatebtn();
    }

    @And("^when clicked, user redirects to the update screen$")
    public void when_clicked_user_redirects_to_the_update_screen() throws Throwable {
        approvalMatrixPageObject.clickupdatebtn();
    }
}
