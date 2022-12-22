package stepDefinations.OrgManagementStep;

import PageObjects.OrgManagementPageObject;
import PageObjects.OrgManagementUpdatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class OrgManagementUpdateWorkflowStep extends PageObject {
    OrgManagementUpdatePageObject orgManagementUpdatePageObject;
    OrgManagementPageObject orgManagementPageObject;

    @Given("^User will reach the Organization section$")
    public void user_will_reach_the_organization_section() throws Throwable {
        orgManagementPageObject.navigateToOrganizationScreen();
    }

    @When("^User will click on the Update button$")
    public void user_will_click_on_the_update_button() throws Throwable {
        orgManagementPageObject.clickupdate_btn();
    }

    @Then("^User will reach on the Update screen$")
    public void user_will_reach_on_the_update_screen() throws Throwable {
        orgManagementUpdatePageObject.checkifonupdatescreen();
    }

    @Given("^User is on the update screen$")
    public void user_is_on_the_update_screen() throws Throwable {
        orgManagementPageObject.clickupdate_btn();
    }

    @When("^User go to the organization information$")
    public void user_go_to_the_organization_information() throws Throwable {

    }

    @Then("^User should be able to see all the details of the Organization$")
    public void user_should_be_able_to_see_all_the_details_of_the_organization() throws Throwable {
        orgManagementUpdatePageObject.checkifuserinfocol();
    }


    @And("^User should be able to see predictive search bar$")
    public void user_should_be_able_to_see_predictive_search_bar() throws Throwable {
        orgManagementUpdatePageObject.checkifsearchbar();
    }

    @And("^User should be able to see LEI org type status table$")
    public void user_should_be_able_to_see_lei_org_type_status_table() throws Throwable {
        orgManagementUpdatePageObject.checkifLEIorgtypestatustable();
    }

    @And("^User should be able to see cancel button$")
    public void user_should_be_able_to_see_cancel_button() throws Throwable {
        orgManagementUpdatePageObject.checkifcancelbtn();
    }

    @And("^User should be able to see submit button$")
    public void user_should_be_able_to_see_submit_button() throws Throwable {
        orgManagementUpdatePageObject.checkifsubmitbtn();
    }
    @Given("^User is on the organization update screen$")
    public void user_is_on_the_organization_update_screen() throws Throwable {
        orgManagementPageObject.navigateToOrganizationScreen();
        orgManagementPageObject.typeInPredictiveSearchBar();
        orgManagementPageObject.clickupdate_btn();
    }

    @When("^User searches for the LEI in the search bar$")
    public void user_searches_for_the_lei_in_the_search_bar() throws Throwable {
        orgManagementUpdatePageObject.searchleiOnUpdatescreen();
    }

    @Then("^User is able to change the status of PB org type$")
    public void user_is_able_to_change_the_status_of_pb_org_type() throws Throwable {
        orgManagementUpdatePageObject.changePBtoggle();
    }

    @Then("^User is able to change the status of EB org type$")
    public void user_is_able_to_change_the_status_of_eb_org_type() throws Throwable {
        orgManagementUpdatePageObject.changeEBtoggle();
    }
    @Then("^User is able to change the status of Client org type$")
    public void user_is_able_to_change_the_status_of_client_org_type() throws Throwable {
        orgManagementUpdatePageObject.changeClienttoggle();
    }

    @And("^Save the changes by clicking on submit$")
    public void save_the_changes_by_clicking_on_submit() throws Throwable {

    }
}
