-- 07_bonus.sql

-- celkové zadanie na spodu kódu v komentári

WITH monthly_sales AS (
    SELECT DATE_TRUNC('month', order_date) AS month, SUM(sales) AS monthly_sales
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
),
prev_sales AS (
    SELECT month, monthly_sales, LAG(monthly_sales) OVER (ORDER BY month) AS prev_month_sales
    FROM monthly_sales
)
SELECT month, monthly_sales, prev_month_sales, (monthly_sales - prev_month_sales) AS sales_change,
    ROUND(((monthly_sales - prev_month_sales) / prev_month_sales) * 100.0, 2) AS growth_percentage
FROM prev_sales
ORDER BY month ASC;

/*
V tejto úlohe budete analyzovať, ako sa predaj menil medzi jednotlivými mesiacmi. Nestačí teda zistiť iba celkový predaj za každý mesiac – každý mesiac potrebujete zároveň porovnať s hodnotou, ktorá mu bezprostredne predchádzala.

Výsledkom má byť pre každý mesiac informácia o tom:
- aký bol celkový predaj v aktuálnom mesiaci,
- aký bol predaj v predchádzajúcom mesiaci,
- o akú hodnotu sa predaj zvýšil alebo znížil,
- akú percentuálnu zmenu tento rozdiel predstavuje.

1.) Najskôr vytvorte mesačný prehľad predaja.
Zdrojová tabuľka obsahuje jednotlivé objednávky, preto najskôr potrebujete previesť detailné záznamy na úroveň mesiacov. Dátum objednávky zoskupte podľa mesiaca a pomocou SUM() vypočítajte celkový predaj za každý mesiac.

Po tomto kroku by mal medzivýsledok obsahovať jeden riadok pre každý mesiac, napríklad:
month        monthly_sales
2024-01-01   ...
2024-02-01   ...
2024-03-01   ...
...

2.) Ku každému mesiacu doplňte predaj predchádzajúceho mesiaca.
Na to použite window function LAG(). Funkcia umožňuje aktuálnemu riadku pristúpiť k hodnote z predchádzajúceho riadku bez potreby spájať tabuľku samu so sebou.

Keďže potrebujete porovnávať po sebe idúce mesiace, musí byť poradie vo window function definované chronologicky:
LAG(monthly_sales) OVER (ORDER BY month)
Takto bude mať napríklad marcový riadok k dispozícii februárový predaj ako hodnotu prev_month_sales.

3.) Vypočítajte absolútnu zmenu predaja.
Absolútna zmena vyjadruje, o koľko jednotiek sa predaj zmenil oproti predchádzajúcemu mesiacu:

monthly_sales - prev_month_sales

Výsledok interpretujte nasledovne:
- kladná hodnota znamená, že predaj sa zvýšil,
- záporná hodnota znamená, že predaj sa znížil,
- hodnota 0 reprezentuje, že predaj zostal rovnaký.

4.) Vypočítajte percentuálnu zmenu.
Samotný rozdiel ešte nehovorí, aký veľký bol rast vzhľadom na pôvodnú hodnotu. Preto vypočítajte aj percentuálnu zmenu voči predchádzajúcemu mesiacu:

((monthly_sales - prev_month_sales)
 / prev_month_sales) * 100

Percentuálnu hodnotu zaokrúhlite na dve desatinné miesta.

💡 Odporúčanie: Nesnažte sa celý výpočet zapísať do jedného výrazu. Najskôr si pripravte mesačné predaje, následne v ďalšom kroku pomocou LAG() pridajte predaj predchádzajúceho mesiaca a až potom vypočítajte rozdiel a percentuálnu zmenu. Na oddelenie jednotlivých krokov môžete použiť CTE alebo vnorený dotaz.

Vo výsledku zobrazte nasledujúce stĺpce:

- month – mesiac,
- monthly_sales – predaj v aktuálnom mesiaci,
- prev_month_sales – predaj v predchádzajúcom mesiaci,
- sales_change – absolútna zmena predaja,
- growth_percentage – percentuálna zmena predaja.

Výsledok zoraďte podľa mesiaca vzostupne.
*/