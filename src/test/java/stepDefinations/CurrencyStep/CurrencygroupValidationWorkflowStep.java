package stepDefinations.CurrencyStep;

import PageObjects.CurrencygroupCreateNewPageObject;
import PageObjects.CurrencygroupPageObject;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;

public class CurrencygroupValidationWorkflowStep extends PageObject {
    CurrencygroupCreateNewPageObject currencygroupCreateNewPageObject;
    CurrencygroupPageObject currencygroupPageObject;
//    @Before("@CurrencyValidationWorkflow")
//public void beforeHookValidationWorkflow() throws InterruptedException {
//    currencygroupPageObject.navigateToCurrencyscreen();
//}

    @Given("^User is on the Currency screen$")
    public void user_is_on_the_currency_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencyscreen();
        currencygroupPageObject.checkifonCurrencygrpscreen();
    }

    @And("^User searches for the currency group and delete if present$")
    public void user_searches_for_the_currency_group_and_delete_if_present() throws Throwable {
        currencygroupPageObject.searchAndDeleteCurrencyGroup();
    }

    @Then("^User can reach to Currency group screen$")
    public void user_can_reach_to_currency_group_screen() throws Throwable {
        currencygroupPageObject.checkifonCurrencygrpscreen();
    }

    @And("^User can reach to Currency Pair group screen$")
    public void user_can_reach_to_currencypair_group_screen() throws Throwable {
        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
    }
    @Then("^Create new group button is visible to the User$")
    public void create_new_group_button_is_visible_to_the_user() throws Throwable {
        currencygroupPageObject.checkifCreatenewbtn();
    }

    @And("^Organization filter is visible to the User$")
    public void organization_filter_is_visible_to_the_user() throws Throwable {
        currencygroupPageObject.checkiforganizationfilter();
    }

    @And("^Search bar is visible to the User$")
    public void search_bar_is_visible_to_the_user() throws Throwable {
        currencygroupPageObject.checkifSearchBar();
    }

    @And("^Columns Currency group name, Organizations, Created On, Action is visible to the User$")
    public void columns_currency_group_name_organizations_created_on_action_is_visible_to_the_user() throws Throwable {
        currencygroupPageObject.checkifcolumns();
    }

    @And("^Delete button is visible to the User$")
    public void delete_button_is_visible_to_the_user() throws Throwable {
        currencygroupPageObject.checkifdeletebtn();
    }
}
