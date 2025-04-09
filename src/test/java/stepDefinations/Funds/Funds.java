package stepDefinations.Funds;

import PageObjects.Funds.FundsPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;

@Slf4j
public class Funds extends PageObject {
    DocumentPageObject documentPageObject;
    FundsPageObject Funds;

    @Then("^User validates the Add Funds Options for 4way$")
    public void ValidateAddFundsOptions4way() {
        Assert.assertEquals(Funds.getAddFunds_Size().size(),2);
    }
    @Then("^User validates the Add Funds Options for DN$")
    public void ValidateAddFundsOptions_DN() {
        Assert.assertTrue(Funds.getAddFunds().isVisible());
    }
    @Then("^User clicks on Add fund button$")
    public void click_AddFunds() {
        Funds.getAddFunds().click();
        withAction().pause(Duration.ofSeconds(2)).build().perform();
        Assert.assertTrue(Funds.getSearchFundBar().isVisible());
    }
    @Then("^Validate the elements on Funds Page$")
    public void validate_AddFundsElements() {
        Assert.assertTrue(Funds.getFundHeader().isVisible());
        Assert.assertTrue(Funds.getSearchFundBar().isVisible());
        Assert.assertTrue(Funds.getSearchAddedFundList().isVisible());
        Assert.assertTrue(Funds.getCancelButton().isVisible());
        Assert.assertTrue(Funds.getSaveButton().isVisible());
    }
    @Then("^User add the funds$")
    public void click_AddFunds(DataTable table) {
        Funds.addFunds(table);
    }
    @Then("^User validates the added funds$")
    public void validate_AddedFunds(DataTable table) {
       Assert.assertTrue(Funds.validatedAddedFunds(table));
    }
    @Then("^Verify Add button visible while adding new Funds in Search box$")
    public void verify_AddingNewFunds() {
        Funds.AddingNewFunds();

    }

}