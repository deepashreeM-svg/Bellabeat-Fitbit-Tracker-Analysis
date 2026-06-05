create database Case_Study;
use case_study;

-- 1
-- Number of Records 
select count(*) as total_records from dailyactivity_cleaned1;

-- 2 Number of Unique Users
SELECT COUNT(DISTINCT ï»¿Id) AS total_users
FROM dailyactivity_cleaned1;

-- 3 Duplicate Records
SELECT ï»¿Id, ActivityDate, COUNT(*)
FROM dailyactivity_cleaned1
GROUP BY ï»¿Id, ActivityDate
HAVING COUNT(*) > 1;

-- 4 Missing Values 
SELECT *
FROM minutesleep_cleaned
WHERE value IS NULL;



-- 5 Average Steps 
SELECT ROUND(AVG(TotalSteps),0) AS avg_steps
 FROM dailyactivity_cleaned1;
 
 -- 6 Average calories burned
 SELECT ROUND(AVG(Calories),0) AS avg_calories
FROM dailyactivity_cleaned1;

-- 7 Average distance 
SELECT ROUND(AVG(TotalDistance),2) AS avg_distance
FROM dailyactivity_cleaned1;

-- 8 Average Activity Minutes
SELECT
AVG(VeryActiveMinutes) AS very_active,
AVG(FairlyActiveMinutes) AS fairly_active,
AVG(LightlyActiveMinutes) AS lightly_active,
AVG(SedentaryMinutes) AS sedentary
FROM dailyactivity_cleaned1;

-- 9 Most Active Users
SELECT
ï»¿Id,
ROUND(AVG(TotalSteps),0) AS avg_steps
FROM dailyactivity_cleaned1
GROUP BY ï»¿Id
ORDER BY avg_steps DESC;

-- 10 Average Sleep Duration
-- Average sleep minutes per user per day
SELECT
    `ï»¿Id`,
    DATE(date) AS sleep_date,
    COUNT(*) AS sleep_minutes
FROM minutesleep_cleaned
WHERE value = 1
GROUP BY `ï»¿Id`, DATE(date);

-- Average
SELECT
    ROUND(AVG(sleep_minutes),0) AS avg_sleep_minutes
FROM (
    SELECT
        `ï»¿Id`,
        DATE(date) AS sleep_date,
        COUNT(*) AS sleep_minutes
    FROM minutesleep_cleaned
    WHERE value = 1
    GROUP BY `ï»¿Id`, DATE(date)
) t;

-- 11 Step v/s calories
SELECT
TotalSteps,
Calories
FROM dailyactivity_cleaned1;

-- 12 Activity v/s Sleep
SELECT
    CASE
        WHEN ms.sleep_minutes < 360 THEN 'Less than 6 Hours'
        WHEN ms.sleep_minutes BETWEEN 360 AND 479 THEN '6-8 Hours'
        ELSE 'More than 8 Hours'
    END AS Sleep_Category,
    ROUND(AVG(da.TotalSteps),0) AS Avg_Steps
FROM dailyactivity_cleaned1 da
JOIN (
    SELECT
        `ï»¿Id` AS sleep_id,
        DATE(date) AS sleep_date,
        COUNT(*) AS sleep_minutes
    FROM minutesleep_cleaned
    WHERE value = 1
    GROUP BY `ï»¿Id`, DATE(date)
) ms
ON da.`ï»¿Id` = ms.sleep_id
AND DATE(da.ActivityDate) = ms.sleep_date
GROUP BY Sleep_Category
ORDER BY Avg_Steps DESC;

-- 13 Weekday Analysis
SELECT
    DAYNAME(ActivityDate) AS weekday,
    ROUND(AVG(TotalSteps),0) AS avg_steps
FROM dailyactivity_cleaned1
GROUP BY DAYNAME(ActivityDate)
ORDER BY avg_steps DESC;

-- 14 Step Goal Analysis
SELECT
    COUNT(*) AS total_days,
    SUM(CASE WHEN TotalSteps >= 10000 THEN 1 ELSE 0 END) AS days_meeting_goal,
    SUM(CASE WHEN TotalSteps < 10000 THEN 1 ELSE 0 END) AS days_below_goal,
    ROUND(
        100 * SUM(CASE WHEN TotalSteps >= 10000 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS pct_meeting_goal,
    ROUND(
        100 * SUM(CASE WHEN TotalSteps < 10000 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS pct_below_goal
FROM dailyactivity_cleaned1;





 
 


