package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/",
        plugin = "pretty",
//        tags = "@document_type=4-way and not @MR",
        tags = "@document_type=4-way and @approvalgroup",
        glue = "stepDefinations")
public class UserManagementRunner extends PageObject {
    WebDriver driver;
}