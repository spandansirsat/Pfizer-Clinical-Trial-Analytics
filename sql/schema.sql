PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS trials (
    nct_id TEXT PRIMARY KEY NOT NULL,
    title TEXT,
    phase_std TEXT,
        status TEXT,
    sponsor_class TEXT,
    enrollment REAL,
    enrollment_type TEXT,
    start_date TEXT,
    primary_completion_date TEXT,
        completion_date TEXT,
    trial_duration_days REAL,
    enrollment_duration_days REAL,
    duration_imputed INTEGER,
    enrollment_duration_imputed INTEGER,
    enrollment_imputed_flag INTEGER,
    has_results INTEGER,
    intervention_type TEXT,
    start_date_type TEXT,
    primary_completion_date_type TEXT,
    completion_date_type TEXT,
    start_date_day_assumed_flag INTEGER,
    primary_completion_date_day_assumed_flag INTEGER,
    completion_date_day_assumed_flag INTEGER,
    trial_duration_days_invalid_flag INTEGER,
    enrollment_duration_days_invalid_flag INTEGER
);

CREATE TABLE IF NOT EXISTS trial_conditions (
    nct_id TEXT NOT NULL,
    condition_clean TEXT,
    therapeutic_area TEXT,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE TABLE IF NOT EXISTS sites (
    nct_id TEXT NOT NULL,
    facility TEXT,
    city TEXT,
    country TEXT,
    latitude REAL,
    longitude REAL,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE TABLE IF NOT EXISTS participant_flow (
    nct_id TEXT PRIMARY KEY NOT NULL,
    started REAL,
    completed REAL,
    number_of_periods INTEGER,
    units_reported_flag INTEGER,
    missing_count_flag INTEGER,
    zero_started_flag INTEGER,
    invalid_count_flag INTEGER,
    count_quality_issue_flag INTEGER,
    period_inconsistency_flag INTEGER,
    group_inconsistency_flag INTEGER,
    transition_issue_flag INTEGER,
    dropout_eligible_flag INTEGER,
    dropout_rate REAL,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE TABLE IF NOT EXISTS termination_reasons (
    nct_id TEXT PRIMARY KEY NOT NULL,
    why_stopped_raw TEXT,
    reason_category TEXT,
    stop_reason_missing_flag INTEGER,
    stop_reason_overlap_flag INTEGER,
    FOREIGN KEY (nct_id) REFERENCES trials(nct_id)
);

CREATE INDEX IF NOT EXISTS idx_trials_phase
ON trials(phase_std);

CREATE INDEX IF NOT EXISTS idx_trials_status
ON trials(status);

CREATE INDEX IF NOT EXISTS idx_conditions_nct
ON trial_conditions(nct_id);

CREATE INDEX IF NOT EXISTS idx_conditions_area
ON trial_conditions(therapeutic_area);

CREATE INDEX IF NOT EXISTS idx_sites_nct
ON sites(nct_id);