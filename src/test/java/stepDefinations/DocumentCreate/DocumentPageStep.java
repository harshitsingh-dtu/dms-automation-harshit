package stepDefinations.DocumentCreate;

import PageObjects.DocumentPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;

public class DocumentPageStep extends PageObject {

    DocumentPageObject documentPageObject;

    @Given("^User is on the Dashboard$")
    public void user_is_on_the_dashboard() throws Throwable {
        documentPageObject.checkMenuButton();
    }

    @When("^User clicks on Menu bar on Dashboard$")
    public void user_clicks_on_menu_bar_on_dashboard() throws Throwable {
        documentPageObject.clickMenuButton();
    }

    @Then("^User is able to select Document$")
    public void user_is_able_to_select_document() throws Throwable {
        documentPageObject.clickDocumentTab();
    }

    @And("^Verifies the Documents Page$")
    public void verifies_the_documents_page() throws Throwable {
        documentPageObject.verifyDocumentText();
    }

}