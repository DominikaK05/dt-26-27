-- 03_transactions_of_most_sold_categories.sql

-- určiť, ktorá produktová kategória dosiahla najvyšší celkový predaj, a následne zobraziť všetky transakcie, ktoré do tejto kategórie patria
-- riešiť pomocou vnoreného dotazu v časti WHERE
-- vnútorný dotaz musí: zoskupiť transakcie podľa produktovej kategórie ; vypočítať celkový predaj každej kategórie ; zoradiť kategórie podľa celkového predaja od najvyššieho ; vrátiť iba kategóriu s najvyšším celkovým predajom
-- vonkajší dotaz následne zobrazí všetky riadky, ktoré patria do tejto produktovej kategórie
-- zoradiť výsledok podľa sales_id vzostupne

SELECT *
FROM flourmills_sales
WHERE product_category = (
    SELECT product_category
    FROM flourmills_sales
    GROUP BY product_category
    ORDER BY SUM(total_amount) DESC
    LIMIT 1
)
ORDER BY sales_id ASC;