-- 05_simplyfying_query.sql

-- SQL dotaz má vypočítať, aký percentuálny podiel z celkového predaja svojej kategórie predstavuje každý produkt

/* 
SELECT 
    p.category,
    p.product_name,
    SUM(o.sales) AS product_sales
    SUM(SUM(o.sales)) OVER (PARTITION BY p.category) AS category_total,
    ROUND(
        SUM(o.sales) * 100.0 /
        SUM(SUM(o.sales)) OVER (PARTITION BY p.category),
        2
    ) AS pct_of_category
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category, p.product_name;
*/

/* 
Vašou úlohou je tento dotaz najskôr opraviť a potom prepísať do prehľadnejšej podoby.
Pri riešení postupujte v dvoch krokoch:
1) Najskôr vypočítajte predaj jednotlivých produktov.
Vytvorte medzivýsledok, v ktorom bude pre každý produkt dostupná jeho kategória, názov produktu a celkový predaj product_sales.
2) Až nad týmto medzivýsledkom použite window function.
Pre každý produkt vypočítajte celkový predaj jeho kategórie pomocou SUM(product_sales) OVER (PARTITION BY category) a následne vypočítajte percentuálny podiel produktu na tejto hodnote.
*/
-- výsledný dotaz má obsahovať: kategóriu produktu, názov produktu, celkový predaj produktu, celkový predaj celej kategórie, percentuálny podiel produktu na predaji kategórie zaokrúhlený na dve desatinné miesta

WITH product_summary AS (
    SELECT p.category, p.product_name, SUM(o.sales) AS product_sales
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY p.category, p.product_name
)
SELECT category, product_name, product_sales, SUM(product_sales) OVER (PARTITION BY category) AS category_total,
    ROUND(product_sales * 100.0 / SUM(product_sales) OVER (PARTITION BY category), 2) AS pct_of_category
FROM product_summary;