package stepDefinations.UserManagementStep;

import PageObjects.UserManagement.UserManagementEditDetailsPageObject;
import PageObjects.UserManagement.UserManagementPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;

public class UserManagementEditDetailsValidationStep {
    UserManagementPageObject userManagementPageObject;
    UserManagementEditDetailsPageObject userManagementEditDetailsPageObject;
    @Given("User is on User Management Edit Details screen")
    public void user_is_on_user_management_edit_details_screen(List<String> users){
        userManagementPageObject.navigateToUserManagement();
//        userManagementPageObject.searchUser(users);
        userManagementPageObject.clickEditDeatils_btn();
    }
    @Then("User will see all the information")
    public void user_will_see_all_the_information()  {
        userManagementEditDetailsPageObject.userInformation();
    }
    @Then("User should get a list of LEI's")
    public void user_should_get_a_list_of_leis(){
        userManagementEditDetailsPageObject.checkifaddedLEI();
    }

    @When("User will search lei on the screen Org LEI")
    public void User_will_search_for_the_Org_LEI(DataTable table){
        userManagementEditDetailsPageObject.search_addedLEI(table);
    }

    @And("User will search org type on the screen Org type")
    public void user_will_search_for_the_org_type(DataTable table){
        userManagementEditDetailsPageObject.setSearch_addedOrgType(table);
    }
    @Then("User should observe no changes")
    public void user_should_observe_no_changes(){

    }
}
