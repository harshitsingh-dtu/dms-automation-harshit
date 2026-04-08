# Technology Stack: Ostra_DMS

## 1. Core Frameworks & Languages
- **Programming Language:** Java 8 (1.8)
- **Build System:** Maven (using `pom.xml`)
- **BDD Framework:** Serenity BDD with Cucumber (Gherkin scenarios)

## 2. Test Execution & Automation
- **Architectural Pattern:** Hybrid approach utilizing both **Page Object Model (POM)** and **Serenity Screenplay Pattern**.
- **Web Automation:** Selenium WebDriver (integrated through Serenity WebDriver).
- **API Testing:** Serenity Screenplay REST and OkHttp for direct backend verification.
- **Reporting:** Serenity Aggregate Reports (HTML-based).

## 3. Data & Persistence
- **Database:** PostgreSQL (using `postgresql` driver).
- **Data Handling:**
    - **JSON:** Jackson, Gson, and `org.json` for API payload and configuration handling.
    - **Excel:** Apache POI (`poi`, `poi-ooxml`) for externalized test data.
- **2FA/TOTP:** `de.taimos:totp` for automated 2FA handling.

## 4. Testing Tools & Utilities
- **Assertion Libraries:** AssertJ and JUnit (4 & 5 support).
- **Utility Libraries:**
    - **Lombok:** To reduce boilerplate code in DTOs and POJOs.
    - **Email Testing:** `javax.mail` for verifying email notifications.
    - **WebDriver Management:** `webdrivermanager` for browser binary management.
- **Logging:** Logback for custom execution logs.
