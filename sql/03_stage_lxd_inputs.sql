-- BigQuery Standard SQL
-- Purpose: type and standardize LXD fields without selecting one record per key.

CREATE OR REPLACE VIEW
  `your-project-id.eskwelabs_staging.stg_proposal_lxd_inputs` AS
SELECT
  NULLIF(TRIM(proposal_scoping), '') AS proposal_scoping_owner_id,
  NULLIF(TRIM(course_advisor), '') AS course_advisor_id,

  CASE
    WHEN NULLIF(TRIM(is_ready_for_contracting), '') IS NULL THEN 'UNKNOWN'
    WHEN LOWER(TRIM(is_ready_for_contracting)) = 'yes' THEN 'READY'
    WHEN LOWER(TRIM(is_ready_for_contracting)) = 'no' THEN 'NOT_READY'
    ELSE 'INVALID'
  END AS readiness_status,

  SAFE.PARSE_DATE(
    '%d/%m/%Y',
    NULLIF(TRIM(contract_request_date), '')
  ) AS contract_request_date,
  NULLIF(TRIM(dealflow_id), '') AS dealflow_id,
  SAFE_CAST(NULLIF(TRIM(proposal_no), '') AS INT64) AS proposal_no,
  NULLIF(TRIM(proposal_id), '') AS proposal_id,
  SAFE.PARSE_DATE('%d/%m/%Y', NULLIF(TRIM(date), '')) AS proposal_date,
  UPPER(NULLIF(TRIM(country), '')) AS country_code,
  NULLIF(TRIM(name), '') AS source_name_value,
  NULLIF(TRIM(topic), '') AS topic,
  NULLIF(TRIM(type_1), '') AS source_type_1,
  NULLIF(TRIM(type_2), '') AS source_type_2,
  source_file,
  SAFE_CAST(source_row_number AS INT64) AS source_row_number,

  NULLIF(TRIM(contract_request_date), '') IS NOT NULL
    AND SAFE.PARSE_DATE('%d/%m/%Y', TRIM(contract_request_date)) IS NULL
    AS has_invalid_contract_request_date
FROM `your-project-id.eskwelabs_raw.proposal_lxd_inputs`;

