# Data Directory

This directory separates data by processing stage.

```text
raw/        Immutable source extracts
interim/    Temporary outputs used during development
processed/  Clean files ready for warehouse loading or QA
```

The current original CSVs remain in the repository root to avoid silently
moving or changing user-owned files. The preparation script reads those files
and writes new files to `data/processed`.

Do not store passwords, service-account keys, or confidential exports in Git.

