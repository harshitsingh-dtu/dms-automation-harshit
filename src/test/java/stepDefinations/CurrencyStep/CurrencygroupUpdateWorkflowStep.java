package stepDefinations.CurrencyStep;

import PageObjects.CurrencygroupPageObject;
import PageObjects.CurrencygroupUpdatePageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class CurrencygroupUpdateWorkflowStep extends PageObject {
    CurrencygroupPageObject currencygroupPageObject;
    CurrencygroupUpdatePageObject currencygroupUpdatePageObject;
    @When("^User searches for the currency group$")
    public void user_searches_for_the_currency_group() throws Throwable {
        currencygroupPageObject.searchCurrencygroup();
    }

    @Then("^User will search for the currency and select them$")
    public void user_will_search_for_the_currency_and_select_them() throws Throwable {
        currencygroupUpdatePageObject.search_for_the_currency_and_select_them();
    }

    @And("^User will search for the currency and select them for the updated screen$")
    public void user_will_search_for_the_currency_and_select_them_for_the_updated_screen() throws Throwable {
        currencygroupUpdatePageObject.updated_search_for_the_currency_and_select_them();
    }

    @And("^User will search for the currency pair and select them for the updated screen$")
    public void user_will_search_for_the_currency_pair_and_select_them_for_the_updated_screen() throws Throwable {
        currencygroupUpdatePageObject.update_search_for_the_currency_pair_and_select_them();
    }

    @And("^User reaches the update screen$")
    public void user_reaches_the_update_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencygroupUpdatescreen();
    }

    @And("^User will remove the currency after searching them$")
    public void user_will_remove_the_currency_after_searching_them() throws Throwable {
        currencygroupUpdatePageObject.remove_the_currency_after_searching_them();
    }

    @And("^User will submit the changes$")
    public void user_will_submit_the_changes() throws Throwable {
        currencygroupUpdatePageObject.submitChanges();
    }
    @Then("^User will change the currency group name$")
    public void user_will_change_the_currency_group_name() throws Throwable {
        currencygroupUpdatePageObject.change_the_currency_group_name();
    }

    @And("^User will change the organization$")
    public void user_will_change_the_organization() throws Throwable {
        currencygroupUpdatePageObject.change_the_organization();
    }
    @Given("^User is one the currency group update screen$")
    public void user_is_one_the_currency_group_update_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencyscreen();
        currencygroupPageObject.searchCurrencygroup();
        currencygroupPageObject.navigateToCurrencygroupUpdatescreen();
    }

    @Given("^User is one the currency Pair group update screen$")
    public void user_is_one_the_currency_pair_group_update_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencyscreen();
        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
        currencygroupPageObject.searchCurrencyPairgroup();
        currencygroupPageObject.navigateToCurrencygroupUpdatescreen();

    }

    @Then("^Verify if the user is able to search for currencies using the predictive search$")
    public void verify_if_the_user_is_able_to_search_for_currencies_using_the_predictive_search() throws Throwable {
        currencygroupUpdatePageObject.checkifsearchcurrency();
    }

    @Then("^user is able to search for currency pairs using predictive search bar$")
    public void user_is_able_to_search_for_currency_pairs_using_predictive_search_bar() throws Throwable {
        currencygroupUpdatePageObject.checkifsearchcurrencyPair();
    }

    @And("^User is able to select currency in the currencies tab$")
    public void user_is_able_to_select_currency_in_the_currencies_tab() throws Throwable {
        currencygroupUpdatePageObject.search_for_the_currency_and_select_them();
    }

    @And("^User is able to deselect currencies$")
    public void user_is_able_to_deselect_currencies() throws Throwable {
        currencygroupUpdatePageObject.remove_the_currency_after_searching_them();
    }

    @And("^Verify if the User is able to deselect all the currencies at the same time using 'Remove All'$")
    public void verify_if_the_user_is_able_to_deselect_all_the_currencies_at_the_same_time_using_remove_all() throws Throwable {
        currencygroupUpdatePageObject.removeallcurrency();
    }

    @And("^User is able to save the changes$")
    public void user_is_able_to_save_the_changes() throws Throwable {
        currencygroupUpdatePageObject.submitChanges();
    }

    @And("^User is able to select currency in the currency Pair tab$")
    public void user_is_able_to_select_currency_in_the_currency_pair_tab() throws Throwable {
        currencygroupUpdatePageObject.search_for_the_currency_pair_and_select_them();
    }

    @And("^User is able to deselect currency Pair$")
    public void user_is_able_to_deselect_currency_pair() throws Throwable {
        currencygroupUpdatePageObject.remove_the_currency_pair_after_searching_them();
    }

    @And("^User is able to deselect all the currency pair at the same time using 'Remove All'$")
    public void user_is_able_to_deselect_all_the_currency_pair_at_the_same_time_using_remove_all() throws Throwable {
        currencygroupUpdatePageObject.removeallcurrency();
    }

    @Given("^User is on the Currency pair screen$")
    public void user_is_on_the_currency_pair_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencyscreen();
        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
    }

    @When("^User searches for the currency pair group$")
    public void user_searches_for_the_currency_pair_group() throws Throwable {
        currencygroupPageObject.searchCurrencyPairgroup();
    }

    @Then("^User will search for the currency pair and select them$")
    public void user_will_search_for_the_currency_pair_and_select_them() throws Throwable {
        currencygroupUpdatePageObject.search_for_the_currency_pair_and_select_them();
    }

    @And("^User will remove the currency pair after searching them$")
    public void user_will_remove_the_currency_pair_after_searching_them() throws Throwable {
        currencygroupUpdatePageObject.remove_the_currency_pair_after_searching_them();
    }


}
