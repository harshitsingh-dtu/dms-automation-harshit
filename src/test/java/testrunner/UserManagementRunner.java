package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/",
        plugin = "pretty",
//        tags = "@TC=6627",
        tags = "@AssociatedDocCount_And_EnforcementRules",
        glue = "stepDefinations")
public class UserManagementRunner extends PageObject {
}