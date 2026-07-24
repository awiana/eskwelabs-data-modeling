# Data Dictionary

Status: **Draft**

Complete the business definition and validation rule with the source owner.
Technical observations are not substitutes for business definitions.

## Source: log proposals

| Source column | Proposed clean name | Proposed type | Preliminary meaning | Known issue / validation |
|---|---|---|---|---|
| `dealflow_id` | `dealflow_id` | STRING | Candidate deal/workflow identifier | Duplicated; meaning unconfirmed |
| `proposal_no` | `proposal_no` | INT64 | Candidate proposal sequence/version | Missing values; meaning unconfirmed |
| `proposal_id` | `proposal_id` | STRING | Candidate proposal identifier | Duplicated and inconsistent pattern |
| `date` | `proposal_date` | DATE | Proposal-related date | Stored as `D/M/YYYY`; exact event unconfirmed |
| `country` | `country_code` | STRING | Country code | Validate allowed ISO codes |
| `Name` | `proposal_name_or_owner` | STRING | Unknown named entity | Must be defined by owner |
| `Topic` | `topic` | STRING | Learning topic/offering | Standardize categories |
| first `Type` | `offering_type` | STRING | Event or Learning Sprint | Duplicate header; confirm meaning |
| second `Type` | `client_segment` | STRING | Corporate, Impact, or B2C | Duplicate header; confirm meaning |
| `Impact Discount` | `impact_discount_rate` | NUMERIC | Proposed discount rate | Mixes percent strings, decimals, negatives, blanks |
| `Expected Students` | `expected_students` | INT64 | Expected learner count | May repeat across versions |
| `Hours` | `hours` | NUMERIC | Program/contact hours | Validate positive values |
| `Level` | `learning_domain_or_level` | STRING | Currently looks like subject domain | Header may not match values |
| `Location` | `delivery_location` | STRING | Online or on-site | Standardize hyphen/case |
| `Service Level` | `service_level` | STRING | Delivery support model | Confirm controlled values |
| `Currency` | `currency_code` | STRING | Currency of financial fields | Validate ISO currency and multi-currency rule |
| `Sessions` | `sessions` | INT64 | Number of sessions | Validate positive values |
| `In-Kind` | `is_in_kind` | BOOL | In-kind arrangement flag | Standardize yes/no/blanks |
| `Total Value` | `total_value` | NUMERIC | Proposal financial value | Text commas; definition before/after discount unknown |
| `PPAX` | `price_per_participant` | NUMERIC | Price per participant | Reconcile with value/students |
| `Rate Card` | `rate_card_category` | STRING | Pricing tier/category | Contains blanks |
| `Per hour` | `value_per_hour` | NUMERIC | Value divided by hours | Text commas and rounding |
| `Per learner-hour` | `value_per_learner_hour` | NUMERIC | Value per student per hour | Text commas and rounding |
| `clientid` | `client_id` | STRING | Client identifier | Requires client master |
| `clientname` | `client_name` | STRING | Client name | Placeholder/anonymized in sample |

## Source: proposal LXD inputs

| Source column | Proposed clean name | Proposed type | Preliminary meaning | Known issue / validation |
|---|---|---|---|---|
| `proposal_scoping` | `proposal_scoping_owner_id` | STRING | Candidate user/system ID | Often same as advisor; lookup required |
| `course_advisor` | `course_advisor_id` | STRING | Course advisor user ID | Requires advisor lookup |
| `is_ready_for_contracting` | `readiness_status` | STRING | Contract-readiness state | `Yes`/`yes` and blanks; no explicit No observed |
| `contract_request_date` | `contract_request_date` | DATE | Date contracting was requested | Blank for many rows |
| `dealflow_id` | `dealflow_id` | STRING | Candidate deal/workflow identifier | Duplicated |
| `proposal_no` | `proposal_no` | INT64 | Candidate proposal sequence/version | Empty in sample |
| `proposal_id` | `proposal_id` | STRING | Candidate proposal identifier | Duplicated |
| `date` | `proposal_date` | DATE | Candidate proposal date | Empty in sample |
| `country` | `country_code` | STRING | Country code | Validate allowed codes |
| `Name` | `proposal_name_or_owner` | STRING | Unknown named entity | Must be defined |
| `Topic` | `topic` | STRING | Learning topic | Empty in sample |
| first `Type` | `offering_type` | STRING | Candidate offering type | Empty; duplicate header |
| second `Type` | `client_segment` | STRING | Candidate segment | Empty; duplicate header |

## Dictionary completion rule

A field is considered documented only when it has:

- Business definition
- Data owner
- Valid data type
- Allowed values or validation rule
- Null interpretation
- Aggregation rule, if numeric
- Sensitivity classification

