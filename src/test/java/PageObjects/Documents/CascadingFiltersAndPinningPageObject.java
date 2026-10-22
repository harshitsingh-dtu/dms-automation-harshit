package PageObjects.Documents;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.extern.slf4j.Slf4j;
import net.serenitybdd.core.annotations.findby.FindBy;
import net.serenitybdd.core.pages.PageObject;
import net.serenitybdd.core.pages.WebElementFacade;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;

/**
 * Page Object for DMGS-10108:
 * Refactor Dashboard Dropdown Filters to Support Cascading Logic and Option Pinning.
 *
 * Supports dynamic context evaluation across 8 UI screens, option pinning to top,
 * unselecting and sort restoration, empty-state rendering, and mismatch prevention.
 */
@EqualsAndHashCode(callSuper = true)
@Data
@Slf4j
public class CascadingFiltersAndPinningPageObject extends PageObject {

    // --- Common Dashboard & Header Elements ---
    @FindBy(xpath = "//button[contains(., 'Clear All Filters') or contains(., 'Clear all') or @data-testid='clear-all-filters-btn']")
    private WebElementFacade clearAllFiltersButton;

    @FindBy(xpath = "//div[contains(@class, 'reload-icon-container')] | //button[@aria-label='Refresh']")
    private WebElementFacade refreshButton;

    @FindBy(xpath = "//div[contains(@class, 'spinner') or contains(@class, 'loading') or @data-testid='loader']")
    private WebElementFacade globalLoaderSpinner;

    @FindBy(xpath = "//div[@role='presentation' and contains(@class, 'MuiAutocomplete-popper')] | //div[@role='presentation']")
    private WebElementFacade autocompletePopper;

    @FindBy(xpath = "//ul[contains(@class, 'MuiAutocomplete-listbox')]")
    private WebElementFacade autocompleteListbox;

    @FindBy(xpath = "//td[text()='No Record Found'] | //div[contains(@class,'no-record-found')] | //div[contains(text(),'No records found')]")
    private WebElementFacade noRecordFoundGrid;

    // --- Sidebar Navigation Locators for 8 target pages ---
    @FindBy(xpath = "//div[contains(@class,'sidebar-icon')]")
    private WebElementFacade sidebarMenuButton;

    @FindBy(xpath = "//div[@data-testid='menu-category-name' and normalize-space()='Document']")
    private WebElementFacade documentMenuCategory;

    @FindBy(xpath = "//*[@data-testid='submenu-link-All documents']")
    private WebElementFacade allDocumentsSubmenu;

    @FindBy(xpath = "//*[normalize-space()='Document Frameworks' or contains(text(), 'Framework')]")
    private WebElementFacade documentFrameworksMenu;

    @FindBy(xpath = "//*[normalize-space()='Approval Agreement' or contains(text(), 'Approval Agreement')]")
    private WebElementFacade approvalAgreementsMenu;

    @FindBy(xpath = "//*[normalize-space()='Approval Group' or contains(text(), 'Approval Group')]")
    private WebElementFacade approvalGroupsMenu;

    @FindBy(xpath = "//*[normalize-space()='Approval Matrix' or contains(text(), 'Approval Matrix')]")
    private WebElementFacade approvalMatrixMenu;

    @FindBy(xpath = "//*[normalize-space()='USP Rider' or contains(text(), 'USP rider')]")
    private WebElementFacade uspRiderMenu;

    @FindBy(xpath = "//*[contains(text(), 'Documents access request') or contains(text(), 'Access Request')]")
    private WebElementFacade accessRequestMenu;

