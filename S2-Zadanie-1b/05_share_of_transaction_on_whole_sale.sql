-- 05_share_of_transaction_on_whole_sale.sql

-- SQL dotaz, ktorý pri každej transakcii zobrazí: názov produktu ; hodnotu transakcie ; podiel hodnoty transakcie na celkovom predaji
-- celkový predaj sa nevypožičáva samostatne mimo hlavného dotazu -> získať ho pomocou vnoreného dotazu v časti SELECT a následne použiť vo výpočte podielu konkretnej transakcie (?)

SELECT 
    product_name,
    total_amount,
    total_amount / (SELECT SUM(total_amount) FROM flourmills_sales) AS amount_share
FROM flourmills_sales;