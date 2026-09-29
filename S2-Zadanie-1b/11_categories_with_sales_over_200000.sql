-- 11_categories_with_sales_over_200000.sql

-- SQL dotaz, ktorý zobrazí transakcie patriace do takých produktových kategórií, v ktorých existuje aspoň jeden predaj s hodnotou vyššou ako 200000
-- pre každý riadok vonkajšieho dotazu overiť, či sa v rovnakej produktovej kategorii nachadza aspoň jedna transakcia, ktorej total_amount presahuje hodnotu 200000
-- riešenie vytvoriť pomocou operátora EXITS a korelovaného vnoreného dotazu

SELECT product_category, product_name, total_amount
FROM flourmills_sales db1
WHERE EXISTS (
    SELECT 1
    FROM flourmills_sales db2
    WHERE db2.product_category = db1.product_category
      AND db2.total_amount > 200000
);