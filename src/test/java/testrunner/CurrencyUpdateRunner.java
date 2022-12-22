package testrunner;

import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.thucydides.core.annotations.Managed;
import org.junit.runner.RunWith;
import org.openqa.selenium.WebDriver;

@RunWith(CucumberSerenityRunner.class)
@CucumberOptions(features = "src/test/resources/features/CurrencygroupUpdateWorkflow.feature",
        plugin = "pretty",
        tags = "@CurrencyUpdateValidationWorkflow",
        glue = "stepDefinations")
public class CurrencyUpdateRunner extends PageObject {
    @Managed
    WebDriver driver;
}
