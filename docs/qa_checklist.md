# QA Checklist

## Source checks

- [ ] File names and extraction dates recorded
- [ ] Raw row counts recorded
- [ ] Raw files remain unchanged
- [ ] Required columns are present
- [ ] Duplicate headers are resolved deterministically

## Staging checks

- [ ] Dates parse successfully or invalid dates are flagged
- [ ] Monetary values parse successfully or invalid values are flagged
- [ ] Percentages use one scale
- [ ] Yes/no/unknown values are standardized
- [ ] Category whitespace and case are standardized
- [ ] Candidate-key duplicates are reported

## Join checks

- [ ] Join relationship is documented
- [ ] Right-side join table is unique at the join key
- [ ] Pre-join and post-join row counts are compared
- [ ] Pre-join and post-join financial totals are compared
- [ ] Unmatched left records are counted
- [ ] Unmatched right records are counted
- [ ] Many-to-many matches are zero or explicitly accepted

## Dashboard checks

- [ ] Each KPI has an approved definition
- [ ] `COUNT_DISTINCT` uses the approved key
- [ ] Currency and number formats are correct
- [ ] Date filters use the approved date
- [ ] Filter interactions are tested
- [ ] Blank and unknown categories are visible or intentionally handled
- [ ] Financial fields are protected appropriately
- [ ] Dashboard values match independent SQL results

## UAT record

| Test | Expected | Actual | Result | Evidence / notes |
|---|---:|---:|---|---|
| Total active pipeline | TBD | TBD | Not run | |
| Active proposal count | TBD | TBD | Not run | |
| Average deal size | TBD | TBD | Not run | |
| Readiness rate | TBD | TBD | Not run | |

