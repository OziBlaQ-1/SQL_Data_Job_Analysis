SELECT *
FROM information_schema.tables
WHERE table_catalog = 'data_jobs'
;

SELECT *
FROM information_schema.constraint_column_usage
WHERE table_catalog = 'data_jobs'
;

SELECT *
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 12
;

SELECT *
FROM skills_dim
LIMIT 12
;

SELECT *
FROM company_dim
LIMIT 12
;