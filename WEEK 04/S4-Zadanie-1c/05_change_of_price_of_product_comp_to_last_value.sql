-- 05_change_of_price_of_product_comp_to_last_value.sql

-- SQL dotaz, ktorý pre každý produkt porovná jeho aktuálnu jednotkovú cenu s predchádzajúcou zaznamenanou cenou
-- na získanie predchádzajúcej ceny použiť window function LAG() -> porovnanie vykonať samostatne pre každý produkt a záznamy zoradiť chronologicky podľa dátumu faktúry
-- vo výsledku zobraziť: kód produktu, číslo faktúry, dátum a čas faktúry, predchádzajúcu cenu ako previous_price, aktuálnu cenu ako current_price, rozdiel medzi aktuálnou a predchádzajúcou cenou ako price_difference
-- do výsledku zahrnúť iba záznamy, pri ktorých predchádzajúca cena existuje a zároveň sa aktuálna cena od predchádzajúcej ceny líši
-- rozdiel vypočítať podľa vzťahu: current_price - previous_price
-- výsledok zoradiť podľa dátumu faktúry vzostupne

SELECT stock_code, invoice_no, previous_price, current_price, price_difference
FROM (
    SELECT 
        stock_code, invoice_no, invoice_date, unit_price AS current_price,
        LAG(unit_price) OVER (
            PARTITION BY stock_code 
            ORDER BY invoice_date
        ) AS previous_price,
        unit_price - LAG(unit_price) OVER (
            PARTITION BY stock_code 
            ORDER BY invoice_date
        ) AS price_difference
    FROM retail_sales
) sub
WHERE previous_price IS NOT NULL 
  AND current_price <> previous_price
ORDER BY invoice_date ASC;