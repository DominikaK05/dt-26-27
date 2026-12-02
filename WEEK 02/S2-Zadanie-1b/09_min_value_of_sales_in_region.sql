-- 09_min_value_of_sales_in_region.sql

-- SQL dotaz, ktorý pri každej transakcii zobrazí aj najnižšiu hodnotu transakcie v rovnakom regione
-- minimalnu hodnotu regiónu vypočítať pomocou korelovaného vnoreného dotazu
-- vnútorný dotaz musí byť prepojený s aktuálnym riadkom vonkajšieho dotazu prostredníctvom stĺpca region
-- vo výsledku zobraziť: názov produktu , region , hodnotu aktuálnej transakcie , najnižšiu hodnotu transakcie v danom regióne ako region_min_amount

SELECT
    product_name,
    region,
    total_amount,
    (
        SELECT MIN(f2.total_amount)
        FROM flourmills_sales db2
        WHERE f2.region = f1.region
    ) AS region_min_amount
FROM flourmills_sales db1;