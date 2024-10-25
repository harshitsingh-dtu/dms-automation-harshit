package stepDefinations.Document;

import PageObjects.Documents.DocumentCreateNewPageObject;
import PageObjects.Documents.DocumentPageObject;
import PageObjects.Documents.DocumentScreenPageObject;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import lombok.Getter;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.util.List;

@Slf4j
@Getter
@Setter
public class DocumentScreenValidationsPageStep extends PageObject {
    DocumentPageObject documentPageObject;
    DocumentCreateNewPageObject documentCreateNewPageObject;
    DocumentScreenPageObject documentScreenPageObject;
    @Given("User will be redirected to create new document screen after clicking Create New Document button")
    public void user_will_be_redirected_to_create_new_document_screen_after_clicking_create_new_document_button() {
        documentPageObject.clickMenuButton();
        documentPageObject.clickDocumentTab();
    }
    @Then("User will be able to see all the elements on the Create New Document screen")
    public void user_will_be_able_to_see_all_the_elements_on_the_create_new_document_screen() {
        Assert.assertTrue(documentCreateNewPageObject.clickNewDocument());
    }
    @Then("User is able to type into all the fields")
    public void user_is_able_to_type_into_all_the_fields(List<String> PrimeBroker1, List<String> PrimeBroker2, List<String> Client1, List<String> Client2) {
//        documentCreateNewPageObject.clickSelectParties(PrimeBroker1, PrimeBroker2, Client1, Client2);
        documentScreenPageObject.clickDiscardButton();
    }

}