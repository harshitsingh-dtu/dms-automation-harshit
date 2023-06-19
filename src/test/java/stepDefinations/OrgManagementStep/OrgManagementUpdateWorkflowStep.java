package stepDefinations.OrgManagementStep;

import PageObjects.OrgManagement.OrgManagementPageObject;
import PageObjects.OrgManagement.OrgManagementUpdatePageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

import java.util.List;

public class OrgManagementUpdateWorkflowStep extends PageObject {
    OrgManagementUpdatePageObject orgManagementUpdatePageObject;
    OrgManagementPageObject orgManagementPageObject;

    @Given("User will reach the Organization section")
    public void user_will_reach_the_organization_section(){
        orgManagementPageObject.navigateToOrganizationScreen();
    }

    @When("User will click on the Update button")
    public void user_will_click_on_the_update_button(){
        orgManagementPageObject.clickupdate_btn();
    }

    @Then("User will reach on the Update screen")
    public void user_will_reach_on_the_update_screen(){
        orgManagementUpdatePageObject.checkifonupdatescreen();
    }

    @Given("User is on the update screen")
    public void user_is_on_the_update_screen(){
        orgManagementPageObject.clickupdate_btn();
    }

    @Then("User should be able to see all the details of the Organization")
    public void user_should_be_able_to_see_all_the_details_of_the_organization() {
        orgManagementUpdatePageObject.checkifuserinfocol();
    }


    @And("User should be able to see predictive search bar")
    public void user_should_be_able_to_see_predictive_search_bar(){
        orgManagementUpdatePageObject.checkifsearchbar();
    }

    @And("User should be able to see LEI org type status table")
    public void user_should_be_able_to_see_lei_org_type_status_table() {
        orgManagementUpdatePageObject.checkifLEIorgtypestatustable();
    }

    @And("User should be able to see cancel button")
    public void user_should_be_able_to_see_cancel_button(){
        orgManagementUpdatePageObject.checkifcancelbtn();
    }

    @And("User should be able to see submit button")
    public void user_should_be_able_to_see_submit_button(){
        orgManagementUpdatePageObject.checkifsubmitbtn();
    }
    @Given("User is on the organization update screen")
    public void user_is_on_the_organization_update_screen(List<String> lei) {
        orgManagementPageObject.navigateToOrganizationScreen();
        orgManagementPageObject.typeInPredictiveSearchBar(lei);
        orgManagementPageObject.clickupdate_btn();
    }

    @When("User searches for the LEI in the search bar")
    public void user_searches_for_the_lei_in_the_search_bar(List<String> lei){
        orgManagementUpdatePageObject.searchleiOnUpdatescreen(lei);
    }

    @Then("User is able to change the status of PB org type")
    public void user_is_able_to_change_the_status_of_pb_org_type() {
        orgManagementUpdatePageObject.changePBtoggle();
    }

    @Then("User is able to change the status of EB org type")
    public void user_is_able_to_change_the_status_of_eb_org_type(){
        orgManagementUpdatePageObject.changeEBtoggle();
    }
    @Then("User is able to change the status of Client org type")
    public void user_is_able_to_change_the_status_of_client_org_type() {
        orgManagementUpdatePageObject.changeClienttoggle();
    }
    @Then("User is able to change the status of org type")
    public void user_is_able_to_change_the_status_of_org_type(List<String> orgtype) {
        orgManagementUpdatePageObject.changetogglestatus(orgtype);
    }
    @Then("^User is able to change the status of org type from online to lite$")
    public void user_is_able_to_change_the_status_of_org_type_from_online_to_lite(DataTable table) {
        orgManagementUpdatePageObject.changetoggle_onlinetolite(table);
    }
    @Then("^User is able to change the status of org type from lite to online$")
    public void user_is_able_to_change_the_status_of_org_type_from_lite_to_online(DataTable table) {
        orgManagementUpdatePageObject.changetoggle_litetoonline(table);
    }
    @And("Save the changes by clicking on submit")
    public void save_the_changes_by_clicking_on_submit()  {
//        orgManagementUpdatePageObject.clicksubmit_btn();
    }
}
