package testrunner;
import io.cucumber.junit.CucumberOptions;
import io.cucumber.junit.CucumberSerenityRunner;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.cucumber.CucumberWithSerenity;
import org.junit.runner.RunWith;

@RunWith(CucumberWithSerenity.class)
@CucumberOptions(
        features = "@target/rerun.txt", // <-- Note the '@' symbol
        glue = "stepDefinations",
        plugin = {
                "pretty",
                "json:target/serenity/cucumber_rerun.json"
        }
)
public class FailedTestsRunner extends PageObject {
}
