package stepDefinations.UserManagementStep;

import PageObjects.UserManagement.UserManagementEditDetailsPageObject;
import PageObjects.UserManagement.UserManagementPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;

import java.util.List;

@Slf4j
public class UserManagementWorkflowStep extends PageObject {
    UserManagementPageObject userManagementPageObject;
    UserManagementEditDetailsPageObject userManagementEditDetailsPageObject;
    @Given("User is on the User onboarding screen")
    public void user_is_on_the_user_onboarding_screen()  {
        userManagementPageObject.navigateToUserManagement();
    }
    @Then("User can see all the filters")
    public void user_can_see_all_the_filters(){
        userManagementPageObject.checkiffilters();
    }

    @And("User can see the column names")
    public void user_can_see_the_column_names(){
        userManagementPageObject.checkifallcolumns();
    }

    @And("User can search for the existing user")
    public void user_can_search_for_the_existing_user(){
        userManagementPageObject.checkSearch_forExisting();
    }

    @And("User can search for new user")
    public void user_can_search_for_new_user(){
        userManagementPageObject.checkSearch_fornew();
    }

    @And("User can see the edit button")
    public void user_can_see_the_edit_button(){
        userManagementPageObject.checkifEditbtn();
    }

    @And("User can see the status button")
    public void user_can_see_the_status_button(){
        userManagementPageObject.checkifstatus_btn();
    }

    @When("User will set the organization,status,roles filters")
    public void user_will_set_the_filters(DataTable table) {
        userManagementPageObject.organizationFilter(table);
        userManagementPageObject.statusFilter(table);
        userManagementPageObject.rolesFilter(table);

    }

    @Then("User will perform role mapping,LEI,Org type actions")
    public void user_will_perform_actions(DataTable table){
        userManagementEditDetailsPageObject.roleMapping(table);
        userManagementEditDetailsPageObject.searchLEI(table);
        userManagementEditDetailsPageObject.searchOrgType(table);
        userManagementEditDetailsPageObject.add_btn();

    }

    @And("User will search for the User")
    public void user_will_search_for_the_user(List<String> users){
        userManagementPageObject.searchUser(users);

    }

    @And("User will reach on the Edit Details screen")
    public void user_will_reach_on_the_edit_details_screen(){
        userManagementPageObject.clickEditDeatils_btn();
    }

    @And("user will submit the changes")
    public void user_will_submit_the_changes() {
        userManagementEditDetailsPageObject.clickSubmit_btn();
    }

}
