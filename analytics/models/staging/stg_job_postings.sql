WITH source AS (
    SELECT *
    FROM {{ source('jobs','raw_job_postings') }}
    WHERE error IS NOT TRUE
),
cleaned as (
    SELECT 
        job_id,
        job_title,
        trim(company_name) as company_name,
        job_location,
        regexp_replace(job_via,'^via','') as source_platform,
        job_posted_at,
        job_salary,
        job_schedule_type,
        job_work_from_home,
        job_extensions_raw,
        search_time AS searched_at,
        search_date,
        search_term,
        search_location
    FROM source
)

SELECT * FROM cleaned
