SELECT 
    job_title_short,
    COUNT(job_title_short) AS job_count
FROM
    job_postings_fact
GROUP BY
    job_title_short
ORDER BY
    job_count DESC
LIMIT 12
;