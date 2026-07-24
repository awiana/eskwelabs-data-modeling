# Data Model

Status: **Conceptual draft**

## Grain statement

Complete this sentence after mentor confirmation:

> One row in `analytics.fct_proposals` represents __________.

Possible answers include one deal, one proposal, one proposal version, or one
proposal package. These are not interchangeable.

## Proposed model

```mermaid
erDiagram
    DIM_DATE ||--o{ FCT_PROPOSALS : "proposal date"
    DIM_CLIENT ||--o{ FCT_PROPOSALS : "client"
    DIM_TOPIC ||--o{ FCT_PROPOSALS : "topic"
    DIM_ADVISOR ||--o{ FCT_PROPOSALS : "course advisor"
    DIM_STATUS ||--o{ FCT_PROPOSALS : "proposal status"

    FCT_PROPOSALS {
        string proposal_record_key PK
        string dealflow_id
        string proposal_id
        integer proposal_no
        date proposal_date
        string client_key FK
        string topic_key FK
        string advisor_key FK
        string status_key FK
        numeric total_value_php
        integer expected_students
        string readiness_status
        date contract_request_date
        boolean is_current_version
    }
```

## Practical Looker Studio model

Although the conceptual model is a star schema, the first Looker Studio data
source should normally be one validated, wide `fct_proposals` table containing
the descriptive fields needed by the dashboard.

This reduces:

- Looker Studio data blending
- Many-to-many relationship risk
- Repeated calculations
- Hard-to-audit dashboard logic

## Model decisions still required

- Final grain
- Primary key
- Join key between proposal log and LXD
- Proposal version rule
- Deal/proposal relationship
- Status source
- Advisor lookup source
- Client lookup source
- Currency conversion rule

