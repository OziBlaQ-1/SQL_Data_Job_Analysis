SELECT
    name,
    COUNT(job_title_short) AS job_count
FROM
    company_dim
INNER JOIN
    job_postings_fact
ON
    job_postings_fact.company_id = company_dim.company_id
GROUP BY
    name 
ORDER BY
    job_count DESC
LIMIT 10
;