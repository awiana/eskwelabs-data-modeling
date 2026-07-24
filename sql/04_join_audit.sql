-- BigQuery Standard SQL
-- Purpose: inspect relationship cardinality before performing a financial join.

WITH
log_counts AS (
  SELECT
    proposal_id,
    dealflow_id,
    COUNT(*) AS log_rows
  FROM `your-project-id.eskwelabs_staging.stg_log_proposals`
  GROUP BY proposal_id, dealflow_id
),
lxd_counts AS (
  SELECT
    proposal_id,
    dealflow_id,
    COUNT(*) AS lxd_rows
  FROM `your-project-id.eskwelabs_staging.stg_proposal_lxd_inputs`
  GROUP BY proposal_id, dealflow_id
)
SELECT
  COALESCE(l.proposal_id, x.proposal_id) AS proposal_id,
  COALESCE(l.dealflow_id, x.dealflow_id) AS dealflow_id,
  COALESCE(l.log_rows, 0) AS log_rows,
  COALESCE(x.lxd_rows, 0) AS lxd_rows,
  CASE
    WHEN l.proposal_id IS NULL THEN 'LXD_ONLY'
    WHEN x.proposal_id IS NULL THEN 'LOG_ONLY'
    WHEN l.log_rows = 1 AND x.lxd_rows = 1 THEN 'ONE_TO_ONE'
    WHEN l.log_rows > 1 AND x.lxd_rows = 1 THEN 'MANY_LOG_TO_ONE_LXD'
    WHEN l.log_rows = 1 AND x.lxd_rows > 1 THEN 'ONE_LOG_TO_MANY_LXD'
    ELSE 'MANY_TO_MANY_RISK'
  END AS relationship_type
FROM log_counts AS l
FULL OUTER JOIN lxd_counts AS x
  ON l.proposal_id = x.proposal_id
 AND l.dealflow_id = x.dealflow_id
ORDER BY relationship_type, proposal_id, dealflow_id;

-- Simulate a proposed join and compare financial totals. Do not approve the
-- join simply because this query runs.
WITH
before_join AS (
  SELECT
    COUNT(*) AS rows_before,
    SUM(total_value) AS value_before
  FROM `your-project-id.eskwelabs_staging.stg_log_proposals`
),
after_join AS (
  SELECT
    COUNT(*) AS rows_after,
    SUM(l.total_value) AS value_after
  FROM `your-project-id.eskwelabs_staging.stg_log_proposals` AS l
  LEFT JOIN `your-project-id.eskwelabs_staging.stg_proposal_lxd_inputs` AS x
    ON l.proposal_id = x.proposal_id
   AND l.dealflow_id = x.dealflow_id
)
SELECT
  rows_before,
  rows_after,
  rows_after - rows_before AS unexpected_extra_rows,
  value_before,
  value_after,
  value_after - value_before AS potential_value_overstatement
FROM before_join
CROSS JOIN after_join;