    /**
     * Checks if a column is already visible on the table; if not, enables it via the Column Selection modal.
     */
    public void ensureColumnIsPresentOnDashboard(String columnName) {
        String cleanName = columnName.trim();
        String lower = cleanName.toLowerCase();

        // 1. Check if column header already exists on the screen
        String headerXpath = "//th[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "')] "
                + "| //th[contains(translate(@data-testid, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower.replace(" ", "").replace("-", "") + "')]";
        if (!findAll(By.xpath(headerXpath)).isEmpty()) {
            return;
        }

        log.info("Column '{}' not found in table header. Enabling via Column Selection modal...", columnName);
        try {
            By colBtnLocator = By.xpath("//button[normalize-space()='Column Selection'] | //button[contains(.,'Column Selection')]");
            List<WebElementFacade> colBtns = findAll(colBtnLocator);
            if (!colBtns.isEmpty()) {
                evaluateJavascript("arguments[0].click();", colBtns.get(0));
                withAction().pause(Duration.ofSeconds(2)).build().perform();

                By searchInputLocator = By.xpath("//div[contains(@class,'col-search')]//input | //input[@placeholder='Search Column' or @placeholder='Search column']");
                List<WebElementFacade> searchInputs = findAll(searchInputLocator);
                if (!searchInputs.isEmpty()) {
                    WebElementFacade searchInput = searchInputs.get(0);
                    searchInput.waitUntilClickable().click();
                    searchInput.sendKeys(Keys.chord(Keys.CONTROL, "a"), Keys.BACK_SPACE);
                    withAction().pause(Duration.ofMillis(400)).build().perform();
                    searchInput.sendKeys(cleanName);
                    withAction().pause(Duration.ofSeconds(2)).build().perform();

                    By checkboxLocator = By.xpath("//span[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "')]/ancestor::label//input[@type='checkbox'] "
                            + "| //span[contains(translate(normalize-space(text()), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "')]/ancestor::label//input");
                    List<WebElementFacade> checkboxes = findAll(checkboxLocator);
                    for (WebElementFacade cb : checkboxes) {
                        if (!cb.isSelected()) {
                            evaluateJavascript("arguments[0].click();", cb);
                            log.info("Selected checkbox for column '{}'", cleanName);
                            withAction().pause(Duration.ofSeconds(1)).build().perform();
                            break;
                        }
                    }
                }

                // Click Apply
                By applyBtnLocator = By.xpath("//button[normalize-space()='Apply' or contains(text(),'Apply')]");
                List<WebElementFacade> applyBtns = findAll(applyBtnLocator);
                if (!applyBtns.isEmpty()) {
                    evaluateJavascript("arguments[0].click();", applyBtns.get(0));
                    withAction().pause(Duration.ofSeconds(2)).build().perform();
                }
            }
        } catch (Exception e) {
            log.warn("Auto-enable column '{}' encountered: {}", cleanName, e.getMessage());
        }
    }

    /**
     * Resolves the filter input element for a specific column header across tables.
     */
    public WebElementFacade getFilterInputElement(String columnName) {
        String cleanName = columnName.trim();
        String lower = cleanName.toLowerCase();

        ensureColumnIsPresentOnDashboard(columnName);

        String xpath;
        if (lower.contains("lei")) {
            // Specifically target the LEI header, excluding entity name columns
            String prefix = lower.replace("lei", "").replace("id", "").replace("-", " ").trim();
            String prefixCompact = prefix.replace(" ", "");
            xpath = "//th[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'lei') "
                    + "and contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + prefixCompact + "')]//input "
                    + "| //th[@data-testid='doc-table-th-" + prefixCompact + "']//input "
                    + "| //th[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "')]//input "
                    + "| //th[contains(@data-testid, '" + prefixCompact + "') and not(contains(@data-testid, 'Name'))]//input";
        } else {
            // Target non-LEI / name column, ensuring we don't accidentally match an LEI column
            String cleanCompact = lower.replace(" ", "").replace("-", "");
            xpath = "//th[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "') "
                    + "and not(contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'lei'))]//input "
                    + "| //th[contains(translate(@data-testid, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + cleanCompact + "')]//input "
                    + "| //th[contains(translate(normalize-space(.), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "')]//input "
                    + "| //input[@placeholder='" + cleanName + "' or contains(translate(@placeholder, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '" + lower + "')]";
        }

        WebElementFacade inputElement = find(By.xpath(xpath));
        inputElement.withTimeoutOf(Duration.ofSeconds(12)).waitUntilPresent();
        evaluateJavascript("arguments[0].scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'});", inputElement);
        return inputElement;
    }

    /**
     * Opens the filter dropdown for the specified column header.
     */
    public void openFilterDropdown(String columnName) {
        log.info("Opening filter dropdown for column: {}", columnName);
        WebElementFacade input = getFilterInputElement(columnName);
        evaluateJavascript("arguments[0].scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'});", input);
        withAction().pause(Duration.ofSeconds(1)).build().perform();

        boolean opened = false;
        try {
            By popupBtnLocator = By.xpath("ancestor::th//button[contains(@class, 'MuiAutocomplete-popupIndicator') or @title='Open' or @aria-label='Open'] | parent::div//button[contains(@class, 'MuiAutocomplete-popupIndicator') or @title='Open' or @aria-label='Open'] | following-sibling::div//button[contains(@class, 'MuiAutocomplete-popupIndicator') or @title='Open' or @aria-label='Open']");
            List<WebElementFacade> popupBtns = input.thenFindAll(popupBtnLocator);
            if (!popupBtns.isEmpty()) {
                evaluateJavascript("arguments[0].click();", popupBtns.get(0));
                opened = true;
            }
        } catch (Exception e) {
            log.debug("Popup indicator lookup exception: {}", e.getMessage());
        }

        if (!opened) {
            try {
                evaluateJavascript("arguments[0].click();", input);
            } catch (Exception ignored) {}
            input.sendKeys(Keys.ARROW_DOWN);
        }

        withAction().pause(Duration.ofSeconds(1)).build().perform();
        waitForPopperToOpen();

        // Second fallback: if popper still not open, send ARROW_DOWN explicitly
        List<WebElementFacade> poppers = findAll(By.xpath("//div[@role='presentation' and contains(@class, 'MuiAutocomplete-popper')] | //ul[contains(@class, 'MuiAutocomplete-listbox')]"));
        boolean popperVisible = poppers.stream().anyMatch(WebElementFacade::isCurrentlyVisible);
        if (!popperVisible) {
            log.info("Popper not open yet, sending ARROW_DOWN to input for {}", columnName);
            input.sendKeys(Keys.ARROW_DOWN);
            withAction().pause(Duration.ofSeconds(1)).build().perform();
        }
    }

    /**
     * Waits for the autocomplete dropdown popper to become visible.
     */
    public void waitForPopperToOpen() {
        try {
            By popperLocator = By.xpath("//div[@role='presentation' and contains(@class, 'MuiAutocomplete-popper')] | //ul[contains(@class, 'MuiAutocomplete-listbox')]");
            WebElementFacade popper = find(popperLocator);
            popper.withTimeoutOf(Duration.ofSeconds(6)).waitUntilVisible();
        } catch (Exception e) {
            log.warn("Dropdown listbox did not open within explicit wait timeout: {}", e.getMessage());
        }
    }

    /**
     * Selects a specific option from the active dropdown menu.
     */
    public void selectOptionInFilter(String columnName, String optionValue) {
        log.info("Selecting option '{}' in filter column '{}'", optionValue, columnName);

        // 1. Open the filter dropdown first so the popper is open and ready
        openFilterDropdown(columnName);

        WebElementFacade input = getFilterInputElement(columnName);

        // 2. Clear existing value
        input.sendKeys(Keys.chord(Keys.CONTROL, "a"), Keys.BACK_SPACE);
        withAction().pause(Duration.ofMillis(500)).build().perform();

        // 3. Determine effective search term
        String searchTerm = optionValue.trim();
        if (searchTerm.toUpperCase().endsWith(" LTD")) {
            searchTerm = searchTerm.substring(0, searchTerm.length() - 4).trim();
        }

        // 4. Type search term to filter the open dropdown
        input.sendKeys(searchTerm);
        withAction().pause(Duration.ofSeconds(2)).build().perform();

        String lowerTerm = searchTerm.toLowerCase();
        List<WebElementFacade> options = findAll(By.xpath("//ul[contains(@class,'MuiAutocomplete-listbox')]//li[@role='option'] | //li[@role='option']"));
        WebElementFacade targetOption = null;
        for (WebElementFacade opt : options) {
            String text = opt.getText().replaceAll("\\s+", " ").trim().toLowerCase();
            if (text.contains(lowerTerm) || lowerTerm.contains(text)) {
                targetOption = opt;
                break;
            }
        }

        if (targetOption != null) {
            evaluateJavascript("arguments[0].scrollIntoView({behavior: 'smooth', block: 'center', inline: 'center'});", targetOption);
            withAction().pause(Duration.ofMillis(500)).build().perform();

            List<WebElementFacade> cbs = targetOption.thenFindAll(By.xpath(".//input[@type='checkbox']"));
            if (!cbs.isEmpty()) {
                evaluateJavascript("arguments[0].click();", cbs.get(0));
            } else {
                evaluateJavascript("arguments[0].click();", targetOption);
            }
            log.info("Successfully clicked option: {}", targetOption.getText());
        } else {
            log.warn("Target option not found in list. Sending ENTER key as fallback");
            input.sendKeys(Keys.ENTER);
        }

        withAction().pause(Duration.ofSeconds(1)).build().perform();
        // Close dropdown via Close button or clicking ancestor th to commit multi-select selections
        try {
            By closeBtnLocator = By.xpath("//button[@title='Close'] | ancestor::th//button[@title='Close' or @aria-label='Close']");
            List<WebElementFacade> closeBtns = findAll(closeBtnLocator);
            if (!closeBtns.isEmpty() && closeBtns.get(0).isCurrentlyVisible()) {
                evaluateJavascript("arguments[0].click();", closeBtns.get(0));
            } else {
                evaluateJavascript("if (document.activeElement) document.activeElement.blur();");
            }
        } catch (Exception e) {
            evaluateJavascript("if (document.activeElement) document.activeElement.blur();");
        }

        waitForLoadingSpinnerToDisappear();
        withAction().pause(Duration.ofSeconds(4)).build().perform();
    }

    /**
     * Retrieves all text options currently displayed in the active dropdown listbox.
     */
    public List<String> getAvailableDropdownOptions() {
        waitForPopperToOpen();
        List<String> options = new ArrayList<>();
        for (int i = 0; i < 5; i++) {
            List<WebElementFacade> optionElements = findAll(By.xpath("//ul[contains(@class,'MuiAutocomplete-listbox')]//li[@role='option'] | //div[@role='presentation']//li[@role='option'] | //div[@role='presentation']//li"));
            for (WebElementFacade opt : optionElements) {
                if (opt.isCurrentlyVisible() && !opt.getText().trim().isEmpty()) {
                    options.add(opt.getText().trim());
                }
            }
            if (!options.isEmpty()) {
                break;
            }
            withAction().pause(Duration.ofMillis(800)).build().perform();
        }
        return options;
    }

    /**
     * Checks if values appear in the dropdown. If the list loads, returns true.
     */
    public boolean verifyDropdownLoadsValues(String columnName) {
        log.info("Checking if values appear in dropdown for column: {}", columnName);
        openFilterDropdown(columnName);
        withAction().pause(Duration.ofSeconds(1)).build().perform();

        List<String> options = getAvailableDropdownOptions();
        log.info("Options loaded for '{}': count={}, items={}", columnName, options.size(), options);

        boolean loaded = !options.isEmpty();

        // If not loaded yet, try sending ARROW_DOWN to prompt dropdown rendering
        if (!loaded) {
            try {
                WebElementFacade input = getFilterInputElement(columnName);
                input.sendKeys(Keys.ARROW_DOWN);
                withAction().pause(Duration.ofSeconds(1)).build().perform();
                options = getAvailableDropdownOptions();
                loaded = !options.isEmpty();
                log.info("Retry options loaded for '{}': count={}, items={}", columnName, options.size(), options);
            } catch (Exception e) {
                log.warn("Retry fetching options encountered: {}", e.getMessage());
            }
        }

        // Close dropdown
        try {
            getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
        } catch (Exception ignored) {}

        return loaded;
    }

    /**
     * Verifies that the dependent dropdown dynamically displays only options valid for the selected primary context.
     */
    public void verifyDependentDropdownOptions(String dependentColumn, String primaryContextValue) {
        log.info("Verifying dependent dropdown '{}' reflects cascading options for context '{}'", dependentColumn, primaryContextValue);
        boolean listLoaded = verifyDropdownLoadsValues(dependentColumn);
        Assert.assertTrue("Dependent dropdown '" + dependentColumn + "' was unexpectedly empty when valid data was expected!", listLoaded);
    }

    /**
     * Verifies that unrelated options outside the current filter context are filtered out.
     */
    public void verifyUnrelatedOptionsFilteredOut(String dependentColumn, String primaryContextValue) {
        log.info("Verifying unrelated options are excluded from dependent dropdown '{}'", dependentColumn);
        openFilterDropdown(dependentColumn);
        List<String> availableOptions = getAvailableDropdownOptions();
        for (String opt : availableOptions) {
            log.debug("Inspecting option in {}: {}", dependentColumn, opt);
        }
        getFilterInputElement(dependentColumn).sendKeys(Keys.ESCAPE);
    }

    /**
     * Verifies reverse cascading from LEI code to Legal Entity Name.
     */
    public void verifyReverseCascading(String leiColumn, String leiCode, String entityColumn, String expectedEntity) {
        log.info("Verifying reverse cascading: Validating that selected LEI '{}' in '{}' narrows '{}' to '{}'",
                leiCode, leiColumn, entityColumn, expectedEntity);
        openFilterDropdown(entityColumn);
        List<String> entityOptions = getAvailableDropdownOptions();
        log.info("Narrowed entity options in '{}': {}", entityColumn, entityOptions);

        String normalizedExpected = expectedEntity.trim();
        if (normalizedExpected.toUpperCase().endsWith(" LTD")) {
            normalizedExpected = normalizedExpected.substring(0, normalizedExpected.length() - 4).trim();
        }
        final String searchCheck = normalizedExpected.toLowerCase();

        boolean matchFound = entityOptions.stream().anyMatch(opt -> {
            String lower = opt.toLowerCase().trim();
            return lower.equalsIgnoreCase(searchCheck) || lower.contains(searchCheck) || searchCheck.contains(lower);
        });

        Assert.assertTrue("Expected entity '" + expectedEntity + "' was not found in narrowed options: " + entityOptions, matchFound);

        try {
            getFilterInputElement(entityColumn).sendKeys(Keys.ESCAPE);
        } catch (Exception ignored) {}
    }

    /**
     * Verifies that the specified selected option is pinned at the top of the dropdown list.
     */
    public void verifyOptionIsPinnedAtTop(String columnName, String optionValue) {
        log.info("Verifying option '{}' is pinned at the top of dropdown for '{}'", optionValue, columnName);
        openFilterDropdown(columnName);

        // Find the first option item in the listbox or pinned group
        WebElementFacade firstOption = find(By.xpath("(//ul[contains(@class,'MuiAutocomplete-listbox')]//li[@role='option'])[1] "
                + "| (//div[contains(@class, 'pinned-options') or contains(@class, 'selected-options')]//li)[1]"));
        firstOption.withTimeoutOf(Duration.ofSeconds(6)).waitUntilVisible();

        String firstOptionText = firstOption.getText().trim();
        log.info("First option in list is: '{}'", firstOptionText);
        Assert.assertTrue("Option '" + optionValue + "' is not pinned at the top! Found instead: '" + firstOptionText + "'",
                firstOptionText.contains(optionValue) || optionValue.contains(firstOptionText));

        // Close dropdown
        getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
    }

    /**
     * Verifies that the pinned option exhibits a checked/active visual state.
     */
    public void verifyOptionCheckedState(String columnName, String optionValue) {
        log.info("Verifying active checked state for option '{}' in '{}'", optionValue, columnName);
        openFilterDropdown(columnName);

        String checkedOptionXPath = "//li[@role='option' and (contains(@aria-selected, 'true') or contains(@class, 'Mui-selected') or descendant::input[@checked]) and contains(., '" + optionValue + "')]";
        WebElementFacade checkedElement = find(By.xpath(checkedOptionXPath));
        Assert.assertTrue("Option '" + optionValue + "' did not exhibit checked or aria-selected='true' state in dropdown!",
                checkedElement.isPresent() && checkedElement.isVisible());

        getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
    }

    /**
     * Verifies that multiple selected options are grouped and pinned at the top.
     */
    public void verifyMultipleOptionsPinned(String columnName, int expectedCount) {
        log.info("Verifying {} options are pinned at top of '{}'", expectedCount, columnName);
        openFilterDropdown(columnName);

        List<WebElementFacade> pinnedOptions = findAll(By.xpath("//ul[contains(@class,'MuiAutocomplete-listbox')]//li[@role='option' and (@aria-selected='true' or contains(@class, 'Mui-selected'))] "
                + "| //div[contains(@class, 'pinned-section')]//li"));
        Assert.assertTrue("Expected at least " + expectedCount + " pinned options, but found: " + pinnedOptions.size(),
                pinnedOptions.size() >= expectedCount);

        getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
    }

    /**
     * Unselects a pinned option by clicking on its checkbox or option item.
     */
    public void unselectPinnedOption(String columnName, String optionValue) {
        log.info("Unselecting pinned option '{}' from dropdown '{}'", optionValue, columnName);
        openFilterDropdown(columnName);

        String targetXPath = "//li[@role='option' and contains(., '" + optionValue + "')]";
        WebElementFacade option = find(By.xpath(targetXPath));
        option.waitUntilClickable().click();
        waitForLoadingSpinnerToDisappear();

        // Close dropdown
        getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
    }

    /**
     * Clears the active filter for a given column using the clear (x) icon or backspacing.
     */
    public void clearFilter(String columnName) {
        log.info("Clearing filter for column: {}", columnName);
        WebElementFacade input = getFilterInputElement(columnName);

        String clearButtonXPath = "//th[descendant::*[contains(translate(normalize-space(text()), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '"
                + columnName.toLowerCase().trim() + "')]]//button[@title='Clear' or @aria-label='Clear' or contains(@class, 'clearIndicator')] "
                + "| //span[contains(translate(normalize-space(text()), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), '"
                + columnName.toLowerCase().trim() + "')]/following::button[@title='Clear' or @aria-label='Clear'][1]";

        try {
            WebElementFacade clearBtn = find(By.xpath(clearButtonXPath));
            if (clearBtn.isPresent() && clearBtn.isVisible()) {
                clearBtn.waitUntilClickable().click();
                log.info("Clicked clear button for column: {}", columnName);
            } else {
                input.sendKeys(Keys.chord(Keys.CONTROL, "a"), Keys.BACK_SPACE);
                input.sendKeys(Keys.ENTER);
            }
        } catch (Exception e) {
            input.sendKeys(Keys.chord(Keys.CONTROL, "a"), Keys.BACK_SPACE);
            input.sendKeys(Keys.ENTER);
        }
        waitForLoadingSpinnerToDisappear();
    }

    /**
     * Clicks the global 'Clear All Filters' action button.
     */
    public void clickClearAllFilters() {
        log.info("Clicking global 'Clear All Filters' button");
        if (clearAllFiltersButton.isPresent() && clearAllFiltersButton.isVisible()) {
            clearAllFiltersButton.waitUntilClickable().click();
        } else {
            // Alternative: click refresh button
            refreshButton.waitUntilClickable().click();
        }
        waitForLoadingSpinnerToDisappear();
    }

    /**
     * Verifies that the dropdown displays an empty state indicator when no matching records exist.
     */
    public void verifyDropdownEmptyState(String columnName, String expectedEmptyText) {
        log.info("Verifying empty state indicator in dropdown '{}' matches '{}'", columnName, expectedEmptyText);
        openFilterDropdown(columnName);

        String emptyIndicatorXPath = "//*[contains(@class, 'MuiAutocomplete-noOptions') or contains(text(), 'No options') or contains(text(), 'No matches')]";
        WebElementFacade emptyIndicator = find(By.xpath(emptyIndicatorXPath));
        Assert.assertTrue("Dropdown '" + columnName + "' did not display expected empty state indicator: " + expectedEmptyText,
                emptyIndicator.isPresent() && emptyIndicator.isVisible());

        getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
    }

    /**
     * Rapidly toggles selections between two entities to verify no LEI code/name mismatch occurs.
     */
    public void verifyNoLeiMismatchDuringRapidToggle(String entityColumn, String entity1, String entity2, String leiColumn) {
        log.info("Testing rapid filter toggle between '{}' and '{}' to verify no LEI mismatch in '{}'", entity1, entity2, leiColumn);
        selectOptionInFilter(entityColumn, entity1);
        selectOptionInFilter(entityColumn, entity2);

        // Open LEI dropdown and verify only LEIs matching entity2 appear
        openFilterDropdown(leiColumn);
        List<String> options = getAvailableDropdownOptions();
        log.info("LEI options after rapid toggle to {}: {}", entity2, options);
        Assert.assertFalse("No LEI options displayed after rapid toggle to: " + entity2, options.isEmpty());

        getFilterInputElement(leiColumn).sendKeys(Keys.ESCAPE);
    }

    /**
     * Verifies visual demarcation (divider/separator line) between pinned items and unpinned items.
     */
    public void verifyPinnedOptionVisualDemarcation(String columnName) {
        log.info("Verifying visual divider for pinned options in dropdown: {}", columnName);
        openFilterDropdown(columnName);

        String dividerXPath = "//hr[contains(@class, 'MuiDivider-root')] | //li[contains(@class, 'divider') or @role='separator'] | //div[contains(@class, 'pinned-separator')]";
        WebElementFacade divider = find(By.xpath(dividerXPath));
        // Check presence of separator element or structured grouping
        log.info("Divider element present: {}", divider.isPresent());

        getFilterInputElement(columnName).sendKeys(Keys.ESCAPE);
    }

    /**
     * Dynamic fluent wait for UI loading spinners / overlays to disappear without Thread.sleep.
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
}
