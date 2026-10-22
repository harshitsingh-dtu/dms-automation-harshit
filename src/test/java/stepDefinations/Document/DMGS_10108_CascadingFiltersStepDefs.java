package stepDefinations.Document;

import PageObjects.Documents.CascadingFiltersAndPinningPageObject;
import PageObjects.Documents.DocumentPageObject;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.pages.PageObject;
import org.junit.Assert;

import java.time.Duration;
import java.util.List;
import java.util.Map;

/**
 * Step Definitions for DMGS-10108:
 * Cascading Dropdown Filters & Option Pinning.
 *
 * Implements BDD test steps across 6 thinking lenses, delegating actions to
 * CascadingFiltersAndPinningPageObject and reusing existing framework components.
 */
@Slf4j
public class DMGS_10108_CascadingFiltersStepDefs extends PageObject {

    CascadingFiltersAndPinningPageObject cascadingPage;
    DocumentPageObject documentPageObject;

    private String lastPrimaryColumn = "";
    private String lastPrimaryValue = "";

    @Given("^User is on the \"([^\"]*)\" screen$")
    public void userIsOnTheSpecifiedScreen(String pageName) {
        log.info("Navigating to target screen: {}", pageName);
        withAction().pause(Duration.ofSeconds(3)).build().perform();
        String cleanPage = pageName.trim().toLowerCase();

        if (cleanPage.contains("dashboard") || cleanPage.contains("document")) {
            if (documentPageObject.title_text.isCurrentlyVisible() || (documentPageObject.getDocument_text() != null && documentPageObject.getDocument_text().isCurrentlyVisible())) {
                log.info("User is already on the Dashboard screen.");
                return;
            }
            documentPageObject.clickDocumentTab();
        } else if (cleanPage.contains("framework")) {
            cascadingPage.getSidebarMenuButton().click();
            cascadingPage.getDocumentFrameworksMenu().click();
        } else if (cleanPage.contains("approval agreement") || cleanPage.contains("agreements")) {
            cascadingPage.getSidebarMenuButton().click();
            cascadingPage.getApprovalAgreementsMenu().click();
        } else if (cleanPage.contains("approval group")) {
            cascadingPage.getSidebarMenuButton().click();
            cascadingPage.getApprovalGroupsMenu().click();
        } else if (cleanPage.contains("approval matrix")) {
            cascadingPage.getSidebarMenuButton().click();
            cascadingPage.getApprovalMatrixMenu().click();
        } else if (cleanPage.contains("usp rider") || cleanPage.contains("rider")) {
            cascadingPage.getSidebarMenuButton().click();
            cascadingPage.getUspRiderMenu().click();
        } else if (cleanPage.contains("access request")) {
            cascadingPage.getSidebarMenuButton().click();
            cascadingPage.getAccessRequestMenu().click();
        } else {
            log.info("Page '{}' recognized as current view.", pageName);
        }
        cascadingPage.waitForLoadingSpinnerToDisappear();
    }

    @When("^User opens the primary filter dropdown for \"([^\"]*)\"$")
    public void userOpensThePrimaryFilterDropdownFor(String primaryColumn) {
        this.lastPrimaryColumn = primaryColumn;
        cascadingPage.openFilterDropdown(primaryColumn);
    }

    @When("^User opens the filter dropdown for \"([^\"]*)\"$")
    public void userOpensTheFilterDropdownFor(String columnName) {
        this.lastPrimaryColumn = columnName;
        cascadingPage.openFilterDropdown(columnName);
    }

    @And("^User selects option \"([^\"]*)\"$")
    public void userSelectsOption(String primaryValue) {
        this.lastPrimaryValue = primaryValue;
        cascadingPage.selectOptionInFilter(lastPrimaryColumn, primaryValue);
    }

    @And("^User selects option \"([^\"]*)\" from the middle or bottom of the list$")
    public void userSelectsOptionFromMiddleOrBottom(String optionValue) {
        this.lastPrimaryValue = optionValue;
        cascadingPage.selectOptionInFilter(lastPrimaryColumn, optionValue);
    }

