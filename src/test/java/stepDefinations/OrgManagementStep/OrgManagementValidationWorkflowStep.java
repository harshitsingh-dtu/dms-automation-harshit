package stepDefinations.OrgManagementStep;

import PageObjects.OrgManagementPageObject;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.annotations.findby.By;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

public class OrgManagementValidationWorkflowStep extends PageObject {
    OrgManagementPageObject orgManagementPageObject;

    @Before("@ValidationWorkflow")
    public void beforeHookValidationWorkflow() throws InterruptedException {
        orgManagementPageObject.navigateToOrganizationScreen();
    }
    @Given("^User is on the organization Screen$")
    public void user_is_on_the_organization_screen() throws Throwable {
        orgManagementPageObject.checkifonOrganizationscreen();

    }
    @Then("^User will be able to see predictive search bar and type for searching LEI id's$")
    public void user_will_be_able_to_see_predictive_search_bar_for_searching_lei_ids() throws Throwable {
        orgManagementPageObject.typeInPredictiveSearchBar();
    }

    @And("^User will be able to see table consisting of columns LEI id, Name of organization, Address and action$")
    public void user_will_be_able_to_see_table_consisting_of_columns_lei_id_name_of_organization_address_and_action() throws Throwable {
        orgManagementPageObject.checkAllelementsonOrganizationscreen();
    }
    @And("^User will be able to see update button$")
    public void User_will_be_able_to_see_update_button() throws Throwable {
        orgManagementPageObject.checkUpdatebtn();
    }

    @Then("^User will be able to see the information regarding the LEI on the listing screen$")
    public void User_will_be_able_to_see_the_information_regarding_the_LEI_on_the_listing_screen() throws Throwable {

    }
}
