-- 03_view_for_analysts.sql

-- vytvoriť databázový pohľad analyst_orders nad databázou superstore, ktorý bude analytikom poskytovať údaje o objednávkach, ale nebude obsahovať informáciu o zisku
-- pohľad vytvoriť nad tabuľkou orders
-- vo výsledku pohľadu sprístupniť iba následujúce stĺpce: order_id, customer_id, product_id,sales, quantity, discount
-- stĺpec profit sa vo vytvorenom pohľade nesmie nachádzať

CREATE VIEW analyst_orders AS
SELECT order_id, customer_id, product_id, sales, quantity, discount
FROM orders;

-- overenie obsahu pohľadu:

SELECT *
FROM analyst_orders;