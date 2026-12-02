SELECT
    employee_id,
    first_name AS employee_name,
    last_name AS employee_surname,
    birth_date
FROM {{ ref('stg_employees') }}
