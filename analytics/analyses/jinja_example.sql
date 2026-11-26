{% set roles = dbt_utils.get_column_values(table=ref('stg_job_postings'), column='search_term') -%}
{% set skills = ref('stg_job_skills') %}
{% for role in roles %}
SELECT
    search_term,
    COUNT(*) AS postings
FROM {{skills}}
WHERE search_term = '{{ role }}'
GROUP BY search_term
{{ "UNION ALL" if not loop.last}}
{%- endfor %}