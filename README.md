# Eskwelabs CGO Pipeline & Dealflow Dashboard

This repository is the working area for building a reliable sales-pipeline
dashboard for Eskwelabs.

The project is intentionally separated into four kinds of work:

1. **Understand the business** before calculating anything.
2. **Prepare and model the data** before creating charts.
3. **Validate the metrics** before sharing the dashboard.
4. **Explain the results** in language that stakeholders can use.

## Recommended stack

- **VS Code** for project files, SQL, Python, and documentation
- **BigQuery** for SQL transformations and the analytics model
- **Looker Studio** for the final dashboard
- **Python/Pandas** only where file preparation or profiling is easier than SQL
- **Git/GitHub** for version history, if Eskwelabs permits it

## Start here

Read these files in order:

1. [PROJECT_PLAN.md](PROJECT_PLAN.md) — phases, deliverables, and completion gates
2. [LEARNING_GUIDE.md](LEARNING_GUIDE.md) — how to learn instead of copying answers
3. [AI_WORKFLOW.md](AI_WORKFLOW.md) — rules for working with an AI assistant
4. [PROGRESS_TRACKER.md](PROGRESS_TRACKER.md) — the checklist you update
5. [docs/mentor_questions.md](docs/mentor_questions.md) — questions that block safe modeling

## Project structure

```text
dashboard/
├── config/       Example configuration; never store credentials here
├── dashboard/    Looker Studio design and field specifications
├── data/         Notes for raw, interim, and processed data
├── docs/         Business definitions, model, decisions, and QA documentation
├── phases/       Phase-by-phase working instructions
├── reports/      Generated profiling and validation outputs
├── scripts/      Python utilities for preparing and profiling files
├── sql/          BigQuery SQL, ordered by execution sequence
├── PROJECT_PLAN.md
├── PROGRESS_TRACKER.md
├── LEARNING_GUIDE.md
└── AI_WORKFLOW.md
```

## Existing source files

The original files in the repository root are preserved:

- `gro_ilog_proposals_vtm - log_proposals.csv`
- `gro_ilog_proposals_vtm - proposal_lxd_inputs.csv`
- `log_proposals.md`
- `proposal_lxd_inputs.md`
- `eskwelabs-pipeline-blueprint.md`

Do not manually edit the CSV exports. The scripts should read them and create
new outputs so that the original evidence remains available.

## Definition of done

The project is complete only when:

- KPI definitions are approved by the mentor or business owner.
- The final table has an agreed grain and unique key.
- Joins do not unexpectedly multiply rows or revenue.
- Dashboard totals match independently calculated SQL totals.
- Missing and unmatched records are documented.
- The CGO or assigned stakeholder completes user acceptance testing.

