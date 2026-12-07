# AI Usage Log — Blinkit Delivery SLA Diagnostic

## 1. AI Assistance

AI assistance was used during project planning, SQL development, spreadsheet formula preparation, interpretation of results and documentation.

### Task 1 — Requirements Analysis

**Context:** Define stakeholder needs, operational questions and the 10-minute delivery SLA KPI.

**Prompt:** Help organise the project requirements into stakeholder analysis, measurable KPI definitions, decision questions and scope boundaries.

**Constraints:** Follow the assignment requirements and use the delivered-order denominator. Do not treat cancelled orders as delivered orders.

**Format:** Structured Markdown sections and tables.

### Task 2 — Python and SQL Analysis

**Context:** Generate deterministic simulated delivery data and analyse SLA compliance using SQLite.

**Prompt:** Help develop and validate SQL queries for overall, city, cluster, hour-band, category, cell-level and daily compliance.

**Constraints:** Preserve the supplied data-generation seed, dataset structure, SLA definition and required query outputs.

**Format:** Separate executable SQL files with clear comments.

### Task 3 — Spreadsheet Analysis

**Context:** Analyse three selected cluster-hour cells using Google Sheets.

**Prompt:** Provide spreadsheet formulas for descriptive statistics, confidence intervals, SLA probabilities, boundary gaps and reconciliation with the SQL results.

**Constraints:** Use the supplied CSV exports without manually changing their data. Use XLOOKUP for reconciliation.

**Format:** Formula-by-formula instructions for Google Sheets.

### Task 4 — Reporting and Dashboard Planning

**Context:** Prepare the dashboard specification and one-page operational report.

**Prompt:** Organise the findings into five dashboard views and practical weekly operational recommendations.

**Constraints:** Use only the simulated project results and clearly state analytical limitations.

**Format:** Markdown documents.

## 2. Problems Identified in Initial AI Assistance

1. Some initial spreadsheet instructions assumed that pasted headings would automatically distribute across columns. This caused incorrect sheet layout. The instructions were changed to enter headings and values into individual cells.
2. An initial SQL export query produced a syntax error near RANK. The query was corrected and the export script was run again successfully. All five CSV files were exported with the expected row counts.

## 3. Validation and Human Review

The generated outputs were checked against the project requirements and expected checkpoints.

- Verified the database table counts and order statuses.
- Executed the four SQL analysis files and checked their outputs.
- Verified the five CSV export row counts: 24, 28, 5, 1 and 780.
- Checked the three focus-cell statistical results.
- Confirmed that all three spreadsheet reconciliation results matched Part B.
- Checked the pivot heatmap counts: 3 cells below 60% and 8 cells below 80%.

## 4. Changes and Limitations

SQL queries, formulas and documentation were reviewed and adjusted during implementation. Final numerical results were checked against the generated dataset and exported analysis files.

AI assistance supported development and documentation, but the project outputs were executed and checked manually. The dataset is simulated; therefore, the findings do not establish the actual causes of delivery delays in Blinkit operations.