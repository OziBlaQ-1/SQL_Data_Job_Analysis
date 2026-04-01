SELECT
    skills,
    --ROUND(LN(COUNT(skills)), 0) AS skill_count,
    --MEDIAN(salary_year_avg) AS median_salary,
    ROUND(LN(COUNT(skills)), 0) * MEDIAN(salary_year_avg) AS total_salary  
FROM
    skills_dim
INNER JOIN
    skills_job_dim
ON
    skills_job_dim.skill_id = skills_dim.skill_id
INNER JOIN
    job_postings_fact
ON
    skills_job_dim.job_id = job_postings_fact.job_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
GROUP BY
    skills
ORDER BY
    total_salary DESC
LIMIT 10
;







SELECT 
    table_name,
    column_name 
FROM
    information_schema.COLUMNS
WHERE
    table_catalog = 'data_jobs'
    AND table_name = 'job_postings_fact'
;