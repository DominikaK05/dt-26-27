-- 03_top_products_in_each_category.sql

-- zistenie, ktoré produkty dosahujú najvyšší celkový predaj v rámci jednotlivých produktových kategórií
-- vytvoriť SQL riešenie pomocou dvoch CTE
-- v prvom CTE: zoskupte údaje podľa produktovej kategórie a názvu produktu, vypočítajte celkový predaj každého produktu, výslednú hodnotu pomenujte total_product_sales
-- v druhom CTE použiť funkciu RANK() a každému produktu priradiť poradie podľa jeho predaja samostatne v rámci jeho produktovej kategórie
-- výsledne poradie pomenovať category_rank
-- v hlavnom dotaze: ponechajte iba produkty s poradím 1 až 3, výsledok zoraďte najskôr podľa produktovej kategórie a následne podľa poradia

WITH product_sales AS (
    SELECT 
        product_category,
        SUM(total_amount) AS total_product_sales
    FROM flourmills_sales
    GROUP BY product_category, product_name
),
ranked_products AS (
    SELECT product_category, total_product_sales,
        RANK() OVER (
            PARTITION BY product_category 
            ORDER BY total_product_sales DESC
        ) AS category_rank
    FROM product_sales
)
SELECT 
    product_category, total_product_sales, category_rank
FROM ranked_products
WHERE category_rank <= 3
ORDER BY product_category ASC, category_rank ASC;