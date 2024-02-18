package stepDefinations.GeneralFeatures;

import PageObjects.Documents.DocumentPageObject;
import PageObjects.Notifications.NotificationPageObject;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

public class RevisedMenuValidationPage extends PageObject {
    DocumentPageObject documentPageObject;
    @Then("Validate osttra details in bottom")
    public void Validate_osttra_details_in_bottom() {
        String bottomtext = documentPageObject.getBottomtext().getText();
        Assert.assertEquals("Proprietary and Confidential",bottomtext);
    }
    @Then("Validate renaming of dashboard to overview")
    public void Validate_renaming_of_dashboard_to_overview() {
        String overview = documentPageObject.getOverview().getText();
        Assert.assertEquals("Overview",overview);
    }
    @Then("Validate Env details beside X icon")
    public void Validate_Env_details_beside_X_icon() {
        String env = documentPageObject.getEnviroment().getText();
        Assert.assertEquals("QA",env);
    }
    @When("User is on about osttra page")
    public void User_is_on_about_osttra_page() {
        documentPageObject.openaboutosttra();
    }
    @Then("Validate about osttra page")
    public void Validate_about_osttra_page() {
        String about = documentPageObject.getAboutpage().getText();
        Assert.assertEquals("read more]",about);
    }
}
