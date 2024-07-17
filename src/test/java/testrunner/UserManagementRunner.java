package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/PulseCheck",
        plugin = "pretty",
//        tags = "@PRF and not @MR",
        tags = "@PulseCheck and not @PRF",
        glue = "stepDefinations")
public class UserManagementRunner extends PageObject {
    @Managed
    WebDriver driver;
}