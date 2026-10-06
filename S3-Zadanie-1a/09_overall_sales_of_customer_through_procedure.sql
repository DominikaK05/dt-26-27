-- 09_overall_sales_of_customer_through_procedure.sql

-- vytvoriť uloženú procedúru, ktorá vykoná operáciu na "zistenie celkovej hodnoty predaja konkrétného zákazníka" na základe zadaného identifikátora zákazníka
-- vytvoriť procedúru s názvom get_customer_sales
-- procedúra má: prijimať vstupný parameter identifikátor zákazníka, vypočítať súčet všetkých jeho prejavov zo stĺpca sales, uložiť vypočítanú hodnotu do lokálnej premennej, vypísať identifikátor zákazníka a jeho celkový predaj pomocou RAISE NOTICE
-- pri vytváraní procedúry použiť jazyk PL/pgSQL -> procedúru navrhnúť tak, aby bolo možné rovnaký kód použiť pre ľubovoľného zákazníka iba zmenou hodnoty vstupného parametra

CREATE OR REPLACE PROCEDURE get_customer_sales(p_customer_id VARCHAR)
LANGUAGE plpgsql
AS $$
DECLARE
    total_sales NUMERIC;
BEGIN
    SELECT SUM(sales)
    INTO total_sales
    FROM orders
    WHERE customer_id = p_customer_id;

    RAISE NOTICE '% %', p_customer_id, total_sales;
END;
$$;

--testovanie procedúry: 

CALL get_customer_sales('C001');

-- NOTICE:  C001 <NULL> 