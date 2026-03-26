-- Which cities have the most data jobs?
SELECT
    COUNT(*)                    AS total_postings,
    COUNT(DISTINCT Company_Names) AS unique_companies,
    COUNT(DISTINCT city)        AS unique_cities,
    ROUND(AVG(salary_avg_lpa), 1) AS overall_avg_salary_lpa
FROM jobs
WHERE salary_avg_lpa != '';

-- Which city pays the best?
WITH city_stats AS (
    SELECT
        city,
        city_tier,
        COUNT(*)                        AS job_count,
        ROUND(AVG(salary_avg_lpa), 1)  AS avg_salary_lpa
    FROM jobs
    WHERE salary_avg_lpa != ''
    GROUP BY city, city_tier
)
SELECT
    city,
    city_tier,
    job_count,
    avg_salary_lpa,
    RANK() OVER (ORDER BY avg_salary_lpa DESC) AS salary_rank
FROM city_stats
ORDER BY salary_rank;


-- Who's hiring the most?
SELECT
    Company_Names,
    COUNT(*) AS job_postings,
    ROUND(AVG(salary_avg_lpa), 1) AS avg_salary_lpa
FROM jobs
GROUP BY Company_Names
ORDER BY job_postings DESC
LIMIT 10;

-- Does more experience mean more money?
SELECT
    exp_band,
    COUNT(*) AS postings,
    ROUND(AVG(salary_avg_lpa), 1) AS avg_salary_lpa
FROM jobs
WHERE salary_avg_lpa != ''
GROUP BY exp_band
ORDER BY avg_salary_lpa DESC;

-- Which skills are companies asking for the most?
SELECT
    'Python' AS skill, SUM(has_python) AS count FROM jobs
UNION ALL SELECT 'SQL',     SUM(has_sql)     FROM jobs
UNION ALL SELECT 'Power BI',SUM(has_powerbi) FROM jobs
UNION ALL SELECT 'Tableau', SUM(has_tableau) FROM jobs
UNION ALL SELECT 'ML',      SUM(has_ml)      FROM jobs
UNION ALL SELECT 'Excel',   SUM(has_excel)   FROM jobs
ORDER BY count DESC;


-- Do senior people actually earn more?
SELECT
    seniority,
    COUNT(*) AS postings,
    ROUND(AVG(salary_avg_lpa), 1) AS avg_salary_lpa,
    RANK() OVER (ORDER BY AVG(salary_avg_lpa) DESC) AS salary_rank
FROM jobs
WHERE salary_avg_lpa != ''
GROUP BY seniority;


-- Is it worth moving to Bangalore or Mumbai over a smaller city?
SELECT
    city_tier,
    COUNT(*) AS total_jobs,
    ROUND(AVG(salary_avg_lpa), 1) AS avg_salary_lpa
FROM jobs
WHERE salary_avg_lpa != ''
GROUP BY city_tier;


-- What's the salary range in each city — top, middle, bottom?
WITH ranked AS (
    SELECT
        city,
        salary_avg_lpa,
        NTILE(4) OVER (PARTITION BY city ORDER BY salary_avg_lpa) AS quartile
    FROM jobs
    WHERE salary_avg_lpa != ''
)
SELECT
    city,
    ROUND(AVG(CASE WHEN quartile = 1 THEN salary_avg_lpa END), 1) AS Q1_lpa,
    ROUND(AVG(CASE WHEN quartile = 2 THEN salary_avg_lpa END), 1) AS median_lpa,
    ROUND(AVG(CASE WHEN quartile = 3 THEN salary_avg_lpa END), 1) AS Q3_lpa,
    ROUND(MAX(salary_avg_lpa), 1) AS max_lpa
FROM ranked
GROUP BY city
ORDER BY median_lpa DESC;