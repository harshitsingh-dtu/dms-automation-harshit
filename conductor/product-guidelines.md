# Product Guidelines: Ostra_DMS

## 1. Automation Principles
### 1.1 Gherkin Style: Declarative (High-level)
- Scenarios should be written to express business intent rather than low-level UI interactions.
- Avoid technical jargon (e.g., "click", "type") in feature files. Focus on outcomes like "submit valid document".

### 1.2 Architectural Pattern: Page Object Model (POM)
- The framework should primarily follow the **Page Object Model** pattern.
- Encapsulate page elements and actions within dedicated Page Object classes located in `src/test/java/PageObjects/`.
- Ensure Page Objects are modular and reusable across multiple test scenarios.

## 2. Test Execution & Reporting
### 2.1 Detailed Feedback
- **Screenshots on Failure Only:** To optimize storage and focus on troubleshooting, screenshots should only be captured for failed steps.
- **Verbose API Logging:** For API tests, full request and response details (headers, body, status) must be logged in the report for debugging.

### 2.2 Error Handling
- Use clear and descriptive error messages for custom assertions.
- Implement robust waiting strategies (explicit waits) to handle dynamic UI elements and reduce flakiness.

## 3. Test Data Management
### 3.1 Data Strategy: Hybrid Approach
- **In-line Data:** Use for simple, scenario-specific values that are unlikely to change frequently.
- **Externalized Data (JSON/Excel):** Use for large datasets, environment-specific configurations, or data that requires frequent updates without modifying the code.
- Store external data in `src/test/resources/TestData/`.
