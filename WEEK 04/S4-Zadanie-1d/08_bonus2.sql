-- 08_bonus2.sql

-- celkové zadanie na spodu kódu v komentári

WITH first_purchases AS (
    SELECT customer_id, DATE_TRUNC('month', MIN(order_date)) AS first_month
    FROM orders
    GROUP BY customer_id
)
SELECT COUNT(DISTINCT f.customer_id) AS returning_customers_count
FROM first_purchases f
JOIN orders o ON f.customer_id = o.customer_id
WHERE f.first_month = '2024-06-01'
  AND DATE_TRUNC('month', o.order_date) > f.first_month;

/*
V tejto úlohe budete analyzovať správanie zákazníkov podľa dátumu ich prvého nákupu.

Vašou úlohou je zistiť, koľko zákazníkov uskutočnilo svoj úplne prvý nákup v júni 2024 a následne vytvorilo aspoň jednu ďalšiu objednávku v niektorom z neskorších mesiacov.

Riešenie si rozdeľte na dva logické kroky.

1.) Určte prvý mesiac nákupu každého zákazníka.
Pre každého zákazníka nájdite najskorší dátum objednávky pomocou MIN() a následne ho pomocou DATE_TRUNC() upravte na úroveň mesiaca.

Výsledkom tohto kroku by mal byť pre každého zákazníka jeden riadok obsahujúci:
- identifikátor zákazníka,
- mesiac jeho prvého nákupu.

2.) Overte, či sa zákazník po svojom prvom nákupe ešte vrátil.
Zo zákazníkov, ktorých prvý nákup pripadol na 2024-06-01, ponechajte iba tých, ktorí majú v tabuľke orders ešte aspoň jednu objednávku z neskoršieho mesiaca.

💡 Pomôcka: Na overenie existencie neskoršej objednávky môžete použiť operátor EXISTS. Nemusíte zisťovať počet všetkých ďalších objednávok – stačí overiť, či existuje aspoň jedna.

Výsledkom má byť jedna číselná hodnota – počet zákazníkov, ktorí spĺňajú obe podmienky:
- ich prvý nákup bol v júni 2024,
- neskôr uskutočnili aspoň jednu ďalšiu objednávku.
*/