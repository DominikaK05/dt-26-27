-- 01_days_with_unusually_high_sales.sql

-- identifikácia dní, počas ktorých bola celková hodnota predaja vyššia ako 3000000
-- vytvoriť pomocou CTE 
-- v prvom kroku vypočítať celkový predaj pre každý deň a vytvoriť pomenovyný medzivýsledok daily_sales
-- v hlavnom dotaze následne: vyberte iba dni s celkovým predajom vyšším ako 3000000 ; zobrazte dátum predaja a celkový denný predaj ; výsledok zoraďte podľa celkového denného predaja od najvyššieho po najnižší

WITH daily_sales AS (
    SELECT 
        sales_date,
        SUM(total_amount) AS total_daily_sales
    FROM flourmills_sales
    GROUP BY sales_date
)
SELECT 
    sales_date,
    total_daily_sales
FROM daily_sales
WHERE total_daily_sales > 3000000
ORDER BY total_daily_sales DESC;
