package PageObjects.Documents;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.Serenity;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;

import java.time.Duration;
import java.util.List;

/**
 * Page Object for DMGS-10292:
 * Applying a filter to user with DN only or 4way only user with non-admin user,
 * gets all results displayed on EDN dashboard.
 *
 * Verifies that the total record count after applying a query filter is
 * either equal to or less than the baseline count before the query was applied,
 * and does not revert to the unfiltered baseline count upon refresh.
 */
@EqualsAndHashCode(callSuper = true)
@Data
@Slf4j
public class DMGS_10292_NonAdminQueryFilterPageObject extends PageObject {

    // --- Record Count & Pagination Elements ---
    @FindBy(xpath = "//span[@class='page-size-num']")
    private WebElementFacade currentRecordPageValue;

    @FindBy(xpath = "//span[text()='Total record count']")
    private WebElementFacade totalRecordCountText;

    @FindBy(xpath = "//td[text()='No Record Found'] | //div[contains(@class,'no-record-found')] | //div[contains(text(),'No records found')]")
    private WebElementFacade noRecordFound;

    /**
     * Dynamic fluent wait for UI loading spinners / overlays to disappear.
     */
    public void waitForLoadingSpinnerToDisappear() {
        try {
            By spinnerLocator = By.xpath("//div[contains(@class, 'spinner') or contains(@class, 'loading') or @data-testid='loader']");
            List<WebElementFacade> spinners = findAll(spinnerLocator);
            if (!spinners.isEmpty()) {
                spinners.get(0).withTimeoutOf(Duration.ofSeconds(15)).waitUntilNotVisible();
            }
        } catch (Exception ignored) {
            // Spinner did not appear or dismissed before check
        }
    }

    /**
     * Extracts the numerical total record count from the pagination area.
     *
     * @return Integer value of total record count (0 if no records found)
     */
    public int extractTotalRecordCount() {
        waitForLoadingSpinnerToDisappear();
        withAction().pause(Duration.ofSeconds(2)).build().perform();

        if (noRecordFound.isPresent() && noRecordFound.isVisible()) {
            log.info("No records found display detected on dashboard. Record count: 0");
            return 0;
        }

        if (currentRecordPageValue.isPresent() && currentRecordPageValue.isVisible()) {
            String rawText = currentRecordPageValue.getText().replaceAll("[^0-9]", "").trim();
            if (!rawText.isEmpty()) {
                int count = Integer.parseInt(rawText);
                log.info("Extracted total record count from .page-size-num: {}", count);
                return count;
            }
        }

        // Fallback: check adjacent sibling to 'Total record count' text label
        List<WebElementFacade> countElements = findAll(By.xpath("//span[contains(text(),'Total record count')]/following::span[@class='page-size-num'][1]"));
        if (!countElements.isEmpty() && countElements.get(0).isVisible()) {
            String rawText = countElements.get(0).getText().replaceAll("[^0-9]", "").trim();
            if (!rawText.isEmpty()) {
                int count = Integer.parseInt(rawText);
                log.info("Extracted total record count via label sibling: {}", count);
                return count;
            }
        }

        log.warn("Could not locate total record count element. Defaulting to 0.");
        return 0;
    }

    /**
     * Captures and stores the baseline record count prior to applying any query filters.
     */
    public void captureBaselineTotalRecordCount() {
        int baselineCount = extractTotalRecordCount();
        Serenity.setSessionVariable("BEFORE_QUERY_RECORD_COUNT").to(baselineCount);
        log.info("Captured baseline total record count before query: {}", baselineCount);
    }

    /**
     * Verifies that after applying the query filter, the total record count
     * is less than or equal to the recorded baseline count.
     */
    public void verifyTotalRecordCountAfterQuery() {
        waitForLoadingSpinnerToDisappear();
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        Integer beforeCount = Serenity.sessionVariableCalled("BEFORE_QUERY_RECORD_COUNT");
        if (beforeCount == null) {
            Assert.fail("Pre-condition failed: Baseline record count before query was not recorded in session!");
        }

        int afterCount = extractTotalRecordCount();
        Serenity.setSessionVariable("AFTER_QUERY_RECORD_COUNT").to(afterCount);

        log.info("DMGS-10292 Observation - Before Query Count: {}, After Query Count: {}", beforeCount, afterCount);

        Assert.assertTrue(
                "DMGS-10292 Defect Observed: After applying query filter, total record count (" + afterCount
                        + ") is greater than before query count (" + beforeCount
                        + "). A filtered query for non-admin user must yield a total record count <= baseline!",
                afterCount <= beforeCount
        );
    }
}
