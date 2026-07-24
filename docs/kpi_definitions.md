# KPI Definitions

Status: **Draft — do not implement as final metrics until approved**

## KPI template

For every KPI, document:

| Item | Definition |
|---|---|
| KPI name | |
| Business question | |
| Formula | |
| Numerator | |
| Denominator | |
| Included statuses | |
| Excluded statuses | |
| Date field used | |
| Grain | |
| Currency rule | |
| Null handling | |
| Owner | |
| Approval date | |

## Proposed KPIs

### Active Pipeline Value

**Proposed formula:**

```text
SUM(current proposal total value)
for proposals whose approved status definition is active
```

Open issues:

- No source status field has been identified.
- Current proposal version cannot be selected safely without a version rule.
- Multi-currency behavior must be confirmed.

### Active Proposal Count

**Proposed formula:**

```text
COUNT(DISTINCT approved proposal record key)
for active, current proposals
```

Open issue: approved proposal record key is not yet defined.

### Average Deal Size

**Proposed formula:**

```text
Active Pipeline Value / Active Deal Count
```

Open issue: determine whether the denominator is deals or proposals.

### Proposal Readiness Rate

**Proposed formula:**

```text
Distinct eligible proposals marked ready
/
Distinct eligible proposals assessed for readiness
```

Open issue: determine whether blank means not ready, unknown, or not assessed.

### Expected Students

**Proposed formula:**

```text
SUM(expected students) at the approved proposal grain
```

Open issue: students may repeat across versions or packages.

## KPI approval checklist

- [ ] Business owner named
- [ ] Formula approved
- [ ] Inclusion/exclusion rules approved
- [ ] Date behavior approved
- [ ] Null behavior approved
- [ ] Version behavior approved
- [ ] SQL reconciliation query saved
- [ ] Looker Studio field matches SQL

