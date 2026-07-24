# Project Plan

This plan breaks the project into small phases. Complete one phase at a time.
Do not skip a phase because later work depends on decisions made earlier.

## Status meanings

- `Not started` — no work has been accepted yet
- `In progress` — evidence is being collected or reviewed
- `Blocked` — a specific person or missing source is required
- `Ready for review` — deliverable exists but needs checking
- `Complete` — completion gate has been satisfied

## Phase 0 — Project setup

**Goal:** Understand the repository, tools, and source files.

**Learn:**

- Difference between raw data, transformed data, and dashboard output
- Why source files must remain unchanged
- Roles of VS Code, BigQuery, Python, and Looker Studio

**Tasks:**

- Read the project README and blueprint.
- Confirm access to the company Google account and Looker Studio.
- Ask whether BigQuery is approved for this project.
- Run the local source-profile script.

**Deliverables:**

- Working local environment
- Initial profiling report
- Tool-access checklist

**Completion gate:** You can explain the complete data flow without reading it.

## Phase 1 — Business discovery

**Goal:** Define what the dashboard must measure.

**Learn:**

- Business question versus chart request
- KPI, metric, dimension, and filter
- Why metric definitions need owners and approval

**Tasks:**

- Interview the mentor or stakeholder.
- Complete `docs/mentor_questions.md`.
- Draft `docs/kpi_definitions.md`.
- Record unresolved items in `docs/decision_log.md`.

**Deliverables:**

- Approved business requirements
- Approved KPI definitions
- List of required users and access restrictions

**Completion gate:** “Pipeline,” “active proposal,” “deal,” “ready,” and
“proposal version” have written definitions.

## Phase 2 — Data understanding and profiling

**Goal:** Learn what is actually present in each source.

**Learn:**

- Table grain
- Candidate keys
- Nulls, duplicates, distributions, and outliers
- Why a duplicate identifier is not automatically a duplicate row

**Tasks:**

- Complete `docs/data_dictionary.md`.
- Profile every source column.
- Test uniqueness of candidate keys.
- Measure match rates between sources.
- Identify missing status, timestamp, user, or client lookup sources.

**Deliverables:**

- Data dictionary
- Data-quality report
- Candidate-key assessment
- Source-to-target mapping

**Completion gate:** You can state what one row means in both source tables and
show evidence for the proposed join key.

## Phase 3 — Data model design

**Goal:** Design the analytics table before transforming data.

**Learn:**

- Fact and dimension tables
- Primary and foreign keys
- One-to-many and many-to-many relationships
- Current-state versus historical snapshot models

**Tasks:**

- Complete `docs/data_model.md`.
- Decide the final fact-table grain.
- Define the proposal record key.
- Decide how proposal versions and legitimate line items are handled.
- Review the model with the mentor.

**Deliverables:**

- Approved model
- Grain statement
- Relationship diagram
- Deduplication/versioning rule

**Completion gate:** Each final-table row has one unambiguous business meaning.

## Phase 4 — Data preparation and transformation

**Goal:** Convert raw exports into typed, standardized staging tables.

**Learn:**

- Data types
- Reproducible transformations
- `TRIM`, `UPPER`, `REPLACE`, `CAST`, `CASE`, and date parsing
- Why invalid values should be flagged rather than hidden

**Tasks:**

- Prepare upload-safe CSV headers.
- Load raw tables into BigQuery.
- Run the staging SQL files in sequence.
- Normalize dates, money, percentages, booleans, and categories.
- Preserve source fields alongside cleaned fields where useful.

**Deliverables:**

- `staging.stg_log_proposals`
- `staging.stg_proposal_lxd_inputs`
- Transformation notes

**Completion gate:** Core fields have correct BigQuery types and invalid values
are measurable.

## Phase 5 — Integration and analytics model

**Goal:** Join sources without multiplying proposals or financial values.

**Learn:**

- Join cardinality
- Orphan records
- Cartesian multiplication
- Window functions and controlled deduplication

**Tasks:**

- Make each join input unique at the agreed key.
- Build the proposal fact table.
- Compare counts and totals before and after joining.
- Document unmatched and excluded records.

**Deliverables:**

- `analytics.fct_proposals`
- Join audit
- Exception report

**Completion gate:** Every change in row count and pipeline value has a written,
business-approved explanation.

## Phase 6 — Dashboard development

**Goal:** Turn the validated model into a useful Looker Studio dashboard.

**Learn:**

- Choosing visuals based on business questions
- Semantic types and aggregations
- Filter scope
- Executive summary versus operational detail

**Tasks:**

- Follow `dashboard/dashboard_spec.md`.
- Connect Looker Studio to the curated table only.
- Build the executive and operations pages.
- Apply consistent formats and filter behavior.

**Deliverables:**

- Beta dashboard
- Dashboard field map
- Access configuration

**Completion gate:** All visuals use approved fields and definitions.

## Phase 7 — QA and user acceptance testing

**Goal:** Prove that the dashboard is correct and usable.

**Learn:**

- Reconciliation
- Test cases
- Edge cases
- UAT versus developer testing

**Tasks:**

- Run `sql/06_quality_checks.sql`.
- Complete `docs/qa_checklist.md`.
- Manually reconcile selected dashboard values.
- Run UAT with the assigned stakeholder.

**Deliverables:**

- QA evidence
- UAT feedback log
- Fixed and accepted dashboard

**Completion gate:** The stakeholder signs off and there are no unexplained
metric differences.

## Phase 8 — Deployment and handover

**Goal:** Make the dashboard maintainable after the internship.

**Learn:**

- Ownership and refresh procedures
- Monitoring
- Documentation and knowledge transfer

**Tasks:**

- Document the refresh process.
- Assign source, model, and dashboard owners.
- Confirm role-based sharing.
- Record known limitations and future improvements.
- Demonstrate the system to the mentor.

**Deliverables:**

- Production dashboard link
- Handover guide
- Refresh and troubleshooting instructions
- Version 2 backlog

**Completion gate:** Another analyst can refresh and validate the dashboard
using the documentation without relying on the original developer.

