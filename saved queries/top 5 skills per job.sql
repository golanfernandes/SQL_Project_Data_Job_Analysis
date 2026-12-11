/*
Find the count/number of remote job postings per skills
    - Display the top 5 skills by their demand in remote jobs
    - Include skill ID, name, and COUNT of job posting requiring the skill
*/
WITH remote_job_skills AS (
SELECT 
        skill_id,
        COUNT(*) AS skill_count
FROM job_postings_fact
INNER JOIN skills_job_dim AS skills_to_job
ON job_postings_fact.job_id = skills_to_job.job_id
WHERE job_postings_fact.job_work_from_home = TRUE
GROUP BY skill_id
)

SELECT skills.skill_id,
        skills AS skill_name,
        skill_count
FROM remote_job_skills
INNER JOIN skills_dim AS skills
ON remote_job_skills.skill_id = skills.skill_id
ORDER BY skill_count DESC
LIMIT 5;