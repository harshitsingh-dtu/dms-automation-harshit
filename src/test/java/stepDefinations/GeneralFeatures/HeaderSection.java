package stepDefinations.GeneralFeatures;

import io.cucumber.java.en.Then;
import net.serenitybdd.core.pages.PageObject;
import PageObjects.GeneralFeatures.HeaderSectionObject;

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
}
