"""Generate a structural profile using only Python's standard library.

The report contains counts and field names, not complete row values. Profiling
helps us discover problems; it does not decide how the business wants them
fixed.
"""

from __future__ import annotations

import csv
import json
from collections import Counter, defaultdict
from decimal import Decimal, InvalidOperation
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[1]
REPORT_DIR = PROJECT_ROOT / "reports" / "generated"

SOURCES = {
    "log_proposals": PROJECT_ROOT / "gro_ilog_proposals_vtm - log_proposals.csv",
    "proposal_lxd_inputs": (
        PROJECT_ROOT / "gro_ilog_proposals_vtm - proposal_lxd_inputs.csv"
    ),
}

CANDIDATE_KEYS = [
    ["proposal_id"],
    ["dealflow_id"],
    ["proposal_id", "dealflow_id"],
    ["proposal_id", "proposal_no"],
    ["dealflow_id", "proposal_no"],
    ["proposal_id", "dealflow_id", "proposal_no"],
]


def make_unique(headers: list[str]) -> list[str]:
    """Preserve source labels while distinguishing duplicate headers."""
    totals = Counter(headers)
    seen: dict[str, int] = defaultdict(int)
    output: list[str] = []

    for header in headers:
        seen[header] += 1
        output.append(
            header if totals[header] == 1 else f"{header}.{seen[header]}"
        )
    return output


def read_csv(source_path: Path) -> tuple[list[str], list[list[str]]]:
    """Read a CSV and verify that every row has the expected width."""
    with source_path.open("r", encoding="utf-8-sig", newline="") as source_file:
        reader = csv.reader(source_file)
        headers = make_unique(next(reader))
        rows = []
        for source_row_number, row in enumerate(reader, start=2):
            if len(row) != len(headers):
                raise ValueError(
                    f"{source_path.name} row {source_row_number} has "
                    f"{len(row)} values; expected {len(headers)}"
                )
            rows.append(row)
    return headers, rows


def is_blank(value: str) -> bool:
    return value.strip() == ""


def profile_columns(
    source_name: str, headers: list[str], rows: list[list[str]]
) -> list[dict]:
    """Return one structural profile record per column."""
    output: list[dict] = []
    for index, column in enumerate(headers):
        values = [row[index] for row in rows]
        nonblank = [value for value in values if not is_blank(value)]
        output.append(
            {
                "source": source_name,
                "column": column,
                "row_count": len(rows),
                "blank_count": len(values) - len(nonblank),
                "nonblank_count": len(nonblank),
                "distinct_nonblank_count": len(set(nonblank)),
            }
        )
    return output


def profile_keys(
    source_name: str, headers: list[str], rows: list[list[str]]
) -> list[dict]:
    """Test candidate keys without assuming any candidate is correct."""
    positions = {header.lower(): index for index, header in enumerate(headers)}
    output: list[dict] = []

    for columns in CANDIDATE_KEYS:
        if not set(columns).issubset(positions):
            continue

        indexes = [positions[column] for column in columns]
        complete_keys = [
            tuple(row[index].strip() for index in indexes)
            for row in rows
            if all(not is_blank(row[index]) for index in indexes)
        ]
        counts = Counter(complete_keys)
        output.append(
            {
                "source": source_name,
                "candidate_key": " + ".join(columns),
                "complete_rows": len(complete_keys),
                "distinct_complete_keys": len(counts),
                "duplicate_rows_beyond_first": sum(
                    count - 1 for count in counts.values() if count > 1
                ),
            }
        )
    return output


def preliminary_total_value(
    headers: list[str], rows: list[list[str]]
) -> dict | None:
    """Parse Total Value for profiling; this is not an approved KPI."""
    if "Total Value" not in headers:
        return None

    index = headers.index("Total Value")
    nonblank_values = 0
    parseable_values = 0
    raw_sum = Decimal("0")

    for row in rows:
        value = row[index].strip()
        if not value:
            continue
        nonblank_values += 1
        try:
            raw_sum += Decimal(value.replace(",", ""))
            parseable_values += 1
        except InvalidOperation:
            pass

    return {
        "nonblank_values": nonblank_values,
        "parseable_values": parseable_values,
        "unparseable_nonblank_values": nonblank_values - parseable_values,
        "raw_row_sum_not_a_kpi": str(raw_sum),
    }


def write_records(path: Path, records: list[dict]) -> None:
    """Write a list of consistently shaped dictionaries as CSV."""
    if not records:
        return
    with path.open("w", encoding="utf-8", newline="") as output_file:
        writer = csv.DictWriter(output_file, fieldnames=list(records[0]))
        writer.writeheader()
        writer.writerows(records)


def main() -> None:
    REPORT_DIR.mkdir(parents=True, exist_ok=True)

    column_records: list[dict] = []
    key_records: list[dict] = []
    summary: dict[str, dict] = {}

    for source_name, source_path in SOURCES.items():
        if not source_path.exists():
            raise FileNotFoundError(f"Missing source file: {source_path}")

        headers, rows = read_csv(source_path)
        column_records.extend(profile_columns(source_name, headers, rows))
        key_records.extend(profile_keys(source_name, headers, rows))
        summary[source_name] = {
            "source_file": source_path.name,
            "row_count": len(rows),
            "column_count": len(headers),
            "columns_with_unique_labels": headers,
            "preliminary_total_value": preliminary_total_value(headers, rows),
        }

    write_records(REPORT_DIR / "column_profile.csv", column_records)
    write_records(REPORT_DIR / "candidate_key_profile.csv", key_records)
    (REPORT_DIR / "source_summary.json").write_text(
        json.dumps(summary, indent=2), encoding="utf-8"
    )

    print(f"Reports written to: {REPORT_DIR.relative_to(PROJECT_ROOT)}")
    print("These reports describe the sources; they do not approve cleaning rules.")


if __name__ == "__main__":
    main()

