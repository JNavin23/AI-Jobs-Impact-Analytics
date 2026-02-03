-- Impact of AI Adoption on Jobs, Salaries & Productivity (2018–2024) Insights

-- CREATE DATABASE
CREATE DATABASE ai_jobs_analytics;
USE ai_jobs_analytics;

-- CREATED NEW TABLE

CREATE TABLE ai_jobs_impact_analytics AS
SELECT
    CAST(employee_id AS DOUBLE) AS employee_id,
    country,
    industry,
    job_role,

    CAST(NULLIF(years_of_experience, '') AS DOUBLE) AS years_of_experience,
    education_level,
    ai_tool_used,
    ai_adoption_level,
    job_impact,

    CAST(NULLIF(monthly_salary_usd, '') AS DOUBLE) AS monthly_salary_usd,
    CAST(NULLIF(productivity_change_pct, '') AS DOUBLE) AS productivity_change_pct,

    STR_TO_DATE(NULLIF(survey_date, ''), '%Y-%m-%d %H:%i:%s') AS survey_date,

    manager_comments,
    experience_band,
    salary_band
FROM ai_jobs_impact;

-- Index Created
CREATE INDEX idx_ai_adoption
ON ai_jobs_impact_analytics(ai_adoption_level(20));

CREATE INDEX idx_industry
ON ai_jobs_impact_analytics(industry(50));

CREATE INDEX idx_job_impact
ON ai_jobs_impact_analytics(job_impact(50));

CREATE INDEX idx_country
ON ai_jobs_impact_analytics(country(50));

SHOW INDEX FROM ai_jobs_impact_analytics;

-- INSIGHT EXTRACTION 
-- 1. AI Adoption Level vs Average Salary
SELECT
    ai_adoption_level,
    COUNT(*) AS employee_count,
    ROUND(AVG(monthly_salary_usd), 2) AS avg_salary
FROM ai_jobs_impact_analytics
WHERE monthly_salary_usd IS NOT NULL
GROUP BY ai_adoption_level
ORDER BY avg_salary DESC;

-- 2. Job Replacement Risk by Industry
SELECT
     industry,
     COUNT(*) AS total_roles,
     SUM(CASE WHEN job_impact = 'Job Replaced' THEN 1 ELSE 0 END) AS replaced_jobs,
     ROUND(
        SUM(CASE WHEN job_impact = 'Job Replaced' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS replacement_pct
FROM ai_jobs_impact_analytics
GROUP BY industry
ORDER BY replacement_pct DESC;

-- 3. Experience Band vs Job Impact
SELECT
     experience_band,
     job_impact,
     COUNT(*) AS employee_count
FROM ai_jobs_impact_analytics
GROUP BY experience_band, job_impact
ORDER BY experience_band;

-- 4.Productivity Impact by AI Tool 
SELECT
     ai_tool_used,
     COUNT(*) AS users,
     ROUND(AVG(productivity_change_pct), 2) AS avg_productivity_change
FROM ai_jobs_impact_analytics
WHERE productivity_change_pct IS NOT NULL
GROUP BY ai_tool_used
ORDER BY avg_productivity_change DESC;

-- 5.Country-wise AI Maturity 
SELECT
    country,
    COUNT(*) AS total_employees,
    ROUND(AVG(productivity_change_pct), 2) AS avg_productivity
FROM ai_jobs_impact_analytics
WHERE country IS NOT NULL 
GROUP BY country
ORDER BY avg_productivity DESC;

-- 6. Salary Band Distribution by AI Adoption 
SELECT
    ai_adoption_level,
    salary_band,
    COUNT(*) AS employee_count
FROM ai_jobs_impact_analytics
GROUP BY ai_adoption_level, salary_band
ORDER BY ai_adoption_level;
