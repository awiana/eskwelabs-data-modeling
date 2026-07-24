# BigQuery SQL

Run SQL in numeric order. Replace:

- `your-project-id`
- dataset names if the approved configuration differs

## Layers

| Dataset | Purpose |
|---|---|
| `eskwelabs_raw` | Values loaded from upload-ready CSV files |
| `eskwelabs_staging` | Typed and standardized source-specific views |
| `eskwelabs_analytics` | Business-grain tables used by Looker Studio |

## Execution order

1. `00_setup.sql`
2. Upload the prepared CSVs into the raw tables
3. `01_profile_sources.sql`
4. `02_stage_log_proposals.sql`
5. `03_stage_lxd_inputs.sql`
6. `04_join_audit.sql`
7. Complete the unresolved model decisions
8. `05_build_fact_proposals.sql`
9. `06_quality_checks.sql`

Never use `SELECT DISTINCT` simply to hide unexplained duplicates.

