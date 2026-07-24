-- BigQuery Standard SQL
-- Replace `your-project-id` after company approval.

CREATE SCHEMA IF NOT EXISTS `your-project-id.eskwelabs_raw`
OPTIONS (location = 'asia-southeast1');

CREATE SCHEMA IF NOT EXISTS `your-project-id.eskwelabs_staging`
OPTIONS (location = 'asia-southeast1');

CREATE SCHEMA IF NOT EXISTS `your-project-id.eskwelabs_analytics`
OPTIONS (location = 'asia-southeast1');

-- Load data/processed/log_proposals_upload_ready.csv as:
--   eskwelabs_raw.log_proposals
--
-- Load data/processed/proposal_lxd_inputs_upload_ready.csv as:
--   eskwelabs_raw.proposal_lxd_inputs
--
-- For the raw layer, load source values as STRING where practical. Data typing
-- belongs in staging so failed conversions can be measured rather than hidden.

