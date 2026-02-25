# Redshift to Databricks — Migration Simulator

Mock migration simulator that demonstrates the full Redshift-to-Databricks lifecycle
without requiring real cloud connections. Every adapter is pluggable — swap `mock` for
`redshift`/`databricks` in `config.yaml` when ready to connect real systems.

## Architecture

```
                        config.yaml
                            |
                    +-------+-------+
                    |  run_demo.py  |   <-- python -m src.run_demo
                    +---+---+---+---+
                        |   |   |   |
           +------------+   |   |   +-------------+
           |                |   |                  |
    SourceAdapter   ConversionEngine  DataLoader  ValidationEngine
    (interface)      (interface)     (interface)   (interface)
           |                |            |              |
  MockSourceAdapter  MockConversion  MockDataLoader  MockValidation
  (mock_redshift.py) (mock_converter) (mock_loader)  (mock_validator)
           |                |            |              |
           v                v            v              v
    mock_data/       artifacts/     artifacts/     test_results/
    source_catalog   transpiled_sql target_tables  validation_results
    query_logs       conversion_rpt load_summary   confidence_scores
                                                        |
                                                   test_runner.py
                                                        |
                                                   test_results/
                                                   test_report.xml
                                                   test_summary.html
                                                        |
                                                     app.py
                                                   (Streamlit UI)
```

## Quick Start

```bash
# Install dependencies
pip install faker pyarrow pandas streamlit plotly pyyaml networkx

# Run everything with one command (generates data + launches dashboard)
python -m src.run_demo

# Or run without launching the UI
python -m src.run_demo --no-ui
```

The pipeline will:
1. Generate a synthetic Redshift catalog (5 schemas, 25 tables, 213 columns, 682 queries)
2. Transpile all SQL from Redshift dialect to Spark SQL (33 objects)
3. Generate Parquet files with realistic Faker data (~47K rows)
4. Run 100 validation checks across 25 tables (row counts, checksums, null variance, schema drift)
5. Execute 252 automated tests (schema, SQL translation, data parity, edge cases, manual flags)
6. Launch the Streamlit dashboard at http://localhost:8501

## Project Structure

```
data-migration/
+-- config.yaml                    # All paths, adapters, weights — single source of truth
+-- app.py                         # Streamlit dashboard (6 tabs)
+-- capture_demo.py                # Playwright screenshot automation (optional)
+-- src/
|   +-- __init__.py
|   +-- __main__.py                # Entry: python -m src
|   +-- interfaces.py              # ABCs: SourceAdapter, ConversionEngine, DataLoader, ValidationEngine
|   +-- config.py                  # YAML config loader with env var interpolation
|   +-- logger.py                  # Structured JSON logging
|   +-- run_demo.py                # Pipeline orchestrator (factory + 5 steps + UI launch)
|   +-- mock_redshift.py           # MockSourceAdapter — Faker-based catalog + query logs
|   +-- mock_converter.py          # MockConversionEngine — 30 regex rewrite rules
|   +-- mock_loader.py             # MockDataLoader — local Parquet via pandas/pyarrow
|   +-- mock_validator.py          # MockValidationEngine — 4 checks per table + confidence
|   +-- test_runner.py             # 5 test suites, JUnit XML + HTML output
+-- mock_data/                     # Generated source metadata
|   +-- source_catalog.json        # 25 tables, 213 columns, 32 constraints, 3 procs, 2 UDFs
|   +-- query_logs.json            # 682 query log entries spanning 90 days
+-- artifacts/                     # Generated migration artifacts
|   +-- transpiled_sql/            # 28 .sql files (25 tables + 3 views)
|   +-- conversion_report.json     # Per-object classification, difficulty, diffs
|   +-- target_tables/             # 25 Parquet files with synthetic data
|   +-- load_summary.json          # Per-table load metrics
|   +-- pipeline_summary.json      # Full pipeline run summary
|   +-- logs/                      # Structured JSON logs per module
|       +-- run_demo.log
|       +-- mock_redshift.log
|       +-- mock_converter.log
|       +-- mock_loader.log
|       +-- mock_validator.log
+-- test_results/                  # Test + validation outputs
|   +-- validation_results.json    # Per-table per-check pass/fail + confidence
|   +-- confidence_scores.csv      # One row per table
|   +-- test_report.xml            # JUnit XML (252 tests)
|   +-- test_summary.html          # Styled HTML report
+-- screenshots/                   # Demo screenshots (from capture_demo.py)
```

## How Mock Replaces Real Systems

| Real System | Mock Replacement | Interface |
|---|---|---|
| Redshift cluster (psycopg2) | `MockSourceAdapter` — Faker generates 5 schemas, 25 tables, FK relationships, stored procs, UDFs, views, and 90 days of query logs | `SourceAdapter` |
| SQL transpiler + LLM | `MockConversionEngine` — 30 deterministic regex rules covering DISTKEY/SORTKEY removal, type mapping, function translation, USING DELTA append | `ConversionEngine` |
| S3 UNLOAD + Databricks COPY INTO | `MockDataLoader` — generates typed DataFrames with Faker, writes local Parquet, simulates load latency and schema mismatches | `DataLoader` |
| Redshift + Databricks dual queries | `MockValidationEngine` — compares catalog metadata against Parquet files with 4 checks per table (row count, checksum, null variance, schema drift) | `ValidationEngine` |

