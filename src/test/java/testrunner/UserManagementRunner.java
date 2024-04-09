package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/DMS_Phase2/DMS-1615.feature",
        plugin = "pretty",
        tags = "@dmsphase2",
        glue = "stepDefinations")
public class UserManagementRunner extends PageObject {
    @Managed
    WebDriver driver;
}
