# Python Scripts

## Setup

The starter scripts use only Python's standard library, so they do not require
Pandas or another third-party package. Run them from the project root with an
available Python 3 installation.

Later, if the project genuinely needs Pandas or a BigQuery client library, add
it to `requirements.txt` and use a virtual environment. Dependencies should be
added for a reason, not merely because they are popular.

## `prepare_sources.py`

Purpose:

- Reads the original CSV files
- Converts headers to snake_case
- Resolves duplicate headers as `type_1` and `type_2`
- Adds source filename and row number
- Writes new upload-ready CSVs

It deliberately does not clean values, remove duplicates, or infer business
meaning.

Run:

```powershell
python scripts/prepare_sources.py
```

## `profile_sources.py`

Purpose:

- Counts rows, blanks, and distinct values
- Tests candidate-key uniqueness
- Tests whether `Total Value` can be parsed
- Writes structural reports without exposing complete records

Run:

```powershell
python scripts/profile_sources.py
```

The outputs are evidence for Phase 2. They are not final KPI results.
