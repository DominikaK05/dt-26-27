-- 13_regions_with_sales_in_2024.sql

-- SQL dotaz, ktorý zobrazí transakcie z regiónov, v ktorých sa uskutočnil aspoň jeden predaj v roku 2024
-- riešenie vytvoriť pomocou operátora EXITS a korelovaného vnoreného dotazu
-- pre každý riadok vonkajšieho dotazu overiť, či pre rovnaký region existuje aspoň jedna transakcia, ktorej datum predaja patrí do roku 2024

SELECT *
FROM flourmills_sales db1
WHERE EXISTS (
    SELECT 1
    FROM flourmills_sales db2
    WHERE db2.region = db1.region
      AND EXTRACT(YEAR FROM db2.sales_date) = 2024
);