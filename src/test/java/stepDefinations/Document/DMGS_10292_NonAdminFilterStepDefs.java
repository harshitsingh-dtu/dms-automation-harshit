package stepDefinations.Document;

import PageObjects.Documents.DMGS_10292_NonAdminQueryFilterPageObject;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;

/**
 * Step definitions for DMGS-10292:
 * Applying a filter to user with DN only or 4way only user with non-admin user,
 * gets all results displayed on EDN dashboard.
 *
 * Verifies that the total record count after applying a query filter is
 * either equal to or less than the baseline count before the query was applied,
 * and persists after page refresh.
 */
@Slf4j
public class DMGS_10292_NonAdminFilterStepDefs extends PageObject {

    DMGS_10292_NonAdminQueryFilterPageObject nonAdminQueryPage;

    @Given("User captures the baseline total record count on the document dashboard")
    public void userCapturesTheBaselineTotalRecordCountOnTheDocumentDashboard() {
        log.info("Executing step: Capturing baseline total record count before query filter...");
        nonAdminQueryPage.captureBaselineTotalRecordCount();
    }

    @Then("User observes that the total record count is less than or equal to the before query count")
    public void userObservesThatTheTotalRecordCountIsLessThanOrEqualToBeforeQueryCount() {
        log.info("Executing step: Verifying total record count after query is <= baseline record count");
        nonAdminQueryPage.verifyTotalRecordCountAfterQuery();
    }

}
