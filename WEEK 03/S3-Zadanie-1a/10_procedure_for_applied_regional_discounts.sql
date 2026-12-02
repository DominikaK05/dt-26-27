-- 10_procedure_for_applied_regional_discounts.sql

-- vytvoriť procedúru na hromadne zníženie hodnoty predaja všetkých objednávok zákazníkov z vybraného regiónu -> ktorá túto operáciu automatizuje
-- procedúru pomenovať: apply_regional_discount
-- procedúra musí prijimať dva vstupné parametre: region_name (názov regiónu, pre ktorý sa má zľava aplikovať), discount_rate (výška zľavy zapísaná ako desatinné číslo)
-- procedúra má: nájsť všetky objednávky zákazníkov patriacich do zadaného regiónu ; znížiť hodnotu sales podľa zadanej hodnoty zľavy ; po úspešnom vykonaní vypísať informačnú správu pomocou RAISE NOTICE, ktorá uvedie použitú zľavu a názov regiónu
-- pri výpočte novej hodnoty predaja použiť princíp: new_sales = sales × (1 - discount_rate)

CREATE OR REPLACE PROCEDURE apply_regional_discount(
    region_name VARCHAR,
    discount_rate DECIMAL
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE orders
    SET sales = sales * (1 - discount_rate)
    WHERE region = region_name;

    RAISE NOTICE 'Aplikovaná zľava % pre región %.', discount_rate, region_name;
END;
$$;

CALL apply_regional_discount('West', 0.10);