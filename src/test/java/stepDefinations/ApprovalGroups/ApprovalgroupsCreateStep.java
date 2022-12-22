package stepDefinations.ApprovalGroups;

import PageObjects.ApprovalgroupCreatePageObject;
import PageObjects.ApprovalgroupPageObject;
import PageObjects.ApprovalgroupUpdatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class ApprovalgroupsCreateStep extends PageObject {
    ApprovalgroupPageObject approvalgroupPageObject;
    ApprovalgroupUpdatePageObject approvalgroupUpdatePageObject;
    ApprovalgroupCreatePageObject approvalgroupCreatePageObject;

    @Given("^User is on create new approval group screen$")
    public void user_is_on_create_new_approval_group_screen() throws Throwable {
        approvalgroupPageObject.navigateToApprovalgrpScreen();
        approvalgroupCreatePageObject.clickcreatenew_btn();
    }

    @When("^User fills the group name$")
    public void user_fills_the_group_name() throws Throwable {
        approvalgroupCreatePageObject.user_fills_the_group_name();
    }

    @Then("^user is redirected to second screen for new approval screen$")
    public void user_is_redirected_to_second_screen_for_new_approval_screen() throws Throwable {

    }

    @And("^User fills the organization name$")
    public void user_fills_the_organization_name() throws Throwable {
        approvalgroupCreatePageObject.user_fills_the_organization_name();
    }

    @And("^User fills the LEI's$")
    public void user_fills_the_leis() throws Throwable {
        approvalgroupCreatePageObject.user_fills_the_leis();
    }

    @And("^User fills the org type$")
    public void user_fills_the_org_type() throws Throwable {
        approvalgroupCreatePageObject.user_fills_the_org_type();
    }

    @And("^clicks on next$")
    public void clicks_on_next() throws Throwable {
        approvalgroupCreatePageObject.clicks_on_next();
    }
}
