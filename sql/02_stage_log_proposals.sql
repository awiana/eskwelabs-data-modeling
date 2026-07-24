-- BigQuery Standard SQL
-- Purpose: type and standardize proposal-log fields without deduplicating them.

CREATE OR REPLACE VIEW
  `your-project-id.eskwelabs_staging.stg_log_proposals` AS
SELECT
  NULLIF(TRIM(dealflow_id), '') AS dealflow_id,
  SAFE_CAST(NULLIF(TRIM(proposal_no), '') AS INT64) AS proposal_no,
  NULLIF(TRIM(proposal_id), '') AS proposal_id,
  SAFE.PARSE_DATE('%d/%m/%Y', NULLIF(TRIM(date), '')) AS proposal_date,
  UPPER(NULLIF(TRIM(country), '')) AS country_code,
  NULLIF(TRIM(name), '') AS source_name_value,
  NULLIF(TRIM(topic), '') AS topic,

  -- These names avoid the duplicate source header. Confirm their business
  -- meanings before renaming them offering_type and client_segment.
  NULLIF(TRIM(type_1), '') AS source_type_1,
  NULLIF(TRIM(type_2), '') AS source_type_2,

  CASE
    WHEN NULLIF(TRIM(impact_discount), '') IS NULL THEN NULL
    WHEN ENDS_WITH(TRIM(impact_discount), '%')
      THEN SAFE_CAST(REPLACE(TRIM(impact_discount), '%', '') AS NUMERIC) / 100
    ELSE SAFE_CAST(TRIM(impact_discount) AS NUMERIC)
  END AS impact_discount_rate,

  SAFE_CAST(NULLIF(TRIM(expected_students), '') AS INT64)
    AS expected_students,
  SAFE_CAST(NULLIF(TRIM(hours), '') AS NUMERIC) AS hours,
  NULLIF(TRIM(level), '') AS source_level,
  NULLIF(TRIM(location), '') AS delivery_location,
  NULLIF(TRIM(service_level), '') AS service_level,
  UPPER(NULLIF(TRIM(currency), '')) AS currency_code,
  SAFE_CAST(NULLIF(TRIM(sessions), '') AS INT64) AS sessions,

  CASE
    WHEN LOWER(TRIM(in_kind)) = 'yes' THEN TRUE
    WHEN LOWER(TRIM(in_kind)) = 'no' THEN FALSE
    ELSE NULL
  END AS is_in_kind,

  SAFE_CAST(REPLACE(NULLIF(TRIM(total_value), ''), ',', '') AS NUMERIC)
    AS total_value,
  SAFE_CAST(REPLACE(NULLIF(TRIM(ppax), ''), ',', '') AS NUMERIC)
    AS price_per_participant,
  NULLIF(TRIM(rate_card), '') AS rate_card_category,
  SAFE_CAST(REPLACE(NULLIF(TRIM(per_hour), ''), ',', '') AS NUMERIC)
    AS value_per_hour,
  SAFE_CAST(
    REPLACE(NULLIF(TRIM(per_learner_hour), ''), ',', '') AS NUMERIC
  ) AS value_per_learner_hour,
  NULLIF(TRIM(clientid), '') AS client_id,
  NULLIF(TRIM(clientname), '') AS client_name,
  source_file,
  SAFE_CAST(source_row_number AS INT64) AS source_row_number,

  -- Quality flags allow errors to be counted without deleting evidence.
  NULLIF(TRIM(date), '') IS NOT NULL
    AND SAFE.PARSE_DATE('%d/%m/%Y', TRIM(date)) IS NULL
    AS has_invalid_proposal_date,
  NULLIF(TRIM(total_value), '') IS NOT NULL
    AND SAFE_CAST(REPLACE(TRIM(total_value), ',', '') AS NUMERIC) IS NULL
    AS has_invalid_total_value
FROM `your-project-id.eskwelabs_raw.log_proposals`;

