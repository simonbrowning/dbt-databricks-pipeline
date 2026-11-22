WITH source as (
    SELECT *
    FROM  {{ source('jobs', 'raw_job_skills') }}
),
cleaned as (
    SELECT
        job_id,
        skill_id,
        TRIM(skill_keyword) as skill_keyword
    FROM source
)

SELECT * FROM cleaned