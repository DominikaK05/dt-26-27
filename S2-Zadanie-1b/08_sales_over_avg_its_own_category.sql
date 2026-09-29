-- 08_sales_over_avg_its_own_category.sql

-- SQL dotaz, ktorý nájde transakcie, ktorých hodnota predaja je vyššia ako priemerná hodnota predaja v rovnakej produktovej kategorii
-- nepracovať s jedným priemerom vypočítaným zo všetkých transakcii -> pre každú transakciu usí byť porovnávacia hodnota určená podľa produktovej kategorie aktuálneho riadku
-- do výsledku zobraziť: názov produktu , produktovú kategóriu , hodnotu transakcie
-- použiť korelovaný vnorený dotaz tak, aby vnútorný dotaz vypočítal priemernú hodnotu transakcii iba pre kategoriu, do ktorej patrí aktuálny riadok vonkajšieho dotazu

SELECT product_name,
       product_category,
       total_amount
FROM flourmills_sales db1
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM flourmills_sales db2
    WHERE db2.product_category = db1.product_category
);

-- odpoveď v Moodle by mala byť 4034 no to hádže ako zle pritom som to kontrolovala viac-krát vždy rovnaké číslo :(