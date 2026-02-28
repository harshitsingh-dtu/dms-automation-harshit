package PageObjects.Currency;

import com.google.common.collect.Maps;
import io.cucumber.datatable.DataTable;
import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.By;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
@Slf4j
@Data
public class CurrencygroupPageObject extends PageObject {
    Actions act=new Actions(getDriver());

    @FindBy(xpath="//div[contains(@class,'header-wrapper')]//img[@alt='menu-drag-icon']")//Rule-2: Go to every page in an app. & identify all elements using @findBy, @findBys & @findAll annotations & store them in specific java class in POM
    private WebElementFacade navigation_btn;

    @FindBy(xpath ="//div[text()='Currencies Group']")//div[text()='Currencies Group']
    private WebElementFacade currencygrp_btn;//button[text()='Currencies groups']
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

    @FindBy(xpath ="(//button[text()='Update'])")//button[text()='Update']
    private WebElementFacade update_btn;//button[text()='Update'][1]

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

    @FindBy(xpath = "//table[@class=\"csm_standard_table undefined\"]//tbody//tr//td[1]")
    private WebElementFacade searchedresult_grpname;

    @FindBy(xpath = "//input[@id = 'select-all-checkbox-id-Deliverable']")
    private WebElementFacade selectAll_Deliverable;


    public void Selectallcurrency(){
        selectAll_Deliverable.waitUntilPresent();
        selectAll_Deliverable.waitUntilClickable().click();
    }

    public  void navigateToCurrencyscreen(){
        try {
            withAction().pause(Duration.ofSeconds(8)).build().perform();
            navigation_btn.waitUntilClickable().click();
            if(currencygrp_btn.isVisible()){
                currencygrp_btn.waitUntilClickable().click();
            }
            else {
                groupstemplate_btn.waitUntilClickable().click();
                currencygrp_btn.waitUntilClickable().click();
            }
            withAction().pause(Duration.ofSeconds(3)).build().perform();
        }catch (Exception e){
            log.error("Not able to navigate to the currency screen");
            Assert.fail();
        }

    }

    public  void navigateToCurrencyscreenAgain(){
        try {
            navigation_btn.waitUntilVisible();
            navigation_btn.click();
//            groupstemplate_btn.waitUntilVisible();
//            groupstemplate_btn.click();
            currencygrp_btn.waitUntilClickable();
            currencygrp_btn.click();
        }catch (Exception e){
            log.error("Not able to navigate to the currency screen");
            Assert.fail();
        }

    }


    public void checkifonCurrencygrpscreen(){
        try {
            withAction().pause(Duration.ofSeconds(2)).build().perform();
            currencygrp_text.waitUntilVisible();
            Assert.assertEquals("Currencies groups",currencygrp_text.getText().trim());
        }catch (AssertionError e){
            log.error("Not able to check whether on the currency screen");
            Assert.fail();
        }

    }

    public void navigatetoCurrencyPairgroupscreenAlone(){
        currencyPairgrp_tab.waitUntilClickable();
        currencyPairgrp_tab.click();
    }

    public void navigatetoCurrencyPairgroupscreen(){
        try {
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            currencyPairgrp_tab.waitUntilClickable();
            currencyPairgrp_tab.click();
            currencyPairgrp_text.waitUntilVisible();
            Assert.assertEquals("Currencies-pair group",currencyPairgrp_text.getText().trim());
            withAction().pause(Duration.ofSeconds(4)).build().perform();
        }catch (Exception e){
            log.error("Not able to check whether on the currency-pair group screen");
            getDriver().close();
        }

    }

    public void searchCurrencygroup(List<String> currency_group){
        search.waitUntilPresent();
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
        if(searchedCurrency.isPresent()){
            withAction().pause(Duration.ofSeconds(10)).build().perform();
            delete_btn.waitUntilVisible().click();
            withAction().pause(Duration.ofSeconds(5)).build().perform();
            log.info("Successfully Deleted the currency pair group");
        }
        else{
            log.error("Searched Currency not available");
        }
    }
    public void searchCurrencyPairgroup(List<String> name){

        search.waitUntilVisible();
        search.type(name.get(1)).waitUntilVisible();
        withAction().pause(Duration.ofSeconds(10)).build().perform();
    }

    public void navigateToCurrencygroupUpdatescreen(){
        update_btn.waitUntilClickable();
        update_btn.click();
        withAction().pause(Duration.ofSeconds(5)).build().perform();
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
            log.error("Not able to delete the existing currency");
        }

    }
    public void clickCurrencyGroupSearch_bar(DataTable table){
        List<Map<String, String>> data = table.asMaps(String.class, String.class);
        Map<String,String> dataTable_map= data.get(0);
        HashMap<String, String> dataTable = Maps.newHashMap(dataTable_map);
        try{
            search.waitUntilVisible().click();
            search.clear();
            typeInto(search,dataTable.get("Currency group"));
            act.pause(Duration.ofSeconds(2)).build().perform();
        }catch (Exception e){
            log.error("Unable to type-->"+e);
            Assert.fail();
        }
    }

    public boolean checkCurrencyResult() {
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        return !noRecordFound_txt.isVisible();

    }

    public void validateCurrencyGroupNameMaxLength() {
        WebElementFacade groupNameInput = find(By.xpath("//input[@placeholder=\"Enter currencies group name\"]"));
        groupNameInput.waitUntilVisible();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < 51; i++) {
            sb.append("A");
        }
        String overLimitText = sb.toString();
        groupNameInput.clear();
        groupNameInput.sendKeys(overLimitText);
        String actualValue = groupNameInput.getValue();
        log.info("Actual length entered in field: " + actualValue.length());
        if (actualValue.length() > 50) {
            throw new AssertionError("Group Name field accepts more than 50 characters.");
        } else {
            log.info("Group Name field correctly restricts input to 50 characters.");
        }
    }
}