SELECT
    m AS minute_id,
    m AS minute,
    0 AS seconds
FROM GENERATE_SERIES(0, 59) AS g(m)
