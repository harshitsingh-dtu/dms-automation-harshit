package stepDefinations.ApprovalGroups;

import PageObjects.Approval.ApprovalgroupPageObject;
import PageObjects.Approval.ApprovalgroupUpdatePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.util.List;
@Slf4j
public class ApprovalGroupsValidationStep extends PageObject {
    ApprovalgroupPageObject approvalgroupPageObject;
    ApprovalgroupUpdatePageObject approvalgroupUpdatePageObject;
    @Given("User is on Approval group screen")
    public void user_is_on_approval_group_screen() {
        approvalgroupPageObject.navigateToApprovalgrpScreen();
    }

    @Then("List of Approval group should be visbile to the user")
    public void list_of_approval_group_should_be_visbile_to_the_user()  {
        approvalgroupPageObject.checkifonListingPage();
    }
    @Then("Create Approval button is visible to the user")
    public void create_approval_button_is_visible_to_the_user() {
        approvalgroupPageObject.checkifcreateapprovalbtn();
    }

    @Then("User should be able to see headers of approval Group table")
    public void user_should_be_able_to_see_headers_of_approval_group_table() throws Throwable {
        Assert.assertTrue(approvalgroupPageObject.getGroupname_col().isVisible());
        Assert.assertTrue(approvalgroupPageObject.getOrganizationName_col().isVisible());
        Assert.assertTrue(approvalgroupPageObject.getLEIsName_col().isVisible());
        Assert.assertTrue(approvalgroupPageObject.getOrgType_col().isVisible());
        Assert.assertTrue(approvalgroupPageObject.getNoOfUsers_col().isVisible());
        Assert.assertTrue(approvalgroupPageObject.getCreatedOn_col().isVisible());
        Assert.assertTrue(approvalgroupPageObject.getAction_col().isVisible());
    }
    @When("User clicks on update button")
    public void user_clicks_on_update_button()  {
        approvalgroupPageObject.checkandclickupdatebtn();
    }

    @Then("User should be redirected to another screen")
    public void user_should_be_redirected_to_another_screen()  {
        approvalgroupUpdatePageObject.checkifonupdatescreen();
    }

    @When("User searches for group name in the search bar")
    public void user_searches_for_group_name_in_the_search_bar(DataTable groupname){
        approvalgroupPageObject.checkSearchBar(groupname);
    }

    @Then("Corresponding group name in the list will be shown")
    public void corresponding_group_name_in_the_list_will_be_shown(){
        approvalgroupPageObject.checkSearchResults();
    }
    @And("^All the details corresponding to the approval group should be visible$")
    public void all_the_details_corresponding_to_the_approval_group_should_be_visible(){
        try {
            Assert.assertTrue(approvalgroupPageObject.getSearchedresult_organisationname().isVisible());
            Assert.assertTrue(approvalgroupPageObject.getSearchedresult_LEIname().isVisible());
            Assert.assertTrue(approvalgroupPageObject.getSearchedresult_orgtypename().isVisible());
            Assert.assertTrue(approvalgroupPageObject.getSearchedresult_createdon().isVisible());
            Assert.assertTrue(approvalgroupPageObject.getSearchedresult_noofusers().isVisible());
        }catch (Exception e){
            log.error("Not able to verify all the elements"+e);
            Assert.fail();
        }

    }

}