-- 06_monthly_overview_of_sales.sql

-- SQL dotaz, ktorý pripraví mesačný súhrn predaja na základe stĺpca sale_date
-- riešenie vytvoriť pomocou vnoreného dotazu v časti FROM
-- vnútorný dotaz má: získať číslo mesiaca zo stĺpca sale_date ; zoskupiť transakcie podľa mesiaca ; vypočítať celkový predaj za každý mesiac
-- vonkajší dotaz následne zoradí výsledky podľa celkového mesačného predaja od najvyššieho po najnižší
-- vo výsledku zobraziť: číslo mesiaca, celkový predaj za daný mesiac

SELECT month, monthly_sales
FROM (
    SELECT EXTRACT(MONTH FROM sales_date) AS month,
           SUM(total_amount) AS monthly_sales
    FROM flourmills_sales
    GROUP BY EXTRACT(MONTH FROM sales_date)
) AS monthly_sales
ORDER BY monthly_sales DESC;