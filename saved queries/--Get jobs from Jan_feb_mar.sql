--Get jobs from Jan
SELECT
    job_title_short,
    company_id,
    job_location
FROM january_jobs

UNION ALL

--Get jobs from Feb

SELECT
    job_title_short,
    company_id,
    job_location 
FROM february_jobs

--Get jobs from Mar
UNION ALL

SELECT
    job_title_short,
    company_id,
    job_location 
FROM march_jobs
