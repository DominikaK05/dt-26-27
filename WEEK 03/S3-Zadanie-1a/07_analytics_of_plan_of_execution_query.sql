-- 07_analytics_of_plan_of_execution_query.sql

-- pomocou príkazu EXPLAIN ANALYZE analyzovať spôsob, akým PostgreSQL vykonáva dotaz na vyhľadávanie objednávaok konkrétneho zákazníka
-- výsledkom nebude samotný obsah tabuľky, ale plán vykonania dotazu
-- PostgreSQL v ňom zobrazí, aký spôsob prístupu k dátam zvolil, aké podmienky aplikoval a aký bol skutočný čas vykonania
-- pri analýze plánu si všimnúť najmä: Seq Scan alebo Index Scan, podmienku uvedenú pri Filter, počet riadkov odstránených filtrom, Planning Time, Execution Time

EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 'C001';