-- 04_comp_monthly_sales_with_previous_month.sql

-- SQL dotaz, ktorý umožní porovnať predaj v jednotlivých mesiacoch s hodnotou predaja v predchádzajúcom a nasledujúcom mesiaci
-- najskôr vypočítať celkový predaj za každý mesiac pomocou SUM() a dátumy zoskupte na úroveň mesiaca pomocou DATE_TRUNC()
-- následne použiť window functions LAG() a LEAD()
-- -> LAG() umožňuje získať hodnotu z predchádzajúceho riadku podľa poradia definovaného vo OVER()
-- -> LAG(value, 1) OVER (ORDER BY month) --> Číslo 1 znamená, že chceme hodnotu o jeden riadok späť. Pri mesačných dátach zoradených podľa mesiaca teda získame hodnotu predchádzajúceho mesiaca.
-- -> LEAD() funguje opačne – umožňuje pristúpiť k hodnote nasledujúceho riadku.
-- vo výsledku vytvoriť nasledujúce stĺpce: month – mesiac predaja, monthly_sales – celkový predaj za aktuálny mesiac, prev_month_sales – predaj za predchádzajúci mesiac, next_month_sales – predaj za nasledujúci mesiac.

WITH monthly_summary AS (
    SELECT 
        DATE_TRUNC('month', order_date) AS month,
        SUM(sales) AS monthly_sales
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT month, monthly_sales,
    LAG(monthly_sales, 1) OVER (ORDER BY month) AS prev_month_sales,
    LEAD(monthly_sales, 1) OVER (ORDER BY month) AS next_month_sales
FROM monthly_summary
ORDER BY month ASC;
