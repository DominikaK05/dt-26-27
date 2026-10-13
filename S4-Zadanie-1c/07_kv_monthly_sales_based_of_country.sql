-- 07_kv_monthly_sales_based_of_country.sql

-- SQL dotaz, ktorý najskôr vypočíta celkový predaj za každý mesiac v každej krajine a následne pomocou window function NTILE(4) rozdelí mesiace do štyroch skupín podľa výšky predaja
-- mesačný predaj vypočítať ako súčet: quantity * unit_price
-- pri rozdelovaní do kvartilov musí byť poradie vytvorené samostatne pre každú krajinu -> mesiace s najvyšším predajom majú dostať najnižšie číslo kvartilu
-- vo výsledku zobraziť: krajinu, mesiac, celkový mesačný predaj ako total_amount, číslo kvartilu ako sales_quartile
-- výsledok zoradiť podľa krajiny a mesiaca vzostupne

WITH monthly_country_sales AS (
    SELECT 
        country,
        DATE_TRUNC('month', invoice_date) AS month,
        SUM(quantity * unit_price) AS total_amount
    FROM retail_sales
    GROUP BY country, DATE_TRUNC('month', invoice_date)
)
SELECT 
    country,
    month,
    total_amount,
    NTILE(4) OVER (
        PARTITION BY country 
        ORDER BY total_amount DESC
    ) AS sales_quartile
FROM monthly_country_sales
ORDER BY country ASC, month ASC;