-- 04_index_for_search_of_orders.sql

-- vytvoriť index nad stĺpcom customer_id v tabuľke orders v databáze superstore
-- cieľom je pripraviť databázu na efektívnejšie vyhľadávanie objednávok konkrétneho zákazníka
-- index pomenovať: idx_orders_customers_id
-- po vytvorení indexu zobraziť všetky objednávky zákazníka s identifikátorom C001

CREATE INDEX idx_orders_customer_id
ON orders(customer_id);

-- overenie obsahu pohľadu/ zodpovedanie ulohy:

SELECT *
FROM orders
WHERE customer_id = 'C001';