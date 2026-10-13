-- 11_five_highest_prices_in_each_receipt.sql

-- SQL dotaz, ktorý pre každú faktúru určí poradie položiek podľa jednotkovej ceny od najvyššej po najnižšiu
-- na určenie poradia použiť window function DENSE_RANK() -> Poradie sa musí začínať od hodnoty 1 samostatne pre každú faktúru
-- vo výsledku zobraziť: číslo faktúry, kód produktu, popis produktu, množstvo, jednotkovú cenu, poradie podľa ceny ako price_rank
-- do výsledku ponechať iba položky s poradím 1 až 5 a výsledok zoradiť podľa čísla faktúry, poradia a kódu produktu

SELECT invoice_no, stock_code, quantity, unit_price, price_rank
FROM (
    SELECT invoice_no, stock_code, quantity, unit_price,
        DENSE_RANK() OVER (
            PARTITION BY invoice_no 
            ORDER BY unit_price DESC
        ) AS price_rank
    FROM retail_sales
) sub
WHERE price_rank <= 5
ORDER BY invoice_no ASC, price_rank ASC, stock_code ASC;