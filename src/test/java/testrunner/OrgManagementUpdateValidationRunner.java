package testrunner;

import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features",
        plugin = {"pretty"},
        tags = "@OrgUpdateWorkflow",
        glue = "stepDefinations")
public class OrgManagementUpdateValidationRunner {
    @Managed
    WebDriver driver;
}
