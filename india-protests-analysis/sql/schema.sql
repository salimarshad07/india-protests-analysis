-- India Protests Analysis — Database Schema
-- The Data Desk | Salim Arshad
-- Covers 35 historical protest movements (1947-2026) + 1 live-tracked ongoing case

CREATE DATABASE IF NOT EXISTS india_protests;
USE india_protests;

-- Main historical dataset
CREATE TABLE protests (
    protest_id INT PRIMARY KEY,
    protest_name VARCHAR(255),
    start_date DATE,
    end_date DATE NULL,
    duration_days INT NULL,
    era VARCHAR(100),
    region_scope VARCHAR(50),
    primary_states VARCHAR(255),
    protest_type VARCHAR(100),
    trigger_event TEXT,
    core_demand TEXT,
    key_leader_or_org VARCHAR(255),
    tactics_used VARCHAR(255),
    peak_participation_estimate VARCHAR(255),
    participation_source_confidence VARCHAR(20),
    state_response_type VARCHAR(150),
    arrests_reported VARCHAR(255),
    casualties_reported VARCHAR(255),
    outcome_category VARCHAR(150),
    time_to_resolution_days VARCHAR(50),
    govt_at_center VARCHAR(100),
    govt_party VARCHAR(50),
    notes_sources TEXT
);

-- Live tracker for ongoing case (CJP / Sonam Wangchuk protest, 2026)
CREATE TABLE protest_live_tracker (
    entry_id INT AUTO_INCREMENT PRIMARY KEY,
    protest_id INT DEFAULT 36,
    log_date DATE NOT NULL,
    day_number INT,
    event_update TEXT,
    wangchuk_health_status VARCHAR(255),
    government_response VARCHAR(255),
    media_coverage_notes TEXT,
    source_url VARCHAR(500),
    FOREIGN KEY (protest_id) REFERENCES protests(protest_id)
);

-- Load the CSV (adjust path to your MySQL secure_file_priv directory)
-- LOAD DATA INFILE '/path/to/india_protests_dataset_v1.csv'
-- INTO TABLE protests
-- CHARACTER SET utf8mb4
-- FIELDS TERMINATED BY ','
-- OPTIONALLY ENCLOSED BY '"'
-- LINES TERMINATED BY '\r\n'
-- IGNORE 1 ROWS
-- (protest_id, protest_name, start_date, @end_date, @duration_days, era, region_scope,
--  primary_states, protest_type, trigger_event, core_demand, key_leader_or_org, tactics_used,
--  peak_participation_estimate, participation_source_confidence, state_response_type,
--  arrests_reported, casualties_reported, outcome_category, @time_to_resolution_days,
--  govt_at_center, notes_sources)
-- SET
--   end_date = NULLIF(@end_date, ''),
--   duration_days = NULLIF(@duration_days, ''),
--   time_to_resolution_days = NULLIF(@time_to_resolution_days, '');


-- ============================================
-- ANALYSIS QUERIES
-- ============================================

-- Finding 1: Government response patterns by ruling party
-- (Corrected pattern — catches "concession" as well as "Conceded"/"Negotiated")
SELECT
  govt_party,
  COUNT(*) AS total_cases,
  SUM(CASE WHEN state_response_type LIKE '%Repressive%' THEN 1 ELSE 0 END) AS repressive_response,
  SUM(CASE WHEN state_response_type LIKE '%Negotiated%' OR state_response_type LIKE '%Conceded%'
           OR state_response_type LIKE '%concession%' THEN 1 ELSE 0 END) AS negotiated_response,
  SUM(CASE WHEN state_response_type LIKE '%Ignored%' OR state_response_type LIKE '%Stonewalled%' THEN 1 ELSE 0 END) AS ignored_response,
  ROUND(SUM(CASE WHEN outcome_category LIKE 'Full success%' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS full_success_rate_pct
FROM protests
WHERE protest_id != 36
GROUP BY govt_party
ORDER BY total_cases DESC;


-- Finding 2: Duration bracket vs. outcome
SELECT
  CASE
    WHEN duration_days IS NULL THEN 'Unknown duration'
    WHEN duration_days <= 30 THEN 'Short (0-30 days)'
    WHEN duration_days <= 180 THEN 'Medium (1-6 months)'
    WHEN duration_days <= 730 THEN 'Long (6 months - 2 years)'
    ELSE 'Very Long (2+ years)'
  END AS duration_bracket,
  COUNT(*) AS total_cases,
  SUM(CASE WHEN outcome_category LIKE 'Full success%' THEN 1 ELSE 0 END) AS full_success,
  SUM(CASE WHEN outcome_category LIKE 'No change%' THEN 1 ELSE 0 END) AS no_change,
  ROUND(AVG(duration_days), 0) AS avg_days_in_bracket
FROM protests
WHERE protest_id != 36
GROUP BY duration_bracket
ORDER BY
  CASE duration_bracket
    WHEN 'Short (0-30 days)' THEN 1
    WHEN 'Medium (1-6 months)' THEN 2
    WHEN 'Long (6 months - 2 years)' THEN 3
    WHEN 'Very Long (2+ years)' THEN 4
    ELSE 5
  END;


-- Finding 3: Nonviolent civil disobedience vs. armed-insurgency-paired
SELECT protest_id, protest_name,
  CASE
    WHEN protest_id IN (2, 10, 12) THEN 'Pure Nonviolent Civil Disobedience'
    WHEN protest_id IN (4, 14) THEN 'Civil Disobedience + Armed Insurgency'
    WHEN protest_id IN (8, 17) THEN 'Multi-tactic Long Campaign'
    ELSE 'Not in this cluster'
  END AS tactic_cluster,
  outcome_category
FROM protests
WHERE protest_id IN (2, 10, 12, 4, 14, 8, 17);


-- Finding 4: Leadership structure vs. success rate
SELECT protest_id, protest_name, key_leader_or_org, outcome_category, duration_days,
  CASE
    WHEN protest_id IN (3, 17, 23, 34) THEN 'Individual Leader (Hunger Strike/Fast)'
    WHEN protest_id IN (4, 6, 8, 14, 26) THEN 'Individual Leader/Figurehead (non-fast)'
    ELSE 'Other'
  END AS leadership_check
FROM protests
WHERE protest_id IN (3, 17, 23, 34, 4, 6, 8, 14, 26)
ORDER BY leadership_check;
