package PageObjects.Currency;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.List;
import java.util.NoSuchElementException;
@Slf4j
@Data
public class CurrencygroupPageObject extends PageObject {
    Actions act=new Actions(getDriver());

    @FindBy(xpath="//div[@class='flex space-between flex-gap']//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath ="//div[text()='Currencies Group']")
    private WebElementFacade currencygrp_btn;
    @FindBy(xpath ="//div[normalize-space()='Groups & template']")
    private WebElementFacade groupstemplate_btn;

    @FindBy(xpath ="//div[@class='content-header']//p")
    private WebElementFacade currencygrp_text;

    @FindBy(xpath ="//div[@class='content-header']//p")
    private WebElementFacade currencyPairgrp_text;

    @FindBy(xpath ="//button[text()='Currencies-pair group']")
    private WebElementFacade currencyPairgrp_tab;

    @FindBy(xpath ="//input[@placeholder='Search by currencies group name']")
    private WebElementFacade search;

    @FindBy(xpath ="//button[text()='Update']")
    private WebElementFacade update_btn;

    @FindBy(xpath = "//button[text()='+ Create New Group']")
    private WebElementFacade createnewgroup_btn;

    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organizationFilter;

    @FindBy(xpath = "//input[@placeholder='Search by currencies group name']")
    private WebElementFacade SearchBar;

    @FindBy(xpath = "//div[@class='cross-icon delete']")
    private WebElementFacade delete_btn;

    @FindBy(xpath = "//th[1]")
    private WebElementFacade currencygrpname_col;

    @FindBy(xpath = "//th//div[text()='Organisations']")
    private WebElementFacade organization_col;

    @FindBy(xpath = "//th//div[text()='Created on']")
    private WebElementFacade createdOn_col;

    @FindBy(xpath = "//th//div[text()='Action']")
    private WebElementFacade action_col;

    @FindBy(xpath = "//tbody//tr[1]//td[1]")
    private WebElementFacade searchedCurrency;

    @FindBy(xpath = "//td//div[text()='No Record Found']")
    private WebElementFacade noRecordFound_txt;

    public  void navigateToCurrencyscreen(){
        try {
            Assert.assertTrue(navigation_btn.isVisible());
            navigation_btn.waitUntilClickable();
            navigation_btn.click();
            groupstemplate_btn.waitUntilVisible();
            groupstemplate_btn.click();
            currencygrp_btn.waitUntilClickable();
            currencygrp_btn.click();
        }catch (Exception e){
            log.error("Not able to navigate to the currency screen");
            Assert.fail();
        }

    }
    public void checkifonCurrencygrpscreen(){
        try {
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            currencygrp_text.waitUntilVisible();
            Assert.assertEquals("Currencies groups",currencygrp_text.getText().trim());
        }catch (AssertionError e){
            log.warn("Not able to check whether on the currency screen");
            Assert.fail();
        }

    }
    public void navigatetoCurrencyPairgroupscreen(){
        try {
            currencyPairgrp_tab.waitUntilClickable();
            currencyPairgrp_tab.click();
            currencyPairgrp_text.waitUntilVisible();
            Assert.assertEquals("Currencies-pair group",currencyPairgrp_text.getText().trim());
            withAction().pause(Duration.ofSeconds(4)).build().perform();
        }catch (Exception e){
            log.warn("Not able to check whether on the currency-pair group screen");
            getDriver().close();
        }

    }

    public void searchCurrencygroup(List<String> currency_group){
        search.waitUntilVisible();
        search.type(currency_group.get(1));
        withAction().pause(Duration.ofSeconds(6)).build().perform();
    }

    public void mapCurrencygroup(){
        if(searchedCurrency.isVisible()){
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            delete_btn.click();
            withAction().pause(Duration.ofSeconds(1)).build().perform();
            log.info("Successfully Deleted the currency group");
        }
        else{
            log.error("Searched Currency not available");
        }
    }

    public void mapCurrencypairgroup(){
        if(searchedCurrency.isVisible()){
            withAction().pause(Duration.ofSeconds(1)).build().perform();
            delete_btn.click();
            withAction().pause(Duration.ofSeconds(1)).build().perform();
            log.info("Successfully Deleted the currency pair group");
        }
        else{
            log.error("Searched Currency not available");
        }
    }
    public void searchCurrencyPairgroup(List<String> name){

        search.waitUntilVisible();
        search.type(name.get(1));
        withAction().pause(Duration.ofSeconds(2)).build().perform();
    }

    public void navigateToCurrencygroupUpdatescreen(){
        // update_btn.waitUntilClickable();
        update_btn.click();
        withAction().pause(Duration.ofSeconds(10)).build().perform();
    }
    public void checkifCreatenewbtn(){
        Assert.assertTrue(createnewgroup_btn.isVisible());
    }
    public void checkiforganizationfilter(){
        Assert.assertTrue(organizationFilter.isVisible());
    }
    public void checkifSearchBar(){
        Assert.assertTrue(SearchBar.isVisible());
    }
    public void checkifcolumns(){
        Assert.assertTrue(currencygrpname_col.isVisible());
        try {
            currencygrpname_col.getText().equalsIgnoreCase("Currencies group name");
        }catch (Exception e){
            Assert.assertEquals("Currencies Pair group name",currencygrpname_col.getText());
        }
        Assert.assertTrue(organization_col.isVisible());
        Assert.assertTrue(createdOn_col.isVisible());
        Assert.assertTrue(action_col.isVisible());
    }
    public void checkifdeletebtn(){
        if (delete_btn.isPresent()){
            //
        }
        else {
            Assert.assertTrue(noRecordFound_txt.isVisible());
        }


    }


    public void searchAndDeleteCurrencyGroup(List<String> currency_group){
        try {
            searchCurrencygroup(currency_group);
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            String txt=searchedCurrency.getText();
            if (txt.equalsIgnoreCase(currency_group.get(1).trim())){
                delete_btn.waitUntilClickable();
                delete_btn.click();
                withAction().pause(Duration.ofSeconds(5)).build().perform();
            }
            withAction().pause(Duration.ofSeconds(5)).build().perform();
        }catch (Exception e){
            log.warn("Not able to delete the existing currency");
        }

    }

}