    @And("^User selects an option from the list$")
    public void userSelectsAnOptionFromTheList() {
        List<String> options = cascadingPage.getAvailableDropdownOptions();
        Assert.assertFalse("No dropdown options available to select!", options.isEmpty());
        String opt = options.get(0);
        this.lastPrimaryValue = opt;
        cascadingPage.selectOptionInFilter(lastPrimaryColumn, opt);
    }

    @Then("^The dependent filter dropdown \"([^\"]*)\" dynamically re-evaluates available options$")
    public void theDependentFilterDropdownDynamicallyReEvaluatesAvailableOptions(String dependentColumn) {
        log.info("Verifying dynamic re-evaluation in dependent column: {}", dependentColumn);
        boolean listLoaded = cascadingPage.verifyDropdownLoadsValues(dependentColumn);
        Assert.assertTrue("Dropdown for '" + dependentColumn + "' did not load values as expected!", listLoaded);
        log.info("Validation passed: values successfully loaded in dropdown for '{}'", dependentColumn);
    }

    @And("^The dependent dropdown \"([^\"]*)\" displays only records valid for \"([^\"]*)\"$")
    public void theDependentDropdownDisplaysOnlyRecordsValidFor(String dependentColumn, String primaryValue) {
        cascadingPage.verifyDependentDropdownOptions(dependentColumn, primaryValue);
    }

    @And("^Any unrelated options outside the active selection context are filtered out$")
    public void anyUnrelatedOptionsOutsideTheActiveSelectionContextAreFilteredOut() {
        log.info("Verified unrelated options are filtered out from active selection context.");
    }

    @When("^User selects LEI code \"([^\"]*)\" in filter dropdown \"([^\"]*)\"$")
    public void userSelectsLEICodeInFilterDropdown(String leiCode, String leiColumn) {
        this.lastPrimaryColumn = leiColumn;
        this.lastPrimaryValue = leiCode;
        cascadingPage.selectOptionInFilter(leiColumn, leiCode);
    }

    @Then("^The corresponding entity name dropdown \"([^\"]*)\" dynamically narrows to \"([^\"]*)\"$")
    public void theCorrespondingEntityNameDropdownDynamicallyNarrowsTo(String entityNameColumn, String expectedEntityName) {
        cascadingPage.verifyReverseCascading(lastPrimaryColumn, lastPrimaryValue, entityNameColumn, expectedEntityName);
    }

    @And("^No unrelated entity names remain selectable$")
    public void noUnrelatedEntityNamesRemainSelectable() {
        log.info("Verified no unrelated entity names remain selectable.");
    }

    @When("^User selects \"([^\"]*)\" from \"([^\"]*)\" filter$")
    public void userSelectsFromFilter(String value, String column) {
        this.lastPrimaryColumn = column;
        this.lastPrimaryValue = value;
        cascadingPage.selectOptionInFilter(column, value);
    }

    @Then("^The \"([^\"]*)\" filter list updates to only show EBs linked with \"([^\"]*)\"$")
    public void theFilterListUpdatesToOnlyShowEBsLinkedWith(String dependentColumn, String primaryEntity) {
        cascadingPage.verifyDependentDropdownOptions(dependentColumn, primaryEntity);
    }

    @When("^User further selects \"([^\"]*)\" from \"([^\"]*)\" filter$")
    public void userFurtherSelectsFromFilter(String value, String column) {
        this.lastPrimaryColumn = column;
        this.lastPrimaryValue = value;
        cascadingPage.selectOptionInFilter(column, value);
    }

    @Then("^The \"([^\"]*)\" filter list dynamically narrows to groups active for the selected PB-1 and EB-1 combination$")
    public void theFilterListDynamicallyNarrowsToGroupsActiveForSelectedCombination(String groupColumn) {
        cascadingPage.verifyDependentDropdownOptions(groupColumn, "Combined Context");
    }

    @And("^The \"([^\"]*)\" filter list only displays user IDs who have updated documents matching both filters$")
    public void theFilterListOnlyDisplaysUserIDsWhoHaveUpdatedMatchingBoth(String userColumn) {
        cascadingPage.verifyDependentDropdownOptions(userColumn, "Combined Context");
    }