## Where to Plug Real Connectors

Each adapter is resolved by a factory function in `run_demo.py`. To swap in real systems:

### 1. Source: Real Redshift

```python
# src/redshift_adapter.py
from src.interfaces import SourceAdapter

class RedshiftSourceAdapter(SourceAdapter):
    def __init__(self, config):
        self.conn = psycopg2.connect(
            host=config["source"]["redshift"]["host"],
            port=config["source"]["redshift"]["port"],
            ...
        )

    def extract_catalog(self) -> dict:
        # Query svv_table_info, information_schema, pg_proc_info, etc.
        ...

    def extract_query_logs(self, catalog) -> list:
        # Query stl_query + stl_querytext
        ...
```

Then in `config.yaml`:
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

And register in `run_demo.py`:
```python
def _resolve_source_adapter():
    if adapter_type == "redshift":
        from src.redshift_adapter import RedshiftSourceAdapter
        return RedshiftSourceAdapter(config)
```

### 2. Loader: Real Databricks

```python
# src/databricks_loader.py
from src.interfaces import DataLoader

class DatabricksLoader(DataLoader):
    def load_table(self, schema, table, columns, rows_estimate):
        # UNLOAD from Redshift to S3, then COPY INTO Delta
        ...
```

### 3. Validation: Live Dual-Query

```python
# src/live_validator.py
from src.interfaces import ValidationEngine

class LiveValidationEngine(ValidationEngine):
    def validate_table(self, table_fqn, source_meta, target_path):
        # Execute paired SQL against Redshift + Databricks
        ...
```

## Configuration (config.yaml)

All runtime settings in one file — no hardcoded paths:

```yaml
project:
  name: "Redshift to Databricks Migration"
  seed: 42                          # Reproducible random data

paths:
  mock_data: "mock_data"            # Source metadata
  artifacts: "artifacts"            # Migration artifacts
  test_results: "test_results"      # Validation + test outputs
  transpiled: "artifacts/transpiled_sql"
  target_tables: "artifacts/target_tables"
  logs: "artifacts/logs"            # Structured JSON logs

source:
  adapter: "mock"                   # "mock" | "redshift"

conversion:
  engine: "mock"                    # "mock" | "llm"

loader:
  engine: "mock"                    # "mock" | "databricks"
  max_rows: 2000

validation:
  engine: "mock"                    # "mock" | "live"
  weights:
    row_count: 0.30
    checksum: 0.25
    null_variance: 0.20
    schema_drift: 0.25
  confidence_threshold: 0.6

logging:
  level: "INFO"
  json_logs: true
```

Environment variables are interpolated via `${VAR}` syntax.

## Structured JSON Logs

Every step writes structured JSON to `artifacts/logs/`:

```json
{"timestamp":"2026-02-25T08:35:30Z","level":"INFO","logger":"run_demo","message":"[pipeline] started","data":{"seed":42,"source":"mock"}}
{"timestamp":"2026-02-25T08:35:31Z","level":"INFO","logger":"mock_redshift","message":"[extract_catalog] completed","data":{"tables":25,"columns":213}}
{"timestamp":"2026-02-25T08:35:51Z","level":"INFO","logger":"mock_loader","message":"[load] completed","data":{"tables_loaded":25,"total_rows":46833}}
{"timestamp":"2026-02-25T08:35:52Z","level":"INFO","logger":"mock_validator","message":"[validation] completed","data":{"tables":25,"pass_rate":93.0}}
{"timestamp":"2026-02-25T08:35:53Z","level":"INFO","logger":"run_demo","message":"[pipeline] completed","data":{"elapsed_seconds":23.07}}
```

## Sample Demo Output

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

## Streamlit Dashboard

```bash
streamlit run app.py
```

Six tabs:

| Tab | Contents |
|---|---|
| Overview | KPI cards, query volume timeline, classification pie chart, confidence histogram, table sizes |
| Objects | Searchable/filterable table of all 33 objects with classification, difficulty, rules |
| Lineage Graph | Interactive networkx + Plotly graph of FK relationships across schemas |
| SQL Comparison | Side-by-side source vs transpiled SQL with unified diff and applied rules |
| Validation | Per-table scorecard with 4 checks, confidence heatmap, detailed drill-down |
| Manual Work | Categorized manual items (procs, manual rewrites, low-confidence), ZIP export |

The dashboard includes a **Run Full Demo Pipeline** button that executes all 5 steps inline.

## Screenshots (Optional)

```bash
pip install playwright
playwright install chromium
python capture_demo.py
```

Captures 6 PNG screenshots (one per tab) into `screenshots/demo_*.png`.

## Running Individual Steps

Each module works standalone:

```bash
python -m src.mock_redshift          # Step 1: generate catalog + query logs
python -m src.mock_converter         # Step 2: transpile SQL
python -m src.mock_loader            # Step 3: generate Parquet files
python -m src.mock_validator         # Step 4: run validation checks
python -m src.test_runner            # Step 5: execute test suite
streamlit run app.py                 # Step 6: launch dashboard
```

## Dependencies

```
faker>=40.0
pyarrow>=15.0
pandas>=2.0
streamlit>=1.30
plotly>=5.18
pyyaml>=6.0
networkx>=3.0
```

Optional for screenshots:
```
playwright>=1.40
```
