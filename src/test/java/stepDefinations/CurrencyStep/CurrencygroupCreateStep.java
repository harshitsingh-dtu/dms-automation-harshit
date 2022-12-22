package stepDefinations.CurrencyStep;

import PageObjects.CurrencygroupCreateNewPageObject;
import PageObjects.CurrencygroupPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class CurrencygroupCreateStep extends PageObject {
    CurrencygroupCreateNewPageObject currencygroupCreateNewPageObject;
    CurrencygroupPageObject currencygroupPageObject;
    @When("^User go to create new group screen$")
    public void user_go_to_create_new_group_screen() throws Throwable {
        currencygroupCreateNewPageObject.clickcreatenewgrp_btn();
    }

    @And("^User types the group name$")
    public void user_types_the_group_name() throws Throwable {
        currencygroupCreateNewPageObject.typesgrpname();
        //currencygroupCreateNewPageObject.selectcurrencygrp();
    }

    @And("^User types the organization name$")
    public void user_types_the_organization_name() throws Throwable {
        currencygroupCreateNewPageObject.typesorganizationname();

    }
    @And("^User will go to currency group listing screen$")
    public void user_will_go_to_currency_group_listing_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencyscreen();
    }

    @And("^User will search for the new created currency group$")
    public void user_will_search_for_the_new_created_currency_group() throws Throwable {
        currencygroupCreateNewPageObject.searchCurrencygroup();
    }
    @Then("^User will go to currency pair group listing screen$")
    public void user_will_go_to_currency_pair_group_listing_screen() throws Throwable {
        currencygroupPageObject.navigateToCurrencyscreen();
        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
    }

    @And("^User will search for the new created currency  pair group$")
    public void user_will_search_for_the_new_created_currency_pair_group() throws Throwable {
        currencygroupCreateNewPageObject.searchCurrencygroup();
    }

    @And("^User types the currency pair group name$")
    public void user_types_the_currency_pair_group_name() throws Throwable {
        currencygroupCreateNewPageObject.typesgrpnamecurrencypair();
        currencygroupCreateNewPageObject.selectcurrencypairgrp();

    }
}
