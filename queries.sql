-- ================================================================
-- Bellabeat Case Study — Final Analysis Queries
-- Source: Fitbit Fitness Tracker Data (Mar–May 2016, ~33 users)
-- Engine: DuckDB
-- ================================================================


-- ────────────────────────────────────────────────────────────────
-- 1. CLEANED VIEWS
-- ────────────────────────────────────────────────────────────────

-- Daily activity: deduped on (Id, ActivityDate), zero-step days removed.
-- April 12 appears in both batch folders → keep the row with higher
-- Calories (the actual logged day, not the empty stub).
CREATE OR REPLACE VIEW daily_activity AS
SELECT * EXCLUDE (row_num)
FROM (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Id, ActivityDate
            ORDER BY Calories DESC
        ) AS row_num
    FROM 'data/*/dailyActivity_merged.csv'
)
WHERE row_num = 1
  AND TotalSteps > 0;

CREATE OR REPLACE VIEW hourly_steps AS
SELECT * FROM 'data/*/hourlySteps_merged.csv';

CREATE OR REPLACE VIEW minute_sleep AS
SELECT * FROM 'data/*/minuteSleep_merged.csv';

-- Daily sleep summary. Shift timestamps back 12h so a sleep session
-- that crosses midnight is bucketed onto the date it began, not split.
DROP VIEW IF EXISTS daily_sleep_master;
CREATE VIEW daily_sleep_master AS
SELECT
    Id,
    CAST(date - INTERVAL '12 hours' AS DATE) AS SleepDate,
    COUNT(CASE WHEN value = 1 THEN 1 END)    AS TotalMinutesAsleep,
    COUNT(value)                              AS TotalTimeInBed
FROM minute_sleep
GROUP BY Id, SleepDate;


-- ────────────────────────────────────────────────────────────────
-- 2. MASTER JOIN — Activity + Sleep per user per day
-- ────────────────────────────────────────────────────────────────

CREATE OR REPLACE VIEW bellabeat_master_data AS
SELECT
    A.Id,
    A.ActivityDate,
    A.TotalSteps,
    A.VeryActiveMinutes,
    A.FairlyActiveMinutes,
    A.LightlyActiveMinutes,
    A.SedentaryMinutes,
    A.Calories,
    S.TotalMinutesAsleep,
    S.TotalTimeInBed
FROM daily_activity A
LEFT JOIN daily_sleep_master S
    ON A.Id = S.Id
   AND A.ActivityDate = S.SleepDate;


-- ────────────────────────────────────────────────────────────────
-- 3. ANALYSIS
-- ────────────────────────────────────────────────────────────────

-- Q1: Average steps by day of week
SELECT
    dayname(ActivityDate)         AS day_of_week,
    ROUND(AVG(TotalSteps), 0)     AS average_steps
FROM daily_activity
GROUP BY day_of_week
ORDER BY
    CASE day_of_week
        WHEN 'Monday'    THEN 1
        WHEN 'Tuesday'   THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday'  THEN 4
        WHEN 'Friday'    THEN 5
        WHEN 'Saturday'  THEN 6
        WHEN 'Sunday'    THEN 7
    END;


-- Q2: Activity intensity composition by day of week
SELECT
    dayname(ActivityDate)                  AS day_of_week,
    ROUND(AVG(VeryActiveMinutes), 2)       AS avg_intense_mins,
    ROUND(AVG(FairlyActiveMinutes), 2)     AS avg_moderate_mins,
    ROUND(AVG(LightlyActiveMinutes), 2)    AS avg_light_mins
FROM daily_activity
GROUP BY day_of_week
ORDER BY
    CASE day_of_week
        WHEN 'Monday'    THEN 1
        WHEN 'Tuesday'   THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday'  THEN 4
        WHEN 'Friday'    THEN 5
        WHEN 'Saturday'  THEN 6
        WHEN 'Sunday'    THEN 7
    END;


-- Q3: Average steps by hour of day (when do users actually move?)
SELECT
    hour(CAST(ActivityHour AS TIMESTAMP)) AS hour_of_day,
    ROUND(AVG(StepTotal), 0)              AS avg_steps
FROM hourly_steps
GROUP BY hour_of_day
ORDER BY hour_of_day;


-- Q4: Does more activity mean more sleep?
-- Headline: highly active users sleep LESS and worse.
SELECT
    CASE
        WHEN TotalSteps < 5000                       THEN 'Sedentary (<5k)'
        WHEN TotalSteps BETWEEN 5000 AND 10000       THEN 'Active (5k-10k)'
        WHEN TotalSteps > 10000                      THEN 'Highly Active (>10k)'
    END                                              AS activity_level,
    ROUND(AVG(TotalMinutesAsleep), 0)                AS avg_sleep_mins,
    ROUND(AVG(TotalTimeInBed - TotalMinutesAsleep), 0) AS avg_restless_mins,
    ROUND(AVG(TotalMinutesAsleep * 100.0 / TotalTimeInBed), 1) AS sleep_efficiency_pct,
    COUNT(*)                                         AS sample_size
FROM bellabeat_master_data
WHERE TotalMinutesAsleep IS NOT NULL
  AND TotalMinutesAsleep > 60      -- exclude naps / partial sessions
  AND TotalTimeInBed     > 0
GROUP BY activity_level
ORDER BY avg_sleep_mins DESC;


-- ────────────────────────────────────────────────────────────────
-- 4. EXPORT FOR TABLEAU
-- ────────────────────────────────────────────────────────────────

COPY bellabeat_master_data            TO 'tableau/bellabeat_master.csv' (HEADER, DELIMITER ',');
COPY (SELECT * FROM daily_activity)   TO 'tableau/daily_activity.csv'   (HEADER, DELIMITER ',');
COPY (SELECT * FROM hourly_steps)     TO 'tableau/hourly_steps.csv'     (HEADER, DELIMITER ',');
COPY (SELECT * FROM daily_sleep_master) TO 'tableau/daily_sleep.csv'    (HEADER, DELIMITER ',');
