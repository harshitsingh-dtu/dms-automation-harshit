package stepDefinations.CurrencyStep;

import PageObjects.Currency.CurrencygroupCreateNewPageObject;
import PageObjects.Currency.CurrencygroupPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

import java.util.List;

public class CurrencygroupCreateStep extends PageObject {
    CurrencygroupCreateNewPageObject currencygroupCreateNewPageObject;
    CurrencygroupPageObject currencygroupPageObject;
    @When("User go to create new group screen")
    public void user_go_to_create_new_group_screen(){
        currencygroupCreateNewPageObject.clickcreatenewgrp_btn();
    }

    @And("User types the group name")
    public void user_types_the_group_name(List<String> groupname){
        currencygroupCreateNewPageObject.typesgrpname(groupname);
        //currencygroupCreateNewPageObject.selectcurrencygrp();
    }

    @And("User types the organization name")
    public void user_types_the_organization_name(DataTable table){
        currencygroupCreateNewPageObject.typesorganizationname(table);

    }
    @And("User will go to currency group listing screen")
    public void user_will_go_to_currency_group_listing_screen(){
        currencygroupPageObject.navigateToCurrencyscreen();
    }

    @And("User will search for the new created currency group")
    public void user_will_search_for_the_new_created_currency_group(List<String> currencygroupname){
//        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
        currencygroupCreateNewPageObject.searchCurrencygroup(currencygroupname);
    }

    @And("User will search for the new created currency group pair")
    public void user_will_search_for_the_new_created_currency_group_pair(List<String> currencygroupname){
        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
        currencygroupCreateNewPageObject.searchCurrencygroup(currencygroupname);
    }
    @Then("User will go to currency pair group listing screen")
    public void user_will_go_to_currency_pair_group_listing_screen(){
        currencygroupPageObject.navigateToCurrencyscreen();
        currencygroupPageObject.navigatetoCurrencyPairgroupscreen();
    }

    @And("User will search for the new created currency  pair group")
    public void user_will_search_for_the_new_created_currency_pair_group(List<String> currencygroupname) throws Throwable {
        currencygroupCreateNewPageObject.navigatetocurrencypairtab();
        currencygroupCreateNewPageObject.searchCurrencygroup(currencygroupname);
    }

    @And("User types the currency pair group name")
    public void user_types_the_currency_pair_group_name(List<String> groupname){
        currencygroupCreateNewPageObject.typesgrpname(groupname);
//        currencygroupCreateNewPageObject.selectcurrencypairgrp();

    }
}