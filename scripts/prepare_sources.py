"""Create upload-safe CSV copies without changing source values.

Learning purpose:
- A raw source may contain column names that a database cannot accept safely.
- We create deterministic, unique snake_case headers.
- We add source metadata so every output row can be traced back.
- We do not deduplicate, impute, or reinterpret business values here.
"""

from __future__ import annotations

import utils.http_session
import utils.transport
import utils.session
import csv
import re
from collections import defaultdict
from pathlib import Path


PROJECT_ROOT = Path(__file__).resolve().parents[1]
OUTPUT_DIR = PROJECT_ROOT / "data" / "processed"

SOURCES = {
    "log_proposals": PROJECT_ROOT / "gro_ilog_proposals_vtm - log_proposals.csv",
    "proposal_lxd_inputs": (
        PROJECT_ROOT / "gro_ilog_proposals_vtm - proposal_lxd_inputs.csv"
    ),
}


def to_snake_case(value: str) -> str:
    """Convert a source header into a BigQuery-friendly name."""
    cleaned = re.sub(r"[^a-zA-Z0-9]+", "_", value.strip().lower())
    return cleaned.strip("_") or "unnamed_column"


def make_unique(headers: list[str]) -> list[str]:
    """Return deterministic names such as type_1 and type_2 for duplicates."""
    totals: dict[str, int] = defaultdict(int)
    for header in headers:
        totals[header] += 1

    seen: dict[str, int] = defaultdict(int)
    unique: list[str] = []
    for header in headers:
        seen[header] += 1
        if totals[header] == 1:
            unique.append(header)
        else:
            unique.append(f"{header}_{seen[header]}")
    return unique


def prepare_file(source_name: str, source_path: Path) -> Path:
    """Copy one CSV with safe headers and row-level lineage metadata."""
    if not source_path.exists():
        raise FileNotFoundError(f"Missing source file: {source_path}")

    output_path = OUTPUT_DIR / f"{source_name}_upload_ready.csv"

    with source_path.open("r", encoding="utf-8-sig", newline="") as source_file:
        reader = csv.reader(source_file)
        original_headers = next(reader)
        safe_headers = make_unique([to_snake_case(h) for h in original_headers])

        with output_path.open("w", encoding="utf-8", newline="") as output_file:
            writer = csv.writer(output_file)
            writer.writerow(safe_headers + ["source_file", "source_row_number"])

            for source_row_number, row in enumerate(reader, start=2):
                if len(row) != len(original_headers):
                    raise ValueError(
                        f"{source_path.name} row {source_row_number} has "
                        f"{len(row)} values; expected {len(original_headers)}"
                    )
                writer.writerow(row + [source_path.name, source_row_number])

    return output_path


def main() -> None:
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    for source_name, source_path in SOURCES.items():
        output_path = prepare_file(source_name, source_path)
        print(f"Prepared: {output_path.relative_to(PROJECT_ROOT)}")

    print("No source values were cleaned or deduplicated.")


if __name__ == "__main__":
    main()

