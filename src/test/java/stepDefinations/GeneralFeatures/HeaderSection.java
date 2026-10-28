package stepDefinations.GeneralFeatures;

import PageObjects.DocumentFrameworkPageObject.DocumentFrameworkPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
import PageObjects.GeneralFeatures.HeaderSectionObject;
import org.junit.Assert;
import java.time.Duration;

public class HeaderSection extends PageObject {
    HeaderSectionObject HeaderSection;

    @Then("User validates the QA environment")
    public void Validate_Env()
    {
        HeaderSection.validateEnv();
    }

    @Then("User validates the App logo")
    public void Validate_AppLogo()
    {
        HeaderSection.validateAppLogo();
    }

    @Then("User validates the Messages in header section")
    public void validate_Message()
    {
        HeaderSection.validateMessage();
    }
    @Then("User validates the User Details in header section")
    public void validate_User_Details()
    {
        HeaderSection.validateUserDetails();
    }
    @Then("User validates the Help in header section")
    public void validate_Help_Section()
    {
        HeaderSection.validateHelpSection();
    }
    @Then("User clicks on {string}")
    public void userClicksOn(String text) {
        HeaderSection.clickOnTExt(text);
    }
    @And("User clicks on the profile menu")
    public void user_clicks_on_profile_menu() {
        HeaderSection.clickProfileMenu();
    }

    @And("Verify mail and web are hyperlinks")
    public void verifyMailAndWebAreHyperlinks() {
        Assert.assertEquals(HeaderSection.getWeb().getTagName(),"a");
        Assert.assertEquals(HeaderSection.getMail().getTagName(),"a");
    }

    @Then("Click on close icon")
    public void clickOnCloseIcon() {
        HeaderSection.getCloseIcon().withTimeoutOf(Duration.ofSeconds(10)).waitUntilClickable();
        try {
            HeaderSection.getCloseIcon().click();
        } catch (Exception e) {
            evaluateJavascript("arguments[0].click();", HeaderSection.getCloseIcon());
        }
    }

    @And("Verify the email mentioned is hyperlink")
    public void verifyTheEmailMentionedIsHyperlink() {
        Assert.assertEquals(HeaderSection.getSupportEmail().getTagName(),"a");
    }

    @Then("User verifies the screen header is {string}")
    public void user_verifies_the_screen_header_is(String expectedHeader) {
        HeaderSection.verifyScreenHeader(expectedHeader);
    }
    @Then("User verifies the popup modal header is {string} and closes it")
    public void user_verifies_the_popup_modal_header_is_and_closes_it(String expectedHeader) {
        HeaderSection.verifyPopupHeaderAndClose(expectedHeader);
    }
}
