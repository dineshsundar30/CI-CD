# Selenium Robot Framework Project - Case Study

## 🚀 Quick Start for New Joiners
If you just joined the team, follow these steps to run the tests locally:
1. **Install Docker** on your machine.
2. **Clone** this repository.
3. Run: `docker compose up --build -d`
4. Run tests: `docker compose exec test-runner pabot --outputdir results tests/`
5. View the results in the `results/log.html` file.

---

This repository demonstrates an industry-standard Selenium test automation project using Robot Framework, Python, and Docker.

## Project Architecture
- **Framework**: Robot Framework with SeleniumLibrary.
- **Design Pattern**: Page Object Model (POM).
- **Execution**: Parallel execution via `pabot`.
- **Infrastructure**: Containerized using Docker (Slim Python + Chromium).
- **CI/CD**: GitHub Actions pipeline for automated builds and testing.

## Directory Structure
- `config/`: Global configuration (URL, Browser, Timeouts).
- `resources/common/`: Shared setup, teardown, and low-level keywords.
- `resources/page_objects/`: Domain-specific keywords and locators for each page.
- `tests/`: High-level test suites (Happy Path, Data-Driven, Negative, Edge Case).

## Architecture Decisions
1.  **POM Implementation**: Locators are strictly separated from test logic to ensure maintainability. If a UI element changes, only the resource file needs an update.
2.  **Containerization**: Using a Dockerfile with Chromium-driver ensures "it works on my machine" consistency across local and CI environments.
3.  **Parallelism**: `pabot` is used to reduce execution time, especially critical as the test suite grows.
4.  **GitHub Actions**: Integrated reporting by uploading `log.html` and `report.html` as artifacts, providing visibility into test failures.

## Major "Bugs" & Edge Cases Found
- **Broken Link**: The "Top Deals" link and some blinking headers lead to external sites or new tabs, requiring specific window handling or deliberate verification of their existence.
- **Async Loading**: The site uses some async filtering for products; used `Sleep` or explicit waits in `LandingPage.robot` to handle search result rendering.

## Local Execution (Docker Only)
The project is designed to be run without installing Python or Robot Framework on your host.

### Option A: Using Docker Compose (Manual Control)
1. **Start the container** in the background:
   ```bash
   docker compose up -d
   ```
2. **Run all tests**:
   ```bash
   docker compose exec test-runner pabot --outputdir results tests/
   ```
3. **Pass variables at runtime (Robot Framework Flag)**:
   ```bash
   docker compose exec test-runner robot --variable BASE_URL:https://qa.app.com --outputdir results tests/
   ```
4. **Pass variables at runtime (Environment Variable)**:
   ```bash
   docker compose exec -e BASE_URL=https://qa.app.com test-runner robot --outputdir results tests/
   ```
5. **Example: Run specific file with different URL**:
   ```bash
   docker compose exec test-runner robot --outputdir results --variable BASE_URL:https://staging.app.com tests/negative_tests.robot
   ```
6. **Run a single test file**:
   ```bash
   docker compose exec test-runner robot --outputdir results tests/happy_path.robot
   ```
7. **Inside an Interactive Shell** (if you used `bash` to enter):
   ```bash
   # Once inside the container (root@...:/app#):  like   -- > docker exec -it selenium_rf_cicd-test-runner-1 bash

   pabot --outputdir results tests/
   ```

> [!TIP]
> This mode allows you to keep the container running and trigger tests only when you are ready.

### Option B: Using Docker CLI
```bash
# Default run
docker build -t greenkart-tests .
docker run --rm -v $(pwd)/results:/app/results greenkart-tests

# Runtime overrides
docker run --rm -e BASE_URL=https://staging.app.com -v $(pwd)/results:/app/results greenkart-tests
```

Extracted reports will be available in the `results/` folder on your machine.

## CI/CD Workflow
1.  **Push**: Every push triggers the workflow.
2.  **Build**: Creates a Docker image with all dependencies.
3.  **Run**: Executes the suite inside the container.
4.  **Artifacts**: Always uploads `output.xml`, `log.html`, and `report.html`.

---
*Developed by Senior SDET AI Assistant.*
