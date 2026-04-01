SELECT
    skills,
    COUNT(skills) AS skill_count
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
GROUP BY
    skills
ORDER BY
    skill_count DESC
LIMIT 10
;