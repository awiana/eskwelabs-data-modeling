-- BigQuery Standard SQL
-- Purpose: understand the source before changing it.

-- Basic row and identifier counts.
SELECT
  'log_proposals' AS source_name,
  COUNT(*) AS row_count,
  COUNT(DISTINCT NULLIF(TRIM(proposal_id), '')) AS distinct_proposal_ids,
  COUNT(DISTINCT NULLIF(TRIM(dealflow_id), '')) AS distinct_dealflow_ids
FROM `your-project-id.eskwelabs_raw.log_proposals`

UNION ALL

SELECT
  'proposal_lxd_inputs' AS source_name,
  COUNT(*) AS row_count,
  COUNT(DISTINCT NULLIF(TRIM(proposal_id), '')) AS distinct_proposal_ids,
  COUNT(DISTINCT NULLIF(TRIM(dealflow_id), '')) AS distinct_dealflow_ids
FROM `your-project-id.eskwelabs_raw.proposal_lxd_inputs`;

-- Candidate proposal ID duplicates.
SELECT
  proposal_id,
  COUNT(*) AS row_count
FROM `your-project-id.eskwelabs_raw.log_proposals`
WHERE NULLIF(TRIM(proposal_id), '') IS NOT NULL
GROUP BY proposal_id
HAVING COUNT(*) > 1
ORDER BY row_count DESC, proposal_id;

-- Candidate composite-key assessment.
SELECT
  proposal_id,
  dealflow_id,
  COUNT(*) AS row_count
FROM `your-project-id.eskwelabs_raw.log_proposals`
WHERE NULLIF(TRIM(proposal_id), '') IS NOT NULL
  AND NULLIF(TRIM(dealflow_id), '') IS NOT NULL
GROUP BY proposal_id, dealflow_id
HAVING COUNT(*) > 1
ORDER BY row_count DESC;

-- Raw financial parsing check. This sum is not an approved pipeline KPI.
SELECT
  COUNT(*) AS row_count,
  COUNTIF(NULLIF(TRIM(total_value), '') IS NOT NULL) AS nonblank_values,
  COUNTIF(
    NULLIF(TRIM(total_value), '') IS NOT NULL
    AND SAFE_CAST(REPLACE(total_value, ',', '') AS NUMERIC) IS NULL
  ) AS invalid_numeric_values,
  SUM(SAFE_CAST(REPLACE(total_value, ',', '') AS NUMERIC))
    AS raw_row_sum_not_a_kpi
FROM `your-project-id.eskwelabs_raw.log_proposals`;

