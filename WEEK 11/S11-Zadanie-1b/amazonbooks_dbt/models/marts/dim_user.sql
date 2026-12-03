SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    CASE
        WHEN u.age < 30 THEN '18-29'
        WHEN u.age < 40 THEN '30-39'
        WHEN u.age < 50 THEN '40-49'
        WHEN u.age < 60 THEN '50-59'
        WHEN u.age < 70 THEN '60-69'
        WHEN u.age < 80 THEN '70-79'
        ELSE '80+'
    END AS age_group,
    u.gender,
    COALESCE(o.occupation_name, 'unknown') AS occupation,
    COALESCE(e.education_name, 'unknown') AS education_level
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id
