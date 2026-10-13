-- 09_three_mostvaluable_items_on_each_receipt.sql

-- SQL dotaz, ktorý pre každú faktúru určí tri položky s najvyššou hodnotou predaja
-- hodnotu položky vypočítať ako: quantity * unit_price
-- na určenie poradia položiek použiť window function ROW_NUMBER() -> Číslovanie musí začínať od hodnoty 1 samostatne pre každú faktúru a položky musia byť zoradené podľa hodnoty predaja od najvyššej po najnižšiu
-- vo výsledku zobraziť: číslo faktúry, kód produktu, popis produktu, množstvo, jednotkovú cenu, hodnotu položky ako amount, poradie položky ako row_num
-- vo výsledku ponechať iba prvé tri položky každej faktúry a výsledok zoradiť podľa čísla faktúry a poradia položky

SELECT 
    invoice_no, stock_code, quantity, unit_price, amount, row_num
FROM (
    SELECT 
        invoice_no, stock_code, quantity, unit_price, quantity * unit_price AS amount,
        ROW_NUMBER() OVER (
            PARTITION BY invoice_no 
            ORDER BY quantity * unit_price DESC
        ) AS row_num
    FROM retail_sales
) sub
WHERE row_num <= 3
ORDER BY invoice_no ASC, row_num ASC;
