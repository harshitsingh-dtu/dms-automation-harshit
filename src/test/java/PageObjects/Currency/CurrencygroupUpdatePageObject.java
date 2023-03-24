package PageObjects.Currency;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.openqa.selenium.Keys;
import org.openqa.selenium.interactions.Actions;

import java.time.Duration;
import java.util.List;
@Slf4j
@Data
public class CurrencygroupUpdatePageObject extends PageObject {
    Actions act=new Actions(getDriver());
    @FindBy(xpath ="//input[@placeholder='Search currencies']")
    private WebElementFacade searchSelectCurrency;

    @FindBy(xpath ="//div[1][@class='card ']")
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


    public void checkifsearchcurrency(){
        searchSelectCurrency.waitUntilVisible();
        searchSelectCurrency.clear();
        String currency="CNH";
        searchSelectCurrency.type(currency);
        searchedCurrency.waitUntilVisible();
        //searchedCurrency.shouldContainOnlyText(currency);
    }

    public void checkifsearchcurrencyPair() {
        act.pause(Duration.ofSeconds(5)).build().perform();
        searchSelectCurrency.waitUntilVisible();
        searchSelectCurrency.clear();
        String currencyPair="AUD-CNH";
        searchSelectCurrency.type(currencyPair);
        searchedCurrency.waitUntilVisible();
    }
    public void search_for_the_currency_and_select_them(List<String> selectcurrencyList){
        String[] selectCurrency={"ZWD","SIT","MRO"};
        for (int begin=1;begin<selectcurrencyList.size();begin++){
            searchSelectCurrency.waitUntilVisible();
            searchSelectCurrency.clear();
            searchSelectCurrency.type(selectcurrencyList.get(begin));
            searchedCurrency.waitUntilVisible();
            searchedCurrency.click();
        }
    }
    public void updated_search_for_the_currency_and_select_them(List<String> updated_currencyList){
        String[] selectCurrency={"AED","BDF","LVL"};
        for (int begin=1;begin<updated_currencyList.size();begin++){
            searchSelectCurrency.waitUntilVisible();
            searchSelectCurrency.clear();
            searchSelectCurrency.type(updated_currencyList.get(begin));
            searchedCurrency.waitUntilVisible();
            searchedCurrency.click();
        }
    }

    public void search_for_the_currency_pair_and_select_them(List<String> selectcurrencyList){
        try {
            for (int begin=1;begin<selectcurrencyList.size();begin++){
                searchSelectCurrency.waitUntilVisible();
                searchSelectCurrency.clear();
                searchSelectCurrency.type(selectcurrencyList.get(begin));
                searchedCurrency.waitUntilVisible();
                searchedCurrency.click();
            }
        }catch (Exception e){
            log.error("Not able to search for the currency pair");
        }

    }

    public void update_search_for_the_currency_pair_and_select_them(List<String> updatedcurrencyList){
        act.pause(Duration.ofSeconds(12)).build().perform();
        try {
            for (int begin=1;begin<updatedcurrencyList.size();begin++){
                searchSelectCurrency.waitUntilVisible();
                searchSelectCurrency.clear();
                searchSelectCurrency.type(updatedcurrencyList.get(begin));
                searchedCurrency.waitUntilVisible();
                searchedCurrency.click();
            }
        }catch (Exception e){
            log.error("Not able to update the selected currencies");
        }

        //in case currency not found
    }

    public void remove_the_currency_after_searching_them(List<String> remove_currencyList){
        String[] selectCurrency={"ZWD","SIT","MRO"};
        for (int begin=1;begin<remove_currencyList.size();begin++){
            searchRemoveCurrency.waitUntilVisible();
            searchRemoveCurrency.clear();
            searchRemoveCurrency.type(remove_currencyList.get(begin));
            searchedRemoveCurrency.waitUntilVisible();
            searchedRemoveCurrency.click();
        }
    }
    public void remove_the_currency_pair_after_searching_them(List<String> removecurrencyList){
       try {
           for (int begin=1;begin<removecurrencyList.size();begin++){
               searchRemoveCurrency.waitUntilVisible();
               searchRemoveCurrency.clear();
               searchRemoveCurrency.type(removecurrencyList.get(begin));
               searchedRemoveCurrency.waitUntilVisible();
               searchedRemoveCurrency.click();
           }
       }catch (Exception e){
           log.error("Not able to remove the currencies");
       }

    }


    public void removeallcurrency(){
        removeall_btn.waitUntilClickable();
        removeall_btn.click();
    }

    public void submitChanges(){
        submit_btn.waitUntilClickable();
        submit_btn.click();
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
