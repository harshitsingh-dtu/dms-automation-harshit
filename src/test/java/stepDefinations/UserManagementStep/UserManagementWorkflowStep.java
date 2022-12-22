package stepDefinations.UserManagementStep;

import PageObjects.UserManagementEditDetailsPageObject;
import PageObjects.UserManagementPageObject;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.annotations.findby.By;
import net.serenitybdd.core.pages.PageObject;

public class UserManagementWorkflowStep extends PageObject {
    UserManagementPageObject userManagementPageObject;
    UserManagementEditDetailsPageObject userManagementEditDetailsPageObject;
    @Given("^User is on the User onboarding screen$")
    public void user_is_on_the_user_onboarding_screen() throws Throwable {
        userManagementPageObject.navigateToUserManagement();
    }

    @When("^User will set the filters$")
    public void user_will_set_the_filters() throws Throwable {
        userManagementPageObject.organizationFilter();
        userManagementPageObject.statusFilter();
        //userManagementPageObject.rolesFilter();

    }

    @Then("^User will perform actions$")
    public void user_will_perform_actions() throws Throwable {
       // userManagementEditDetailsPageObject.roleMapping();
        userManagementEditDetailsPageObject.searchLEI();
        userManagementEditDetailsPageObject.searchOrgType();

    }

    @And("^User will search for the User$")
    public void user_will_search_for_the_user() throws Throwable {
        userManagementPageObject.searchUser();

    }

    @And("^User will reach on the Edit Details screen$")
    public void user_will_reach_on_the_edit_details_screen() throws Throwable {
        userManagementPageObject.clickEditDeatils_btn();
    }

    @And("^user will submit the changes$")
    public void user_will_submit_the_changes() throws Throwable {
        userManagementEditDetailsPageObject.clickCancel_btn();
    }

}
