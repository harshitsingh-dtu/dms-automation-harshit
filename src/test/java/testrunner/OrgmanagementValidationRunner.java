package testrunner;

import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/OrgManagementValidationWorkflow.feature",
plugin = "pretty",
tags = "@ValidationWorkflow",
glue = "stepDefinations")


public class OrgmanagementValidationRunner extends PageObject {

@Managed
    WebDriver driver;

}
