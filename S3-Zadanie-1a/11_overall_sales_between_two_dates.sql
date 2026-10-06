-- 11_overall_sales_between_two_dates.sql

-- vytvoriť uloženú procedúru, ktorá umožní zistiť celkovú hodnotu predaja za ľubovoľné časové obdobie bez potreby opakovane zapisovať celý agregačný SQL dotaz
-- procedúru pomenovať: get_sales_between
-- procedúra musí prijímať dva vstupné parametre: start_date (dátum začiatku sledovaného obdobia), end_date (dátum konca sledovaného obdobia)
-- procedúra má: vybrať objednávky, ktorých dátum sa nachádza medzi zadanými hodnotami start_date a end_date ; vypočítať súčet stĺpca sales pre vybrané obdobie ; uložiť výsledok do lokálnej premennej ; vypísať začiatok obdobia, koniec obdobia a vypočítanú hodnotu pomocou RAISE NOTICE
-- procedúru následne otestovať pre obdobie od 2024-01-01 do 2024-03-31

CREATE OR REPLACE PROCEDURE get_sales_between(
    start_date DATE,
    end_date DATE
)
LANGUAGE plpgsql
AS $$
DECLARE
    total_sales DECIMAL(10, 2);
BEGIN
    SELECT SUM(sales)
    INTO total_sales
    FROM orders
    WHERE order_date BETWEEN start_date AND end_date;

    RAISE NOTICE 'Obdobie od % do %: celkový predaj = %', start_date, end_date, COALESCE(total_sales, 0);
END;
$$;


CALL get_sales_between('2024-01-01', '2024-03-31');