package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/Permissions/ApprovalGroupPermissions.feature",
        plugin = "pretty",
        tags = "@dmsphase1",
        glue = "stepDefinations")
public class UserManagementRunner extends PageObject {
    @Managed
    WebDriver driver;
}
