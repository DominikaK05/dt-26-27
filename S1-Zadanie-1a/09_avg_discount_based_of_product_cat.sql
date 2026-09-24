-- 09_avg_discount_based_of_product_cat.sql

-- SQL dotaz, ktorý zístí, aká priemerná zľava pola poskytnutá pri predaji produktov v jednotlivých kategóriach
-- na získanie výsledku treba prepojiť informácie o produktoch s údajmi o objednávkach
-- výsledok musí obsahovať kategóriu produktu, priemernú hodnotu zľavy pre danú kategóriu
-- každá kategória sa má nachádzať vo výsledku iba raz

SELECT p.category, AVG(o.discount) AS avg_discount
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;