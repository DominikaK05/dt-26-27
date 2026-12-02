SELECT
    day_id,
    (ARRAY['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'])[day_id] AS day_name
FROM GENERATE_SERIES(1, 7) AS g(day_id)
