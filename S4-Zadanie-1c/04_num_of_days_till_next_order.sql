-- 04_num_of_days_till_next_order.sql

-- SQL dotaz, ktorý pre každú objednávku zákazníka zistí dátum jeho následujúcej objednávky a následne vypočíta, koľko dní medzi týmito dvoma objednávkami uplynulo
-- keďže tabuľka môže obsahovať viacero riadkov patriacich rovnakej faktúre -> pripraviť zoznam jedinečných objednávok obsahujúci: identifikátor zákazníka, číslo faktúry, dátum objednávky
-- na získanie dátumu následujúcej objednávky použiť window function LEAD() -> objednávky musia byť vyhodnocované samostatne pre každého zákazníka a chronologicky zoradené podľa dátumu objednávky
-- vo výsledku zobraziť: customer_id, invoice_no, invoice_date, next_invoice_date, days_to_next_invoice
-- do výsledku zahrnúť iba objednávky, pri ktorých existuje ďalšia objednávka rovnakého zákazníka
-- výsledok zoradiť podľa počtu dní do následujúcej objednávky od najvyššej hodnoty po najnižšiu

WITH unique_invoices AS (
    SELECT DISTINCT 
        customer_id, invoice_no, invoice_date
    FROM retail_sales
    WHERE customer_id IS NOT NULL
)
SELECT customer_id, invoice_no, invoice_date, next_invoice_date,
    EXTRACT(DAY FROM (next_invoice_date - invoice_date)) AS days_to_next_invoice
FROM (
    SELECT customer_id, invoice_no, invoice_date,
        LEAD(invoice_date) OVER (
            PARTITION BY customer_id 
            ORDER BY invoice_date
        ) AS next_invoice_date
    FROM unique_invoices
) sub
WHERE next_invoice_date IS NOT NULL
ORDER BY days_to_next_invoice DESC;