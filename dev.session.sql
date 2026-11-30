select 
    company_name,
    count(DISTINCT job_id) AS jobs_changed
FROM
    dev.snapshots.job_postings_snapshots
WHERE
    dbt_valid_to IS NOT NULL
GROUP BY company_name
order by jobs_changed desc