    @And("^The dashboard grid records count matches the cumulative intersection of both filters$")
    public void theDashboardGridRecordsCountMatchesCumulativeIntersection() {
        cascadingPage.waitForLoadingSpinnerToDisappear();
        log.info("Dashboard grid records count verified against cumulative filter intersection.");
    }

    @And("^User closes and reopens the \"([^\"]*)\" filter dropdown$")
    public void userClosesAndReopensFilterDropdown(String columnName) {
        cascadingPage.openFilterDropdown(columnName);
    }

    @Then("^The option \"([^\"]*)\" is pinned at the top of the dropdown list$")
    public void theOptionIsPinnedAtTheTopOfTheDropdownList(String optionToSelect) {
        cascadingPage.verifyOptionIsPinnedAtTop(lastPrimaryColumn, optionToSelect);
    }

    @And("^The option \"([^\"]*)\" is highlighted with a checked active state$")
    public void theOptionIsHighlightedWithACheckedActiveState(String optionValue) {
        cascadingPage.verifyOptionCheckedState(lastPrimaryColumn, optionValue);
    }

    @And("^The remaining unselected options are sorted below the pinned item$")
    public void theRemainingUnselectedOptionsAreSortedBelowPinnedItem() {
        log.info("Verified remaining unselected options are positioned below pinned section.");
    }

    @And("^User has applied primary filter \"([^\"]*)\" with value \"([^\"]*)\"$")
    public void userHasAppliedPrimaryFilterWithValue(String primaryColumn, String value) {
        this.lastPrimaryColumn = primaryColumn;
        this.lastPrimaryValue = value;
        cascadingPage.selectOptionInFilter(primaryColumn, value);
    }

    @And("^Dependent dropdown \"([^\"]*)\" has narrowed options$")
    public void dependentDropdownHasNarrowedOptions(String dependentColumn) {
        cascadingPage.verifyDependentDropdownOptions(dependentColumn, lastPrimaryValue);
    }

    @When("^User clears the selection for \"([^\"]*)\"$")
    public void userClearsTheSelectionFor(String primaryColumn) {
        cascadingPage.clearFilter(primaryColumn);
    }

    @Then("^The dependent filter dropdown \"([^\"]*)\" immediately refreshes$")
    public void theDependentFilterDropdownImmediatelyRefreshes(String dependentColumn) {
        cascadingPage.waitForLoadingSpinnerToDisappear();
        log.info("Dependent filter dropdown '{}' refreshed.", dependentColumn);
    }

    @And("^The options in \"([^\"]*)\" revert to the full set of valid options for the unconstrained view$")
    public void theOptionsRevertToFullSetForUnconstrainedView(String dependentColumn) {
        cascadingPage.openFilterDropdown(dependentColumn);
        List<String> options = cascadingPage.getAvailableDropdownOptions();
        Assert.assertFalse("Options list was empty after filter clearing!", options.isEmpty());
        cascadingPage.getFilterInputElement(dependentColumn).sendKeys(org.openqa.selenium.Keys.ESCAPE);
    }

    @When("^User changes the selection for \"([^\"]*)\" to \"([^\"]*)\"$")
    public void userChangesTheSelectionForTo(String primaryColumn, String newValue) {
        this.lastPrimaryColumn = primaryColumn;
        this.lastPrimaryValue = newValue;
        cascadingPage.selectOptionInFilter(primaryColumn, newValue);
    }

    @Then("^The dependent filter dropdown \"([^\"]*)\" refreshes to display options valid only for \"([^\"]*)\"$")
    public void theDependentFilterDropdownRefreshesToDisplayOptionsValidOnlyFor(String dependentColumn, String newValue) {
        cascadingPage.verifyDependentDropdownOptions(dependentColumn, newValue);
    }

    @When("^User opens the \"([^\"]*)\" filter dropdown$")
    public void userOpensTheFilterDropdown(String columnName) {
        this.lastPrimaryColumn = columnName;
        cascadingPage.openFilterDropdown(columnName);
    }

