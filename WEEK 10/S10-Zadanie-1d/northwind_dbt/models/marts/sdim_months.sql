SELECT
    months_id,
    (ARRAY['January','February','March','April','May','June','July',
           'August','September','October','November','December'])[months_id] AS month_name
FROM GENERATE_SERIES(1, 12) AS g(months_id)
