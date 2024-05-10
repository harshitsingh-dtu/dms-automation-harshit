package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/DMS_PHASE2/DMS-1548/DMS_1548_2_Product_group.feature",
        plugin = "pretty",
        tags = "@document_type=3-way",
        glue = "stepDefinations")
public class UserManagementRunner extends PageObject {
    @Managed
    WebDriver driver;
}