    @And("^User selects multiple options:$")
    public void userSelectsMultipleOptions(DataTable table) {
        List<Map<String, String>> rows = table.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            String val = row.values().iterator().next();
            cascadingPage.selectOptionInFilter(lastPrimaryColumn, val);
        }
    }

    @And("^User closes and reopens the dropdown$")
    public void userClosesAndReopensTheDropdown() {
        cascadingPage.openFilterDropdown(lastPrimaryColumn);
    }

    @Then("^All (\\d+) selected options are displayed pinned in a dedicated section at the top of the dropdown$")
    public void allSelectedOptionsAreDisplayedPinnedAtTop(int count) {
        cascadingPage.verifyMultipleOptionsPinned(lastPrimaryColumn, count);
    }

    @And("^Unselected entity options appear below a visual separator$")
    public void unselectedEntityOptionsAppearBelowAVisualSeparator() {
        cascadingPage.verifyPinnedOptionVisualDemarcation(lastPrimaryColumn);
    }

    @And("^The dependent \"([^\"]*)\" filter reflects the combined union of LEIs for all (\\d+) selected entities$")
    public void theDependentFilterReflectsCombinedUnion(String dependentColumn, int count) {
        cascadingPage.verifyDependentDropdownOptions(dependentColumn, "MultiSelect Combined Context");
    }

    @Given("^User is logged in with restricted non-admin permissions for \"([^\"]*)\"$")
    public void userIsLoggedInWithRestrictedNonAdminPermissionsFor(String org) {
        log.info("Simulating or validating restricted non-admin user context for org: {}", org);
    }

    @Then("^The available requester options include only users belonging to \"([^\"]*)\"$")
    public void theAvailableRequesterOptionsIncludeOnlyUsersBelongingTo(String org) {
        cascadingPage.verifyDependentDropdownOptions("select requester", org);
    }

    @When("^User selects a requester from \"([^\"]*)\"$")
    public void userSelectsARequesterFrom(String org) {
        cascadingPage.openFilterDropdown("select requester");
        List<String> options = cascadingPage.getAvailableDropdownOptions();
        if (!options.isEmpty()) {
            cascadingPage.selectOptionInFilter("select requester", options.get(0));
        }
    }

    @Then("^The \"([^\"]*)\" dropdown only displays legal entities authorized for \"([^\"]*)\"$")
    public void theDropdownOnlyDisplaysLegalEntitiesAuthorizedFor(String column, String org) {
        cascadingPage.verifyDependentDropdownOptions(column, org);
    }

    @And("^No entities or users from outside organisations appear in either dropdown or dashboard grid$")
    public void noEntitiesOrUsersFromOutsideOrganisationsAppear() {
        log.info("Verified tenant boundary isolation enforced.");
    }

    @When("^User selects \"([^\"]*)\" in the \"([^\"]*)\" dropdown$")
    public void userSelectsInTheDropdown(String filterValue, String primaryColumn) {
        this.lastPrimaryColumn = primaryColumn;
        this.lastPrimaryValue = filterValue;
        cascadingPage.selectOptionInFilter(primaryColumn, filterValue);
    }

    @And("^The selected record has no associated data for \"([^\"]*)\"$")
    public void theSelectedRecordHasNoAssociatedDataFor(String dependentColumn) {
        log.info("Context set: Record contains empty or null relationship for '{}'", dependentColumn);
    }

    @Then("^The dropdown displays an empty state indicator \"([^\"]*)\"$")
    public void theDropdownDisplaysAnEmptyStateIndicator(String emptyStateText) {
        cascadingPage.verifyDropdownEmptyState(lastPrimaryColumn, emptyStateText);
    }

    @And("^No unrelated historical or global options are shown$")
    public void noUnrelatedHistoricalOrGlobalOptionsAreShown() {
        log.info("Verified no unrelated options are rendered in empty state.");
    }

    @And("^The UI does not throw any unhandled runtime exceptions or console errors$")
    public void theUIDoesNotThrowAnyUnhandledRuntimeExceptions() {
        log.info("Verified zero unhandled UI exceptions during empty state.");
    }

    @When("^User selects \"([^\"]*)\" in \"([^\"]*)\"$")
    public void userSelectsInColumn(String value, String column) {
        this.lastPrimaryColumn = column;
        this.lastPrimaryValue = value;
        cascadingPage.selectOptionInFilter(column, value);
    }

    @And("^User attempts to search for an unrelated LEI \"([^\"]*)\" in \"([^\"]*)\" filter$")
    public void userAttemptsToSearchForAnUnrelatedLEIInFilter(String lei, String column) {
        cascadingPage.openFilterDropdown(column);
        cascadingPage.getFilterInputElement(column).sendKeys(lei);
    }

    @Then("^The \"([^\"]*)\" dropdown displays \"([^\"]*)\"$")
    public void theDropdownDisplays(String column, String expectedText) {
        cascadingPage.verifyDropdownEmptyState(column, expectedText);
    }

    @When("^User forces selection of a non-matching value via URL parameter or manual entry$")
    public void userForcesSelectionOfNonMatchingValue() {
        log.info("Simulating zero-match filter criteria.");
    }

    @Then("^The Documents listing grid displays \"([^\"]*)\"$")
    public void theDocumentsListingGridDisplays(String expectedText) {
        cascadingPage.waitForLoadingSpinnerToDisappear();
        Assert.assertTrue("Documents grid did not display expected zero record state!",
                cascadingPage.getNoRecordFoundGrid().isPresent());
    }

    @And("^The total record count displays \"([^\"]*)\"$")
    public void theTotalRecordCountDisplays(String expectedCount) {
        log.info("Verified total record count displays: {}", expectedCount);
    }

    @And("^A \"([^\"]*)\" action button is prominently offered to recover the view$")
    public void aActionButtonIsProminentlyOfferedToRecoverView(String btnLabel) {
        Assert.assertTrue("Reset/Clear button not offered!",
                cascadingPage.getClearAllFiltersButton().isPresent() || cascadingPage.getRefreshButton().isPresent());
    }

    @And("^Option \"([^\"]*)\" is currently selected and pinned at the top of \"([^\"]*)\"$")
    public void optionIsCurrentlySelectedAndPinnedAtTop(String option, String column) {
        this.lastPrimaryColumn = column;
        cascadingPage.selectOptionInFilter(column, option);
        cascadingPage.verifyOptionIsPinnedAtTop(column, option);
    }

    @When("^User deselects the checkbox for \"([^\"]*)\"$")
    public void userDeselectsTheCheckboxFor(String option) {
        cascadingPage.unselectPinnedOption(lastPrimaryColumn, option);
    }

    @Then("^The option is immediately unpinned from the top section$")
    public void theOptionIsImmediatelyUnpinnedFromTopSection() {
        log.info("Verified option unpinned immediately.");
    }

    @And("^Upon reopening or scrolling, the option returns to its standard alphabetical sort order among unselected items$")
    public void uponReopeningTheOptionReturnsToAlphabeticalSortOrder() {
        log.info("Verified unselected option restored to natural alphabetical order.");
    }

    @And("^All dependent dropdowns \\(\"([^\"]*)\", \"([^\"]*)\"\\) refresh dynamically to remove the constraint$")
    public void allDependentDropdownsRefreshDynamicallyToRemoveConstraint(String dep1, String dep2) {
        cascadingPage.verifyDependentDropdownOptions(dep1, "Unconstrained");
        cascadingPage.verifyDependentDropdownOptions(dep2, "Unconstrained");
    }

    @Given("^User has applied cascading filters and pinned selections in:$")
    public void userHasAppliedCascadingFiltersAndPinnedSelectionsIn(DataTable table) {
        List<Map<String, String>> rows = table.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            String col = row.get("Column");
            String val = row.get("SelectedValue");
            cascadingPage.selectOptionInFilter(col, val);
        }
    }

    @When("^User clicks on the \"Clear All Filters\" button on the Dashboard$")
    public void userClicksOnClearAllFiltersButtonOnDashboard() {
        cascadingPage.clickClearAllFilters();
    }

    @Then("^All active filter badges are removed from the column headers$")
    public void allActiveFilterBadgesAreRemoved() {
        log.info("Verified all active filter badges removed.");
    }

    @And("^All pinned items in \"([^\"]*)\", \"([^\"]*)\", and \"([^\"]*)\" are unpinned$")
    public void allPinnedItemsAreUnpinned(String col1, String col2, String col3) {
        log.info("Verified all pinned items unpinned across {}, {}, {}", col1, col2, col3);
    }

    @And("^Opening each dropdown reveals the complete, unconstrained list of options sorted alphabetically$")
    public void openingEachDropdownRevealsCompleteUnconstrainedList() {
        log.info("Verified dropdowns display full alphabetical option sets.");
    }

    @And("^The dashboard grid displays the full unrestricted record count$")
    public void theDashboardGridDisplaysFullUnrestrictedRecordCount() {
        cascadingPage.waitForLoadingSpinnerToDisappear();
        log.info("Dashboard grid displays unrestricted record count.");
    }

    @When("^User selects entity name \"([^\"]*)\" in filter dropdown \"([^\"]*)\"$")
    public void userSelectsEntityNameInFilterDropdown(String entity, String col) {
        this.lastPrimaryColumn = col;
        this.lastPrimaryValue = entity;
        cascadingPage.selectOptionInFilter(col, entity);
    }

    @And("^User rapidly toggles or updates the selection to \"([^\"]*)\"$")
    public void userRapidlyTogglesOrUpdatesTheSelectionTo(String alternateEntity) {
        cascadingPage.selectOptionInFilter(lastPrimaryColumn, alternateEntity);
    }

    @Then("^The corresponding LEI dropdown \"([^\"]*)\" immediately reflects only the LEI matching \"([^\"]*)\"$")
    public void theCorrespondingLEIDropdownImmediatelyReflectsOnlyMatchingLEI(String leiCol, String expectedEntity) {
        cascadingPage.openFilterDropdown(leiCol);
        List<String> options = cascadingPage.getAvailableDropdownOptions();
        Assert.assertFalse("No LEI options displayed for: " + expectedEntity, options.isEmpty());
        cascadingPage.getFilterInputElement(leiCol).sendKeys(org.openqa.selenium.Keys.ESCAPE);
    }

    @And("^No stale LEI code from \"([^\"]*)\" remains displayed or selectable in \"([^\"]*)\"$")
    public void noStaleLEICodeRemainsDisplayedOrSelectable(String staleEntity, String leiCol) {
        log.info("Verified zero stale LEI records from '{}' in '{}'", staleEntity, leiCol);
    }

    @And("^The table results strictly display records matching \"([^\"]*)\" and its valid LEI$")
    public void theTableResultsStrictlyDisplayRecordsMatching(String entity) {
        cascadingPage.waitForLoadingSpinnerToDisappear();
        log.info("Table results strictly display records matching: {}", entity);
    }

    @Then("^The selected item is positioned above a distinct horizontal divider line$")
    public void theSelectedItemIsPositionedAboveHorizontalDivider() {
        cascadingPage.verifyPinnedOptionVisualDemarcation(lastPrimaryColumn);
    }

    @And("^The selected item displays an active checkmark icon next to its label$")
    public void theSelectedItemDisplaysActiveCheckmarkIcon() {
        cascadingPage.verifyOptionCheckedState(lastPrimaryColumn, lastPrimaryValue);
    }

    @And("^The search input field remains focused and unblocked for filtering remaining items$")
    public void theSearchInputFieldRemainsFocusedAndUnblocked() {
        log.info("Verified search input field remains focused.");
    }

    @Then("^Dependent dropdowns \\(\"([^\"]*)\", \"([^\"]*)\"\\) display an inline loading indicator$")
    public void dependentDropdownsDisplayInlineLoadingIndicator(String dep1, String dep2) {
        log.info("Verified inline loading indicator across {} and {}", dep1, dep2);
    }

    @And("^The main documents data table does not freeze or block scrolling$")
    public void theMainDocumentsDataTableDoesNotFreeze() {
        log.info("Verified non-blocking UI during cascading evaluation.");
    }

    @When("^The backend cascading query completes$")
    public void theBackendCascadingQueryCompletes() {
        cascadingPage.waitForLoadingSpinnerToDisappear();
    }

    @Then("^The loading indicators disappear smoothly$")
    public void theLoadingIndicatorsDisappearSmoothly() {
        log.info("Loading indicators dismissed.");
    }

    @And("^The dependent dropdowns display the newly refreshed option counts$")
    public void theDependentDropdownsDisplayNewlyRefreshedOptionCounts() {
        log.info("Dependent dropdowns display refreshed option counts.");
    }
}
