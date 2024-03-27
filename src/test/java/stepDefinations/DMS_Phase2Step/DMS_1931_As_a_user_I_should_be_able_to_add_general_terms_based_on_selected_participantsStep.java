package stepDefinations.DMS_Phase2Step;

import PageObjects.DMS_PHASE2PageObject.DMS_1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject;
import PageObjects.Documents.DocumentCreateNewPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
@Slf4j
public class DMS_1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsStep extends PageObject {
    DMS_1931_As_a_user_I_should_be_able_to_add_general_terms_based_on_selected_participantsPageObject dms1931;
    DocumentCreateNewPageObject documentCreateNewPageObject;
    DocumentPageObject documentPageObject;
    @When("User will fill in all the fields")
    public void userWillFillInAllTheFields(DataTable table) {
        dms1931.select_random_doctype();
        dms1931.select_random_actingAs();
        if (dms1931.getSelectDocType().getText().equalsIgnoreCase("4 Way")){
            documentCreateNewPageObject.clickSelectPartiesAsPB1(table);
            documentCreateNewPageObject.randomEnterClient1();
            documentCreateNewPageObject.randomEnterPrimeBroker2();
            documentCreateNewPageObject.randomEnterClient2();
        }
        else {

        }
    }

    @And("General Tab should be visible to the User, along with the other tabs")
    public void generalTabShouldBeVisibleToTheUserAlongWithTheOtherTabs() {

    }

    @Then("Document Create Successfully message should be visible to the User and would be redirected to next screen")
    public void documentCreateSuccessfullyMessageShouldBeVisibleToTheUserAndWouldBeRedirectedToNextScreen() {
    }
}
