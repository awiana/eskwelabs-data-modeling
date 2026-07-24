# Looker Studio Dashboard Specification

Status: **Draft**

Connect Looker Studio only to the validated analytics table. Do not blend the
two raw sources inside the dashboard.

## Page 1 — Executive pipeline

Business purpose: give the CGO a concise view of pipeline size and composition.

Proposed components:

- Active Pipeline Value
- Active Deal or Proposal Count
- Average Deal Size
- Proposal Readiness Rate
- Pipeline Value by Topic
- Proposal Volume or Value over Time
- Filters: date, topic, client segment, proposal status

## Page 2 — Operations and readiness

Business purpose: help operations identify proposals requiring action.

Proposed components:

- Readiness by Course Advisor
- Proposal-level detail table
- Days to Contract Request, if dates support it
- Unassessed readiness count
- Filters: advisor, readiness, topic, service level

## Visual design rules

- Limit each page to a small number of decision-relevant visuals.
- Put definitions or tooltips beside ambiguous KPIs.
- Use PHP formatting only after the currency rule is confirmed.
- Display unknown values rather than silently removing them.
- Avoid dashboard calculated fields when SQL can produce an audited field.
- Test every filter against a known SQL result.

## Field mapping

| Dashboard label | Analytics field | Aggregation | Status |
|---|---|---|---|
| Active Pipeline Value | TBD | SUM | Definition pending |
| Active Proposals | TBD | COUNT_DISTINCT | Key pending |
| Average Deal Size | TBD | Ratio | Denominator pending |
| Readiness Rate | TBD | Ratio | Blank handling pending |

