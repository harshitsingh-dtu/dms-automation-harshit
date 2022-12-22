package testrunner;


import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/DocumentPageValidation.feature",
        plugin = {"pretty"},
        tags = "@DocumentCreateWorkflow",
        glue = "stepDefinations")

public class DocumentValidationRunner extends PageObject {
    @Managed
    WebDriver driver;
}
