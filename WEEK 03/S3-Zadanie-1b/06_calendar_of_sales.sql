-- 06_calendar_of_sales.sql

-- vytvoriť pomocou WITH RECURSIVE súvislý zoznam dátumov od najstaršieho po najnovší dátum predaja v tabuľke flourmills_sales
-- výsledok musí obsahovať každý kalendárny deň v danom období, vrátane dní, počas ktorých sa neuskutočnil žiadny predaj
-- riešenie rozdeliť na dva kroky: v prvom CTE určite najskorší a najneskorší dátum predaja, v rekurzívnom CTE vytvoriť postupnosť dátumov po jednom dni od počiatočného dátumu až po koncový dátum
-- v rekurzívnej časti vždy vytvoriť ďalší dátum pridaním jedného dňa k dátumu z predchádzajúceho kroku
-- výsledok zoradiť podľa dátumu vzostupne

WITH RECURSIVE date_bounds AS (
    SELECT 
        MIN(sales_date) AS min_date,
        MAX(sales_date) AS max_date
    FROM flourmills_sales
),
calendar AS (
    SELECT min_date AS calendar_date, max_date
    FROM date_bounds
    
    UNION ALL
    
    SELECT (calendar_date + 1)::date, max_date
    FROM calendar
    WHERE calendar_date < max_date
)
SELECT calendar_date
FROM calendar
ORDER BY calendar_date ASC;