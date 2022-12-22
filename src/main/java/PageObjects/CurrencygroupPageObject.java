package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class CurrencygroupPageObject extends PageObject {
    @FindBy(xpath="//body//div//div//div//div//div//div//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath ="//div[normalize-space()='Currency Group']")
    private WebElementFacade currencygrp_btn;

    @FindBy(xpath ="//body//div//div//div//div//div//div//div//div//div//p")
    private WebElementFacade currencygrp_text;

    @FindBy(xpath ="//body//div//div//div//div//div//div//div//div//div//p")
    private WebElementFacade currencyPairgrp_text;

    @FindBy(xpath ="//body//div//button[2]")
    private WebElementFacade currencyPairgrp_tab;

    @FindBy(xpath ="//input[@placeholder='Search by currencies group name']")
    private WebElementFacade search;

    @FindBy(xpath ="/html[1]/body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[1]/div[3]/div[1]/div[1]/table[1]/tbody[1]/tr[1]/td[5]/button[1]")
    private WebElementFacade update_btn;

    @FindBy(xpath = "//body/div/div/div/div/div/div/div/button[1]")
    private WebElementFacade createnewgroup_btn;

    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organizationFilter;

    @FindBy(xpath = "//input[@placeholder='Search by currencies group name']")
    private WebElementFacade SearchBar;

    @FindBy(xpath = "//tbody/tr[1]/td[4]/div[1]/div[2]//*[name()='svg']")
    private WebElementFacade delete_btn;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[1]/div[3]/div[1]/div[1]/table[1]/thead[1]/tr[1]/th[1]/div[1]")
    private WebElementFacade currencygrpname_col;

    @FindBy(xpath = "//div[normalize-space()='Organisations']")
    private WebElementFacade organization_col;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[1]/div[3]/div[1]/div[1]/table[1]/thead[1]/tr[1]/th[3]/div[1]")
    private WebElementFacade createdOn_col;

    @FindBy(xpath = "//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[1]/div[2]/div[1]/div[3]/div[1]/div[1]/table[1]/thead[1]/tr[1]/th[5]/div[1]")
    private WebElementFacade action_col;

    @FindBy(xpath = "//tbody//tr[1]//td[1]")
    private WebElementFacade searchedCurrency;

    public WebElementFacade getnavigation_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return navigation_btn;
    }
    public WebElementFacade getcurrencygrp_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return currencygrp_btn;
    }
    public WebElementFacade getcurrencygrp_text() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return currencygrp_text;
    }
    public WebElementFacade getcurrencyPairgrp_text() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return currencyPairgrp_text;
    }
    public WebElementFacade getcurrencyPairgrp_tab() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return currencyPairgrp_tab;
    }
    public WebElementFacade getsearch() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return search;
    }
    public WebElementFacade getupdate_btn() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return update_btn;
    }
    public WebElementFacade getCreatenewgroup_btn(){return createnewgroup_btn;}
    public WebElementFacade getOrganizationFilter(){return organizationFilter;}
    public WebElementFacade getSearchBar(){return SearchBar;}
    public WebElementFacade getDelete_btn(){return delete_btn;}
    public WebElementFacade getCurrencygrpname_col(){return currencygrpname_col;}
    public WebElementFacade getOrganization_col(){return organization_col;}
    public WebElementFacade getCreatedOn_col(){return createdOn_col;}
    public WebElementFacade getAction_col(){return action_col;}
    public WebElementFacade getSearchedCurrency(){return searchedCurrency;}

    String currencyGroup="auto_test";
    String currencypairgroup="test";

    public  void navigateToCurrencyscreen(){
        navigation_btn.waitUntilClickable();
        navigation_btn.click();
        currencygrp_btn.waitUntilClickable();
        currencygrp_btn.click();
    }
    public void checkifonCurrencygrpscreen(){
        currencygrp_text.waitUntilVisible();
        currencygrp_text.shouldContainOnlyText("Currencies groups");
        //shouldContainTextInElement(currencygrp_text,"Currencies groups");
        //check text
    }
    public void navigatetoCurrencyPairgroupscreen(){
        currencyPairgrp_tab.waitUntilClickable();
        currencyPairgrp_tab.click();
        currencyPairgrp_text.waitUntilVisible();
        currencyPairgrp_text.shouldContainOnlyText("Currencies-pair group");
        //shouldContainTextInElement(currencyPairgrp_text,"Currencies-pair groups");

        //check text
    }

    public void searchCurrencygroup(){

        search.waitUntilVisible();
        search.type(currencyGroup);
    }
    public void searchCurrencyPairgroup(){

        search.waitUntilVisible();
        search.type(currencypairgroup);
    }

    public void navigateToCurrencygroupUpdatescreen(){
        update_btn.waitUntilClickable();
        update_btn.click();
    }
    public void checkifCreatenewbtn(){
        createnewgroup_btn.waitUntilVisible();
        createnewgroup_btn.shouldBePresent();
    }
    public void checkiforganizationfilter(){
        organizationFilter.shouldBePresent();
    }
    public void checkifSearchBar(){
        SearchBar.shouldBePresent();
    }
    public void checkifcolumns(){
        currencygrpname_col.shouldBePresent();
        organization_col.shouldBePresent();
        createdOn_col.shouldBePresent();
        action_col.shouldBePresent();
    }
    public void checkifdeletebtn(){
      delete_btn.shouldBePresent();
    }

    Actions act=new Actions(getDriver());
    public void searchAndDeleteCurrencyGroup(){
        searchCurrencygroup();
        searchedCurrency.waitUntilVisible();
        String txt=searchedCurrency.getText();
        if (txt.equalsIgnoreCase(currencyGroup)){
            delete_btn.waitUntilClickable();
            delete_btn.click();
            act.pause(Duration.ofSeconds(2)).build().perform();
        }
    }

}
