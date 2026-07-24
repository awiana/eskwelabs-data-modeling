# Progress Tracker

Update this file at the end of every work session. Add evidence links or file
names beside completed items.

## Current position

- **Current phase:** Phase 0 — Project setup
- **Overall status:** In progress
- **Current blocker:** Business definitions and join-key meaning are not yet confirmed
- **Next action:** Review the generated profiling reports and prepare mentor questions

## Phase checklist

### Phase 0 — Setup

- [x] Create project folder structure
- [x] Preserve existing source files
- [x] Create starter documentation and code
- [ ] Confirm BigQuery access
- [ ] Confirm Looker Studio access
- [x] Run `scripts/profile_sources.py`
- [ ] Explain the data flow in your own words

### Phase 1 — Business discovery

- [ ] Complete mentor interview
- [ ] Define active, won, lost, and cancelled proposals
- [ ] Define readiness status and blank handling
- [ ] Define proposal/deal/version
- [ ] Get KPI definitions reviewed

### Phase 2 — Data profiling

- [ ] Complete data dictionary
- [ ] Produce null and distinct-value profiles
- [ ] Assess candidate keys
- [ ] Assess source match rates
- [ ] Identify missing lookup and status sources

### Phase 3 — Modeling

- [ ] Approve fact-table grain
- [ ] Approve proposal record key
- [ ] Approve versioning rule
- [ ] Approve table relationships

### Phase 4 — Transformation

- [ ] Create upload-ready CSVs
- [ ] Load BigQuery raw tables
- [ ] Build staging log table
- [ ] Build staging LXD table
- [ ] Validate types and invalid-value flags

### Phase 5 — Integration

- [ ] Build curated proposal fact
- [ ] Validate join cardinality
- [ ] Reconcile row counts
- [ ] Reconcile pipeline totals
- [ ] Document unmatched records

### Phase 6 — Dashboard

- [ ] Build executive page
- [ ] Build operations page
- [ ] Configure filters
- [ ] Configure access
- [ ] Review visual design

### Phase 7 — QA and UAT

- [ ] Run SQL quality tests
- [ ] Complete manual reconciliations
- [ ] Test filter combinations
- [ ] Record UAT feedback
- [ ] Obtain sign-off

### Phase 8 — Handover

- [ ] Document refresh process
- [ ] Assign owners
- [ ] Document limitations
- [ ] Create version 2 backlog
- [ ] Conduct handover demonstration

## Weekly reflection

At the end of each week, answer:

1. What did I learn?
2. What can I now explain without AI?
3. What evidence proves the data is correct?
4. What assumption remains unconfirmed?
5. What is the smallest next task?
