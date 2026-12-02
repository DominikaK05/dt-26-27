SELECT
    h AS hours_id,
    h AS hour,
    CASE WHEN h % 12 = 0 THEN 12 ELSE h % 12 END AS hour_12
FROM GENERATE_SERIES(0, 23) AS g(h)
