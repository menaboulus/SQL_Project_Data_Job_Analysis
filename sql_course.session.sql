WITH job_posted AS (
    SELECT 
        company_id,
        COUNT(company_id) AS number_of_jobs
    FROM job_postings_fact 
    GROUP BY company_id
)

SELECT 
    company_dim.company_id,
    company_dim.name,
    job_posted.number_of_jobs
FROM company_dim 
LEFT JOIN job_posted 
    ON company_dim.company_id = job_posted.company_id;