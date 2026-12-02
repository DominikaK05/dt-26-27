-- 07_reach_of_500_million_sale.sql

-- zistiť, v ktorom mesiaci celkový kumulatívny predaj prvýkrát dosiahne alebo presiahne hodnotu 500 000 000
-- pri riešení použiť kombináciu: bežného CTE na mesačnú agregáciu, window function ROW_NUMBER(), rekurzívneho CTE na postupné sčítavanie mesačných hodnôt
-- 3 kroky

WITH RECURSIVE monthly_revenue AS (
-- KROK 1: Výpočet mesačného predaja
    SELECT 
        DATE_TRUNC('month', sales_date)::date AS month,
        SUM(total_amount) AS revenue
    FROM flourmills_sales
    GROUP BY DATE_TRUNC('month', sales_date)::date
),
ordered_months AS (
-- KROK 2: Očíslovanie mesiacov pomocou ROW_NUMBER()
    SELECT 
        ROW_NUMBER() OVER (ORDER BY month) AS rn,
        month,
        revenue
    FROM monthly_revenue
),
cumulative_target AS (
-- KROK 3 (Anchor query): Prvý mesiac (rn = 1)
    SELECT 
        rn,
        month,
        revenue,
        revenue AS cumulative_revenue
    FROM ordered_months
    WHERE rn = 1

    UNION ALL

-- KROK 3: Pripájanie ďalších mesiacov
    SELECT 
        next_m.rn,
        next_m.month,
        next_m.revenue,
        curr_m.cumulative_revenue + next_m.revenue AS cumulative_revenue
    FROM cumulative_target curr_m
    JOIN ordered_months next_m ON next_m.rn = curr_m.rn + 1
    WHERE curr_m.cumulative_revenue < 500000000
)
SELECT 
    rn,
    month,
    revenue,
    cumulative_revenue
FROM cumulative_target
ORDER BY rn;