-- 10_order_of_customers_based_of_monthly_sales.sql

-- SQL dotaz, ktorý najskôr vypočíta celkový predaj každého zákazníka za jednotlivé mesiace v každej krajine a následne určí jeho poradie podľa výšky predaja
-- na určenie poradia použiť window function DENSE_RANK() -> poradie sa musí počítať samostatne pre každú kombináciu krajiny a mesiaca
-- zákazníkov zoradiť podľa celkového predaja od najvyššej hodnoty po najnižšiu a vo výsledku ponechajte iba zákazníkov s poradím 1 až 5
-- vo výsledku zobraziť: krajinu, mesiac, identifikátor zákazníka, celkový mesačný predaj zákazníka ako total_amount, poradie zákazníka ako sales_rank
-- výsledok zoradiť podľa krajiny, mesiaca, poradia a identifikátora zákazníka

WITH customer_monthly_sales AS (
    SELECT 
        country,
        DATE_TRUNC('month', invoice_date) AS month,
        customer_id,
        SUM(quantity * unit_price) AS total_amount
    FROM retail_sales
    WHERE customer_id IS NOT NULL
    GROUP BY country, DATE_TRUNC('month', invoice_date), customer_id
),
ranked_customers AS (
    SELECT 
        country,
        month,
        customer_id,
        total_amount,
        DENSE_RANK() OVER (
            PARTITION BY country, month 
            ORDER BY total_amount DESC
        ) AS sales_rank
    FROM customer_monthly_sales
)
SELECT 
    country,
    month,
    customer_id,
    total_amount,
    sales_rank
FROM ranked_customers
WHERE sales_rank <= 5
ORDER BY country ASC, month ASC, sales_rank ASC, customer_id ASC;
