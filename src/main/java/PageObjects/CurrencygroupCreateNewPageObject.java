package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.WeakHashMap;

public class CurrencygroupCreateNewPageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath = "//body/div/div/div/div/div/div/div/button[1]")
    private WebElementFacade createnewgrp_btn;
    @FindBy(xpath ="//input[@placeholder='Enter currencies group name']")
    private WebElementFacade groupname;
    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organizationName;
    @FindBy(xpath = "//label[@for='group']")
    private WebElementFacade currencygrp_radio;
    @FindBy(xpath = "//input[@value='currencyPair']")
    private WebElementFacade currencypairgrp_radio;
    @FindBy(xpath ="//input[@placeholder='Search by currencies group name']")
    private WebElementFacade search;

    public WebElementFacade getCreatenewgrp_btn(){return createnewgrp_btn;}
    public WebElementFacade getgroupname() { return groupname;}
    public WebElementFacade getOrganizationName(){return organizationName;}
    public WebElementFacade getCurrencygrp_radio(){
        return currencygrp_radio;
    }
    public WebElementFacade getCurrencypairgrp_radio(){return currencypairgrp_radio;}
    public WebElementFacade getsearch() {  //Rule-3: As per POM, Declare all element as Private & provide public getters methods to give read access to test scripts.
        return search;
    }

    String groupnametxt="auto_test";
    public void clickcreatenewgrp_btn(){
        createnewgrp_btn.waitUntilClickable();
        createnewgrp_btn.click();
        act.pause(Duration.ofSeconds(5)).build().perform();
    }
    public void typesgrpname(){

        groupname.waitUntilVisible();
        groupname.clear();
        groupname.type(groupnametxt);
    }
    public void typesgrpnamecurrencypair(){

        groupname.waitUntilVisible();
        groupname.clear();
        groupname.type(groupnametxt);
    }

    public void typesorganizationname(){
        String orgName="ORG 3";
        // organizationName.click();
        organizationName.clear();
        //organizationName.waitUntilClickable();
        act.moveToElement(organizationName).click().sendKeys(orgName,Keys.ARROW_DOWN,Keys.RETURN).pause(Duration.ofSeconds(3)).build().perform();
//        organizationName.type(orgName);
//        organizationName.sendKeys(Keys.ARROW_DOWN,Keys.RETURN);
    }
    public void selectcurrencygrp(){
        currencygrp_radio.waitUntilClickable();
        currencygrp_radio.click();
    }
    public void selectcurrencypairgrp(){
        currencypairgrp_radio.waitUntilClickable();
        currencypairgrp_radio.click();
    }
    public void searchCurrencygroup(){
        search.waitUntilVisible();
        search.type(groupnametxt);
        act.pause(Duration.ofSeconds(3)).build().perform();

    }
}
