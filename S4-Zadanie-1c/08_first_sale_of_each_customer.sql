-- 08_first_sale_of_each_customer.sql

-- SQL dotaz, ktorý pre každého zákazníka zobrazí jeho prvý zaznamenaný nákup
-- na určenie prvého nákupu použite window function ROW_NUMBER() -> číslovanie musí začínať od hodnoty 1 samostatne pre každého zákazníka a záznamy musia byť zoradené od najstaršej faktúry po najnovšiu
-- vo výsledku zobraziť: identifikátor zákazníka, číslo faktúry, dátum a čas faktúry, kód produktu, popis produktu, množstvo, jednotkovú cenu
-- do výsledku zahrnúť iba riadok s poradím 1 pre každého zákazníka a výsledok zoradiť podľa identifikátora zákazníka vzostupne

SELECT 
    customer_id, invoice_no, invoice_date, stock_code, quantity, unit_price
FROM (
    SELECT 
        customer_id, invoice_no, invoice_date, stock_code, quantity, unit_price,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id 
            ORDER BY invoice_date ASC
        ) AS rn
    FROM retail_sales
) sub
WHERE rn = 1
ORDER BY customer_id ASC; 

-- časti v úlohe v moodle v tabulke nesedia, že vôbec