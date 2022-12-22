package stepDefinations.UserManagementStep;

import PageObjects.UserManagementEditDetailsPageObject;
import PageObjects.UserManagementPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class UserManagementEditDetailsValidationStep {
    UserManagementPageObject userManagementPageObject;
    UserManagementEditDetailsPageObject userManagementEditDetailsPageObject;
    @Given("^User is on User Management Edit Details screen$")
    public void user_is_on_user_management_edit_details_screen() throws Throwable {
        userManagementPageObject.navigateToUserManagement();
        userManagementPageObject.searchUser();
        userManagementPageObject.clickEditDeatils_btn();
        userManagementEditDetailsPageObject.userInformation();


    }

    @When("^User will reach User information column$")
    public void user_will_reach_user_information_column() throws Throwable {

    }

    @Then("^User will see all the information$")
    public void user_will_see_all_the_information() throws Throwable {

    }
    @Then("^User should get a list of LEI's$")
    public void user_should_get_a_list_of_leis() throws Throwable {

    }

    @When("^User will search for the Org LEI$")
    public void User_will_search_for_the_Org_LEI() throws Throwable {
        userManagementEditDetailsPageObject.searchLEI();
    }

    @And("^User will search for the Org type$")
    public void user_will_search_for_the_org_type() throws Throwable {
        userManagementEditDetailsPageObject.searchOrgType();
    }
    @Then("^User should observe no changes$")
    public void user_should_observe_no_changes() throws Throwable {

    }
}
