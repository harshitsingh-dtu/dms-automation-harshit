package PageObjects;

import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;

public class CurrencygroupUpdatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath ="//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[2]/div[2]/div[1]/div[1]/div[2]/div[1]/input[1]")
    private WebElementFacade searchSelectCurrency;

    @FindBy(xpath ="//body[1]/div[1]/div[1]/div[2]/div[1]/div[2]/div[2]/div[2]/div[1]/div[2]/div[1]/div[1]")
    private WebElementFacade searchedCurrency;


    @FindBy(xpath ="//div[contains(@class,'filter')]//input[contains(@placeholder,'Search currencies')]")
    private WebElementFacade searchRemoveCurrency;

    @FindBy(xpath ="//div[contains(@class,'card card-select')]")
    private WebElementFacade searchedRemoveCurrency;

    @FindBy(xpath ="//button[normalize-space()='Cancel']")
    private WebElementFacade cancel_btn;

    @FindBy(xpath ="//input[@placeholder='Enter currencies group name']")
    private WebElementFacade groupname;

    @FindBy(xpath = "//button[normalize-space()='Remove All']")
    private WebElementFacade removeall_btn;

    @FindBy(xpath = "//input[@placeholder='Select Organisation']")
    private WebElementFacade organizationName;

    @FindBy(xpath = "//button[normalize-space()='Submit']")
    private WebElementFacade submit_btn;

    public WebElementFacade getsearchSelectCurrency() { return searchSelectCurrency;}
    public WebElementFacade getsearchedCurrency() { return searchedCurrency;}
    public WebElementFacade getsearchRemoveCurrency() { return searchRemoveCurrency;}
    public WebElementFacade getsearchedRemoveCurrency() { return searchedRemoveCurrency;}
    public WebElementFacade getcancel_btn() { return cancel_btn;}
    public WebElementFacade getgroupname() { return groupname;}
    public WebElementFacade getRemoveall_btn(){return removeall_btn;}
    public WebElementFacade getOrganizationName(){return organizationName;}
    public WebElementFacade getSubmit_btn(){return submit_btn;}


    public void checkifsearchcurrency(){
        searchSelectCurrency.waitUntilVisible();
        searchSelectCurrency.clear();
        String currency="CNH";
        searchSelectCurrency.type(currency);
        searchedCurrency.waitUntilVisible();
        //searchedCurrency.shouldContainOnlyText(currency);
    }

    public void checkifsearchcurrencyPair() throws InterruptedException {
        Thread.sleep(12000);
        searchSelectCurrency.waitUntilVisible();
        searchSelectCurrency.clear();
        String currencyPair="AUD-CNH";
        searchSelectCurrency.type(currencyPair);
        searchedCurrency.waitUntilVisible();
    }
    public void search_for_the_currency_and_select_them(){
        String[] selectCurrency={"ZWD","SIT","MRO"};
        for (int begin=0;begin<selectCurrency.length;begin++){
            searchSelectCurrency.waitUntilVisible();
            searchSelectCurrency.clear();
            searchSelectCurrency.type(selectCurrency[begin]);
            searchedCurrency.waitUntilVisible();
            searchedCurrency.click();
        }
    }
    public void updated_search_for_the_currency_and_select_them(){
        String[] selectCurrency={"AED","BDF","LVL"};
        for (int begin=0;begin<selectCurrency.length;begin++){
            searchSelectCurrency.waitUntilVisible();
            searchSelectCurrency.clear();
            searchSelectCurrency.type(selectCurrency[begin]);
            searchedCurrency.waitUntilVisible();
            searchedCurrency.click();
        }
    }

    public void search_for_the_currency_pair_and_select_them(){
        String[] selectCurrencyPair={"AUD-RUB","GBP-TRY","USD-LVL"};
        for (int begin=0;begin<selectCurrencyPair.length;begin++){
            searchSelectCurrency.waitUntilVisible();
            searchSelectCurrency.clear();
            searchSelectCurrency.type(selectCurrencyPair[begin]);
            searchedCurrency.waitUntilVisible();
            searchedCurrency.click();
        }
        //in case currency not found
    }

    public void update_search_for_the_currency_pair_and_select_them(){
        act.pause(Duration.ofSeconds(12)).build().perform();
        String[] selectCurrencyPair={"CAD-SAR","BRL-GBP"};
        for (int begin=0;begin<selectCurrencyPair.length;begin++){
            searchSelectCurrency.waitUntilVisible();
            searchSelectCurrency.clear();
            searchSelectCurrency.type(selectCurrencyPair[begin]);
            searchedCurrency.waitUntilVisible();
            searchedCurrency.click();
        }
        //in case currency not found
    }

    public void remove_the_currency_after_searching_them(){
        String[] selectCurrency={"ZWD","SIT","MRO"};
        for (int begin=0;begin<selectCurrency.length;begin++){
            searchRemoveCurrency.waitUntilVisible();
            searchRemoveCurrency.clear();
            searchRemoveCurrency.type(selectCurrency[begin]);
            searchedRemoveCurrency.waitUntilVisible();
            searchedRemoveCurrency.click();
        }
    }
    public void remove_the_currency_pair_after_searching_them(){
        String[] selectCurrencypair={"AUD-HKD","JPY-MXN","SGD-HKD"};
        for (int begin=0;begin<selectCurrencypair.length;begin++){
            searchRemoveCurrency.waitUntilVisible();
            searchRemoveCurrency.clear();
            searchRemoveCurrency.type(selectCurrencypair[begin]);
            searchedRemoveCurrency.waitUntilVisible();
            searchedRemoveCurrency.click();
        }
    }


    public void removeallcurrency(){
        removeall_btn.waitUntilClickable();
        removeall_btn.click();
    }

    public void submitChanges(){
        submit_btn.waitUntilClickable();
        submit_btn.click();
        act.pause(Duration.ofSeconds(4)).build().perform();
    }

    public void cancelChanges(){
        cancel_btn.waitUntilClickable();
        cancel_btn.click();
    }

    public void change_the_currency_group_name(){
        String groupnametxt="auto_test";
        groupname.waitUntilVisible();
        groupname.clear();
        groupname.type(groupnametxt);
    }
    public void change_the_organization(){
        String orgName="elemission";
       // organizationName.click();
        organizationName.clear();
        //organizationName.waitUntilClickable();
        organizationName.type(orgName);
        organizationName.sendKeys(Keys.ARROW_DOWN,Keys.RETURN);

    }


}
