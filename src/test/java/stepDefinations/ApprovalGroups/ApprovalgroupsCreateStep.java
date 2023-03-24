package stepDefinations.ApprovalGroups;

import PageObjects.Approval.ApprovalgroupCreatePageObject;
import PageObjects.Approval.ApprovalgroupPageObject;
import PageObjects.Approval.ApprovalgroupUpdatePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
public class ApprovalgroupsCreateStep extends PageObject {
    ApprovalgroupPageObject approvalgroupPageObject;
    ApprovalgroupUpdatePageObject approvalgroupUpdatePageObject;
    ApprovalgroupCreatePageObject approvalgroupCreatePageObject;
    @Given("User is on create new approval group screen")
    public void user_is_on_create_new_approval_group_screen(){
        approvalgroupPageObject.navigateToApprovalgrpScreen();
        approvalgroupCreatePageObject.clickcreatenew_btn();
    }

    @When("User fills the group name,organization name,LEI's,org type")
    public void user_fills_the_(DataTable table){
        approvalgroupCreatePageObject.user_fills_the_group_name(table);
        approvalgroupCreatePageObject.user_fills_the_organization_name(table);
        approvalgroupCreatePageObject.user_fills_the_leis(table);
        approvalgroupCreatePageObject.user_fills_the_org_type(table);
    }

    @Then("user is redirected to second screen for new approval screen")
    public void user_is_redirected_to_second_screen_for_new_approval_screen()  {
        approvalgroupUpdatePageObject.checkifonupdatescreen();
    }

    @And("clicks on next")
    public void clicks_on_next() {
        approvalgroupCreatePageObject.clicks_on_next();
    }
}
