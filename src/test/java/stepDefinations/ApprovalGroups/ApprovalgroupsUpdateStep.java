package stepDefinations.ApprovalGroups;

import PageObjects.ApprovalgroupPageObject;
import PageObjects.ApprovalgroupUpdatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;

public class ApprovalgroupsUpdateStep extends PageObject {
    ApprovalgroupPageObject approvalgroupPageObject;
    ApprovalgroupUpdatePageObject approvalgroupUpdatePageObject;

    @Given("^User will search for group name and reaches the update screen$")
    public void user_will_search_for_group_name_and_reaches_the_update_screen() throws Throwable {
        approvalgroupPageObject.navigateToApprovalgrpScreen();
        approvalgroupPageObject.checkSearchBar();
        approvalgroupPageObject.checkandclickupdatebtn();
        approvalgroupUpdatePageObject.checkifonupdatescreen();

    }

    @Then("^User will search for the users to be added and add them$")
    public void user_will_search_for_the_users_to_be_added_and_add_them() throws Throwable {
        approvalgroupUpdatePageObject.searchandAddUsers();
    }

    @And("^User will submit the changes after adding users to the approval group$")
    public void user_will_submit_the_changes_after_adding_users_to_the_approval_group() throws Throwable {
        approvalgroupUpdatePageObject.submitchanges();
        approvalgroupPageObject.navigateToApprovalgrpScreen();
    }
}
