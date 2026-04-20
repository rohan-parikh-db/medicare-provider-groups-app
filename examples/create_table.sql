-- Creates the backing Delta table for the app. Run once per deployment in
-- the SQL editor. Substitute your <your_catalog> and <your_schema>.
--
-- The column list here MUST match the `COLUMNS` array in shared/columns.ts.
-- When you add / remove / rename a column in shared/columns.ts, run the
-- corresponding ALTER TABLE statement against this table.

CREATE TABLE IF NOT EXISTS <your_catalog>.<your_schema>.provider_groups (
  id STRING NOT NULL,

  -- Identity / locked-after-creation
  territory STRING    COMMENT 'Territory grouping',
  market_head STRING  COMMENT 'Matches to market head categories in current RAD (e.g. Keystone, Great Lakes)',
  state STRING        COMMENT 'US state the provider operates in',
  pbg_number STRING   COMMENT 'Provider account # — often assigned to VBCs; for non-VBCs this is the Tax ID #',
  pbg_name STRING     COMMENT 'Provider name — assigned at VBC level; for non-VBCs this is Tax ID Name',

  -- Identity-adjacent metadata (editable)
  num_tins STRING     COMMENT '# of TINs rolling up to a PBG',
  top_25 STRING       COMMENT 'Flagged for current-year priority focus',

  -- RIPPO Assignments
  previously_managed_by STRING COMMENT 'Colleague in charge of PBG relationship at beginning of year',
  currently_managed_by STRING  COMMENT 'Colleague in charge of PBG relationship now',

  -- Engagement Status
  historically_engaged STRING   COMMENT 'Was this group engaged by RI team/markets previously?',
  unengaged_reason STRING       COMMENT 'Primary reason the group was previously unengaged',
  unengaged_next_steps STRING   COMMENT 'Steps being taken to start engagement (JSON array of multi-select values)',
  unengaged_escalation STRING   COMMENT 'Does RIPPO team need leadership escalation to proceed?',
  current_engaged STRING        COMMENT 'Identifies their current engagement with RI team',

  -- Meeting Cadence
  first_meeting STRING          COMMENT 'First meeting in current calendar year (YYYY-MM-DD)',
  latest_meeting STRING         COMMENT 'Latest meeting in current calendar year (YYYY-MM-DD)',
  meeting_type STRING           COMMENT 'Meeting agenda type (Risk only, Risk + Quality)',
  meeting_mode STRING           COMMENT 'Where the meeting is held (Virtual / Onsite / Both)',
  meeting_frequency STRING      COMMENT 'How frequently meetings are scheduled',

  -- RI Program Participation
  asm STRING                    COMMENT 'Provider setup for sending ASM files (or current status)',
  retro_participation STRING    COMMENT 'Retro chases partnership status and fee structure',
  ioa_participation STRING      COMMENT 'Participation in Optum IOA program (or current status)',

  -- Data & Reporting
  additional_reporting_requested STRING COMMENT 'Is the provider actively asking for additional reporting outside our standard reports?',
  member_level_reporting STRING         COMMENT 'Are we sharing member level reporting?',
  gap_level_reporting STRING            COMMENT 'Are we sharing gap level reporting?',

  -- Meeting Engagement
  engagement_level STRING               COMMENT 'How engaged was the provider team on the meeting? (High/Medium/Low)',
  data_presented_by_aetna STRING        COMMENT 'Did payer team present data on RI performance to the provider?',
  data_presented_by_provider STRING     COMMENT 'Did provider present any RI data back?',
  obstacles_identified STRING           COMMENT 'Were key obstacles identified during the discussion?',
  obstacles_rectified STRING            COMMENT 'Were any identified obstacles rectified?',

  -- EMR
  emr STRING                            COMMENT 'What EMR does the majority of membership use at this provider?',
  epic_epp STRING                       COMMENT 'For providers on EPIC, do they have an EPP connection setup?',
  epp_transition_status STRING          COMMENT 'If not on EPP today, what is the latest status in getting them there?',

  -- Provider Tools
  poc_solution STRING                   COMMENT 'Does the provider use another solution preferred to Optum IOA?',
  coding_team STRING                    COMMENT 'Does the provider have an in-house coding team performing prospective/concurrent coding?',
  cdi_team STRING                       COMMENT 'Does the provider have an in-house CDI / coding-education team?',

  -- Contracts & Rating
  renewal_date STRING                   COMMENT 'Next contract renewal date (YYYY-MM-DD)',
  provider_contract_status STRING       COMMENT 'Risk-bearing contract status (VBC variants / Non-VBC / Other)',
  significant_restructuring STRING      COMMENT 'Major turnover at the provider in the last 3 months?',
  ma_risk_proficiency STRING            COMMENT 'Overall rating of provider''s risk adjustment proficiency (High/Medium/Low)',
  comments STRING                       COMMENT 'Free text comments',

  -- System-managed
  created_by STRING,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
)
USING DELTA
COMMENT 'Backing table for the Medicare Provider Groups app (see github.com/rohan-parikh-db/medicare-provider-groups-app)';
