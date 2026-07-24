-- BigQuery Standard SQL
-- Run after analytics.fct_proposals has been built.

-- Test 1: the approved record key must be complete and unique.
SELECT
  COUNT(*) AS row_count,
  COUNTIF(proposal_record_key IS NULL) AS null_key_count,
  COUNT(DISTINCT proposal_record_key) AS distinct_key_count,
  COUNT(*) - COUNT(DISTINCT proposal_record_key) AS duplicate_rows_beyond_key
FROM `your-project-id.eskwelabs_analytics.fct_proposals`;

-- Test 2: important numeric fields should satisfy approved constraints.
SELECT
  COUNTIF(total_value_php < 0) AS negative_value_count,
  COUNTIF(expected_students < 0) AS negative_student_count
FROM `your-project-id.eskwelabs_analytics.fct_proposals`;

-- Test 3: category values should be controlled and unknowns measurable.
SELECT
  readiness_status,
  COUNT(*) AS row_count
FROM `your-project-id.eskwelabs_analytics.fct_proposals`
GROUP BY readiness_status
ORDER BY row_count DESC;

-- Test 4: save this result and compare it to the same-filter Looker scorecards.
SELECT
  COUNT(DISTINCT proposal_record_key) AS proposal_count,
  SUM(total_value_php) AS pipeline_value_php,
  SUM(expected_students) AS expected_students
FROM `your-project-id.eskwelabs_analytics.fct_proposals`
WHERE is_active = TRUE
  AND is_current_version = TRUE;

