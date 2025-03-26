package stepDefinations.OrgManagementStep;

import PageObjects.OrgManagement.OrgManagementPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.util.List;

public class OrgManagementValidationWorkflowStep extends PageObject {
    OrgManagementPageObject orgManagementPageObject;
    @Then("^User navigates to the organisation screen$")
    public void user_navigates_to_the_organisation_screen() {
        orgManagementPageObject.navigateToOrganizationScreen();
        orgManagementPageObject.checkifonOrganizationscreen();
    }
    @Then("^The search results should appear by typing 2 characters$")
    public void the_search_results_should_appear_by_typing_2_characters(List<String> search_lei)  {
        orgManagementPageObject.typeInPredictiveSearchBar(search_lei);
    }

    @And("^The search should not be case sensitive$")
    public void the_search_should_not_be_case_sensitive(List<String> search_lei) {
        orgManagementPageObject.typeInPredictiveSearchBar(search_lei);
    }

    @And("^The Org name can be alphanumeric$")
    public void the_org_name_can_be_alphanumeric(List<String> search_lei)  {
        orgManagementPageObject.typeInPredictiveSearchBar(search_lei);
    }
    @Given("User is on the organization Screen")
    public void user_is_on_the_organization_screen(){
        orgManagementPageObject.navigateToOrganizationScreen();
        orgManagementPageObject.checkifonOrganizationscreen();

    }
    @Then("User will be able to see predictive search bar and type for searching LEI id's")
    public void user_will_be_able_to_see_predictive_search_bar_for_searching_lei_ids(List<String> lei)  {
        orgManagementPageObject.typeInPredictiveSearchBar(lei);
    }

    @And("User will be able to see table consisting of columns LEI id, Name of organization, Address and action")
    public void user_will_be_able_to_see_table_consisting_of_columns_lei_id_name_of_organization_address_and_action(){
        orgManagementPageObject.checkAllelementsonOrganizationscreen();
    }
    @And("User will be able to see update button")
    public void User_will_be_able_to_see_update_button() {
        orgManagementPageObject.checkUpdatebtn();
    }

    @And("^User will be able to see the pagination$")
    public void user_will_be_able_to_see_the_pagination() {
        Assert.assertTrue(orgManagementPageObject.getPagination_container().isVisible());
    }

    @Then("User will be able to see the information regarding the LEI on the listing screen")
    public void User_will_be_able_to_see_the_information_regarding_the_LEI_on_the_listing_screen() {
        orgManagementPageObject.checkAllinformationregardinglei();
    }
    @Then("^User can see showing page$")
    public void user_can_see_showing_page()  {
        Assert.assertTrue(orgManagementPageObject.getShowing_page().isVisible());
        Assert.assertTrue(orgManagementPageObject.getShowing_page_page_number().isVisible());
        Assert.assertTrue(orgManagementPageObject.getShowing_page_total_page().isVisible());
    }

    @And("^User can see Records per page$")
    public void user_can_see_records_per_page() {
        Assert.assertTrue(orgManagementPageObject.getRecords_per_page_value().isVisible());
    }
    @And("^Validate total number of records returned remains same when user switch to next page$")
    public void total_number_of_records_next_page() {
        Assert.assertTrue(orgManagementPageObject.getCurrent_record_page_value().isVisible());
        Assert.assertEquals(orgManagementPageObject.getCurrent_record_page_value().getText(),orgManagementPageObject.firstPageCount());
    }

    @And("^User can see Total record count$")
    public void total_record_count()  {
        Assert.assertTrue(orgManagementPageObject.getCurrent_record_page_value().isVisible());
    }

    @And("^User validates the Total record count text$")
    public void total_record_count_text()  {
        Assert.assertTrue(orgManagementPageObject.getTotal_record_count_text().isVisible());
    }
    @And("Verify the Total Record Count")
    public void total_record_count_text(List<String> expected)  {
        Assert.assertEquals(orgManagementPageObject.getCurrent_record_page_value().getText(),expected.get(0));
    }

    @And("^when the user is on the first page then prev button should be disabled$")
    public void when_the_user_is_on_the_first_page_then_prev_button_should_be_disabled() {
        orgManagementPageObject.check_previous_page_btn();
    }

    @And("^when the user is on the last page then next button should be disabled$")
    public void when_the_user_is_on_the_last_page_then_next_button_should_be_disabled()  {
        orgManagementPageObject.check_next_page_btn();
    }
    @Then("^User is able to see view button$")
    public void user_is_able_to_see_view_button() {

    }
}
