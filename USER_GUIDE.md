# User Guide — Redshift to Databricks Migration Simulator

## Table of Contents

1. [Prerequisites](#1-prerequisites)
2. [Installation](#2-installation)
3. [Quick Start](#3-quick-start)
4. [Running the Full Pipeline](#4-running-the-full-pipeline)
5. [Running Individual Steps](#5-running-individual-steps)
6. [Launching the Dashboard](#6-launching-the-dashboard)
7. [Dashboard Tabs Reference](#7-dashboard-tabs-reference)
8. [Standalone Tools](#8-standalone-tools)
9. [Configuration](#9-configuration)
10. [Output Artifacts](#10-output-artifacts)
11. [Switching from Mock to Real Systems](#11-switching-from-mock-to-real-systems)
12. [Troubleshooting](#12-troubleshooting)

---

## 1. Prerequisites

- **Python 3.10+** (required for type hint syntax used in the codebase)
- **pip** (Python package manager)
- **Git** (optional, for version control)

Verify your Python version:

```bash
python --version
```

---

## 2. Installation

### Step 1: Navigate to the project directory

```bash
cd C:\dev\data-migration
```

### Step 2: (Recommended) Create a virtual environment

```bash
python -m venv .venv
.venv\Scripts\activate
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

If `requirements.txt` is missing packages, install the full set manually:

```bash
pip install faker pyarrow pandas streamlit plotly pyyaml networkx psycopg2-binary tqdm
```

### Step 4: Verify installation

```bash
python -c "import streamlit, plotly, pandas, faker, pyarrow, networkx; print('All dependencies OK')"
```

---

## 3. Quick Start

Run the entire pipeline and launch the dashboard with a single command:

```bash
python -m src.run_demo
```

This will:
1. Generate a synthetic Redshift catalog (5 schemas, 25 tables, 213 columns)
2. Transpile all SQL from Redshift to Spark SQL (33 objects)
3. Generate Parquet files with realistic synthetic data (~47K rows)
4. Run 100 validation checks across 25 tables
5. Execute 252 automated tests
6. Launch the Streamlit dashboard at **http://localhost:8501**

To run without launching the UI:

```bash
python -m src.run_demo --no-ui
```

---

## 4. Running the Full Pipeline

### From the command line

```bash
cd C:\dev\data-migration
python -m src.run_demo
```

Expected output:

```
============================================================
  Redshift -> Databricks Migration Simulator
============================================================
  Config   : config.yaml
  Seed     : 42
  Adapters : source=mock, conversion=mock, loader=mock, validation=mock
============================================================

STEP 1 -- Generate Source Metadata
  Tables: 25, Columns: 213, Queries: 682

STEP 2 -- Convert SQL (Redshift -> Spark)
  AUTO: 30, WARNINGS: 0, MANUAL: 3

STEP 3 -- Load Data (Parquet)
  Tables: 25, Rows: 46,833, Mismatches: 3

STEP 4 -- Run Validation Checks
  Checks: 100, Passed: 93, Failed: 7, Rate: 93.0%

STEP 5 -- Execute Test Suite
  Total: 252, Passed: 252, Failed: 0, Pass Rate: 100.0%

============================================================
  Pipeline complete in 23.07s
============================================================
```

### From the dashboard

Click the **Run Full Demo Pipeline** button in the sidebar. The dashboard runs all 5 steps inline and reloads automatically.

---

## 5. Running Individual Steps

Each pipeline step can run independently. Run them in order if starting from scratch.

| Step | Command | What It Does |
|------|---------|-------------|
| 1 | `python -m src.mock_redshift` | Generate synthetic source catalog and query logs |
| 2 | `python -m src.mock_converter` | Transpile Redshift SQL to Spark SQL |
| 3 | `python -m src.mock_loader` | Generate Parquet files with synthetic data |
| 4 | `python -m src.mock_validator` | Run validation checks (row count, checksum, etc.) |
| 5 | `python -m src.test_runner` | Execute the full test suite |

**Step 1** must run first. Steps 2-5 depend on the artifacts from Step 1. Steps 3-5 depend on Step 2's output.

### Optional: Run with a custom seed

```bash
python -m src.mock_redshift --seed 123
```

---

## 6. Launching the Dashboard

After running the pipeline (or at least Step 1), launch the Streamlit dashboard:

```bash
streamlit run app.py
```

The dashboard opens at **http://localhost:8501** in your default browser.

### Sidebar Controls

- **Schema filter** — Filter all tabs by one or more source schemas (public, analytics, staging, finance, marketing)
- **Confidence threshold** — Adjust the threshold slider (default 0.6) to flag objects for manual review
- **Run Full Demo Pipeline** — One-click button to regenerate all data
- **Pipeline Status** — Checklist showing which artifacts have been generated

---

## 7. Dashboard Tabs Reference

The dashboard has **9 tabs** organized by workflow:

### Tab 1: Overview

Top-level migration summary with:
- KPI cards: total tables, auto-converted %, manual rewrite count, avg confidence, validation pass rate
- Query volume timeline (90-day bar chart with 7-day rolling average)
- Object classification pie chart (AUTO / WARNINGS / MANUAL)
- Confidence score distribution histogram
- Table size distribution (top 15 by MB)

### Tab 2: Objects

Searchable, filterable table of all migration objects:
- Filter by name, classification, or object type
- Columns: object name, schema, type, classification, difficulty score, rules applied, warnings, manual flags
- CSV export button

### Tab 3: Schema Explorer

Detailed schema and column browser:
- **Schema summary** — Table count, total rows, total size per schema
- **Table selector** — Pick any table to inspect
- **Table properties** — Row count, size, dist style, encoding, % used
- **Column details** — Every column with its Redshift type and auto-mapped Databricks equivalent
- **Constraints** — Primary keys, foreign keys, unique constraints per table
- **Databricks DDL preview** — Auto-generated `CREATE TABLE ... USING DELTA` statement
- CSV export for column mappings

### Tab 4: Relationships

Declared and inferred foreign key relationships:
- **Summary metrics** — Declared FKs, inferred candidates, highly likely, likely counts
- **Three views** (toggle with radio buttons):
  - **Graph** — Interactive network graph. Solid lines = declared FKs, dashed orange = inferred FKs. Node color = schema, node size = connection count
  - **Declared FKs** — Table of all FK constraints from the catalog
  - **Inferred Candidates** — Table of FK candidates from the relationship profiler, filterable by classification (highly_likely, likely, possible, unlikely). Shows overlap ratio and parent uniqueness

> To populate inferred candidates, run `relationship_profiler.py` (requires Redshift connection) or provide an `artifacts/fk_candidates.json` file.

### Tab 5: Metadata

Browse stored procedures, UDFs, views, and materialized views:
- **Summary metrics** — Counts per object type
- **Four sub-views** (toggle with radio buttons):
  - **Stored Procedures** — Expandable cards showing source code, language, args, return type, and referenced tables. Flagged as requiring manual rewrite
  - **UDFs** — Source code with automation assessment (SQL UDFs = auto-convertible, Python UDFs = manual)
  - **Views** — View definitions with dependency analysis (which tables each view reads from) and conversion status
  - **Materialized Views** — Definitions if available
- **Automation Assessment** — Summary table showing which metadata objects can be auto-migrated vs. need manual work, with a progress bar

### Tab 6: Lineage

End-to-end data lineage built from FK relationships, view definitions, proc source code, and query logs:
- **Three views** (toggle with radio buttons):
  - **Full Lineage Graph** — Network graph with different node shapes (circle=table, diamond=view, square=proc) and edge styles (solid=FK, dashed=view dependency, dotted=proc dependency)
  - **Query Access Heatmap** — Bar chart of most-accessed tables from query logs, plus a co-occurrence matrix showing which tables are frequently queried together
  - **Table Dependencies** — Searchable dependency matrix listing every object and what it depends on (views read from tables, procs read/write tables, FKs reference tables). CSV export

### Tab 7: SQL Comparison

Side-by-side source (Redshift) vs. target (Databricks) SQL:
- Object selector dropdown
- Info bar: classification, difficulty, rules applied, warnings
- Source and target SQL panels with syntax highlighting
- Unified diff viewer
- Applied rules list, warnings, and manual rewrite flags

### Tab 8: Validation

Per-table validation scorecards:
- Summary: tables validated, total checks, passed, failed, pass rate
- Table selector with per-table drill-down:
  - Confidence score, checks passed count, difficulty
  - Expandable check details (row_count_match, checksum, null_variance, schema_drift)
- Confidence heatmap — Horizontal bar chart of all tables colored by confidence score
- JSON export

### Tab 9: Manual Work

Categorized list of items requiring human attention:
- Stored procedures (need rewrite as Databricks notebooks)
- Manual rewrite objects (flagged by transpiler)
- Flagged items from conversion
- Low-confidence tables (below threshold)
- **Export Review Pack (ZIP)** — Bundles all artifacts for offline review
- Test report (embedded HTML)

---

## 8. Standalone Tools

These scripts complement the pipeline and can be run independently:

| Script | Purpose | Command |
|--------|---------|---------|
| `metadata_extractor.py` | Extract metadata from a real Redshift cluster | `python metadata_extractor.py` |
| `relationship_profiler.py` | Profile columns to infer FK relationships | `python relationship_profiler.py` |
| `workload_analyzer.py` | Analyze query workload patterns | `python workload_analyzer.py` |
| `sql_transpiler_service.py` | Advanced SQL transpilation service | `python sql_transpiler_service.py` |
| `transpile.py` | CLI wrapper for SQL transpilation | `python transpile.py` |
| `validation_generator.py` | Generate validation rules (Great Expectations, PyDeequ) | `python validation_generator.py` |
| `confidence_calculator.py` | Compute per-object confidence scores | `python confidence_calculator.py` |
| `export_to_s3.py` | Export Parquet to S3 (UNLOAD simulation) | `python export_to_s3.py` |
| `databricks_ingest.py` | Ingest data into Databricks Delta tables | `python databricks_ingest.py` |
| `ddl_deployer.py` | Generate deployment-ready DDL for Databricks | `python ddl_deployer.py` |
| `deploy.sh` | Execute DDL against a Databricks SQL warehouse | `bash deploy.sh --dry-run` |
| `capture_demo.py` | Capture dashboard screenshots (requires Playwright) | `python capture_demo.py` |

### Relationship Profiler

Generates `artifacts/fk_candidates.json` which the dashboard Relationships tab reads:

```bash
# Requires Redshift connection (env vars: REDSHIFT_HOST, REDSHIFT_PORT, REDSHIFT_DB, REDSHIFT_USER, REDSHIFT_PASSWORD)
python relationship_profiler.py

# Or use --live to fetch metadata directly instead of reading source_catalog.json
python relationship_profiler.py --live
```

### Workload Analyzer

Generates `artifacts/workload_summary.json`:

```bash
python workload_analyzer.py --lookback-days 90 --top-n 50
```

### Confidence Calculator

Generates `artifacts/confidence_summary.csv` and `artifacts/confidence_report.json`:

```bash
python confidence_calculator.py --threshold 0.6
```

---

## 9. Configuration

All settings live in `config.yaml` at the project root.

### Key sections

```yaml
project:
  name: "Redshift to Databricks Migration"
  seed: 42                          # Random seed for reproducible mock data

paths:
  mock_data: "mock_data"            # Source metadata output
  artifacts: "artifacts"            # Migration artifacts
  test_results: "test_results"      # Validation & test outputs
  transpiled: "artifacts/transpiled_sql"
  target_tables: "artifacts/target_tables"
  logs: "artifacts/logs"

source:
  adapter: "mock"                   # "mock" or "redshift"

conversion:
  engine: "mock"                    # "mock" or "llm"

loader:
  engine: "mock"                    # "mock" or "databricks"
  max_rows: 2000

validation:
  engine: "mock"                    # "mock" or "live"
  weights:                          # Confidence score weights
    row_count: 0.30
    checksum: 0.25
    null_variance: 0.20
    schema_drift: 0.25
  confidence_threshold: 0.6

logging:
  level: "INFO"
  json_logs: true
```

### Environment variable interpolation

Use `${VAR}` syntax for secrets:

```yaml
source:
  adapter: "redshift"
  redshift:
    host: "${REDSHIFT_HOST}"
    password: "${REDSHIFT_PASSWORD}"
```

---

## 10. Output Artifacts

After a full pipeline run, the following directories and files are produced:

```
C:\dev\data-migration\
|
+-- mock_data\
|   +-- source_catalog.json        # Full catalog: tables, columns, constraints, procs, UDFs, views
|   +-- query_logs.json            # 682 synthetic query log entries (90 days)
|
+-- artifacts\
|   +-- transpiled_sql\            # 28 SQL files (25 tables + 3 views)
|   |   +-- public_customers.sql
|   |   +-- public_orders.sql
|   |   +-- ...
|   +-- target_tables\             # 25 Parquet files with synthetic data
|   |   +-- public_customers.parquet
|   |   +-- ...
|   +-- conversion_report.json     # Per-object classification, difficulty, diffs, rules
|   +-- load_summary.json          # Per-table load metrics (rows, mismatches, runtime)
|   +-- pipeline_summary.json      # Full pipeline run summary
|   +-- fk_candidates.json         # Inferred FK relationships (from relationship_profiler)
|   +-- fk_candidates.csv          # Same in CSV format
|   +-- workload_summary.json      # Query workload analysis (from workload_analyzer)
|   +-- confidence_summary.csv     # Per-object confidence scores (from confidence_calculator)
|   +-- confidence_report.json     # Detailed confidence breakdown
|   +-- logs\                      # Structured JSON logs
|       +-- run_demo.log
|       +-- mock_redshift.log
|       +-- mock_converter.log
|       +-- mock_loader.log
|       +-- mock_validator.log
|
+-- test_results\
    +-- validation_results.json    # Per-table validation checks with pass/fail
    +-- confidence_scores.csv      # Confidence score per table
    +-- test_report.xml            # JUnit XML format (252 tests)
    +-- test_summary.html          # Styled HTML test report
```

---

## 11. Switching from Mock to Real Systems

The toolkit uses a pluggable adapter pattern. To connect real systems:

### Connect to Redshift

1. Set environment variables:

```bash
set REDSHIFT_HOST=your-cluster.region.redshift.amazonaws.com
set REDSHIFT_PORT=5439
set REDSHIFT_DB=your_database
set REDSHIFT_USER=your_user
set REDSHIFT_PASSWORD=your_password
```

2. Update `config.yaml`:

```yaml
source:
  adapter: "redshift"
  redshift:
    host: "${REDSHIFT_HOST}"
    port: 5439
    database: "${REDSHIFT_DB}"
    user: "${REDSHIFT_USER}"
    password: "${REDSHIFT_PASSWORD}"
```

3. Run the extraction tools:

```bash
python metadata_extractor.py        # Extract full catalog
python relationship_profiler.py     # Profile FK relationships
python workload_analyzer.py         # Analyze query patterns
```

### Connect to Databricks

1. Set environment variables:

```bash
set DATABRICKS_HOST=your-workspace.cloud.databricks.com
set DATABRICKS_TOKEN=your_token
set DATABRICKS_HTTP_PATH=/sql/1.0/warehouses/your_warehouse_id
```

2. Update `config.yaml`:

```yaml
loader:
  engine: "databricks"
  databricks:
    host: "${DATABRICKS_HOST}"
    token: "${DATABRICKS_TOKEN}"
    http_path: "${DATABRICKS_HTTP_PATH}"
    s3_bucket: "your-migration-bucket"
    iam_role: "arn:aws:iam::123456789012:role/DatabricksS3Access"
```

---

## 12. Troubleshooting

### "No data yet" on the dashboard

Run the pipeline first:

```bash
python -m src.run_demo
```

Or click **Run Full Demo Pipeline** in the sidebar.

### ModuleNotFoundError

Install missing dependencies:

```bash
pip install faker pyarrow pandas streamlit plotly pyyaml networkx
```

### "Install networkx for the lineage graph"

```bash
pip install networkx
```

### Streamlit won't start

Check if port 8501 is already in use:

```bash
streamlit run app.py --server.port 8502
```

### Relationship or Lineage tabs show "No data"

These tabs need the pipeline artifacts to exist. Ensure you have:
- `mock_data/source_catalog.json` (from Step 1)
- `artifacts/conversion_report.json` (from Step 2)
- `mock_data/query_logs.json` (from Step 1, for lineage query heatmap)

For inferred FK candidates, you need either a Redshift connection to run `relationship_profiler.py`, or manually place an `artifacts/fk_candidates.json` file.

### Pipeline step fails with timeout

Increase the timeout in `app.py` if running from the dashboard (default 120s), or run the step from the command line where there is no timeout.

### Confidence scores not appearing

Ensure `test_results/confidence_scores.csv` exists. This is generated by Step 4 (mock_validator). Re-run:

```bash
python -m src.mock_validator
```

### Clearing all generated data

To start fresh, delete the output directories and re-run:

```bash
rmdir /s /q mock_data artifacts test_results
python -m src.run_demo
```
