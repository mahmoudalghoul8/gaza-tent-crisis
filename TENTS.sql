-- ===== الأسعار (1_shelter_prices) =====

SELECT * FROM tents.`1_shelter_prices`;

SELECT * FROM tents.`1_shelter_prices` WHERE Geography = 'Gaza';

SELECT * FROM tents.`1_shelter_prices` WHERE Item LIKE '%tarpaulin%';


SELECT a.Item, a.Geography, a.`Value (number)` AS feb, b.`Value (number)` AS jun
FROM tents.`1_shelter_prices` a JOIN tents.`1_shelter_prices` b
ON a.Item = b.Item AND a.Geography = b.Geography
WHERE a.Period LIKE '%Feb%' AND b.Period LIKE '%Jun%';









SELECT Item, Geography, Period, `Value (number)`, Currency FROM tents.`1_shelter_prices`
ORDER BY REPLACE(`Value (number)`, ',', '') + 0 DESC LIMIT 10;



SELECT a.Item, a.Geography, a.`Value (number)` AS feb, b.`Value (number)` AS jun,
ROUND((REPLACE(b.`Value (number)`, ',', '') / REPLACE(a.`Value (number)`, ',', '') - 1) * 100) AS pct
FROM tents.`1_shelter_prices` a JOIN tents.`1_shelter_prices` b
ON a.Item = b.Item AND a.Geography = b.Geography
WHERE a.Period LIKE '%Feb%' AND b.Period LIKE '%Jun%'
ORDER BY pct DESC;



SELECT a.Item,
ROUND(AVG(REPLACE(a.`Value (number)`, ',', '')), 1) AS avg_feb,
ROUND(AVG(REPLACE(b.`Value (number)`, ',', '')), 1) AS avg_jun,
ROUND((AVG(REPLACE(b.`Value (number)`, ',', '')) / AVG(REPLACE(a.`Value (number)`, ',', '')) - 1) * 100) AS pct
FROM tents.`1_shelter_prices` a JOIN tents.`1_shelter_prices` b
ON a.Item = b.Item AND a.Geography = b.Geography
WHERE a.Period LIKE '%Feb%' AND b.Period LIKE '%Jun%'
GROUP BY a.Item ORDER BY pct DESC;











=======العواصف=======

SELECT LEFT(`Date / period (as stated)`, 4) AS year,
COUNT(*) AS rows_count, COUNT(DISTINCT Event) AS events, COUNT(DISTINCT Source) AS sources
FROM tents.`2_storm_events`
GROUP BY year ORDER BY year DESC;




SELECT `Date / period (as stated)` AS date_stated, Event, Metric,
COALESCE(`Value (number)`, `Value (text, when not a single number)`) AS value, Unit, Geography
FROM tents.`2_storm_events`
WHERE `Date / period (as stated)` LIKE '2026%'
ORDER BY date_stated DESC;




SELECT `Date / period (as stated)` AS date_stated, Event, Metric,
COALESCE(`Value (number)`, `Value (text, when not a single number)`) AS value, Unit, Geography
FROM tents.`2_storm_events`
WHERE `Date / period (as stated)` LIKE '2025%'
ORDER BY date_stated DESC;



SELECT Metric, Unit,
SUM(`Date / period (as stated)` LIKE '2026%') AS rows_2026,
SUM(`Date / period (as stated)` LIKE '2025%') AS rows_2025
FROM tents.`2_storm_events`
GROUP BY Metric, Unit
ORDER BY rows_2026 DESC, rows_2025 DESC;






SELECT LEFT(`Date / period (as stated)`, 7) AS month,
MAX(CASE WHEN Unit LIKE 'households%' THEN REPLACE(`Value (number)`, ',', '') + 0 END) AS max_households_hit,
MAX(CASE WHEN Unit LIKE 'shelters%' OR Unit LIKE 'tents%' THEN REPLACE(`Value (number)`, ',', '') + 0 END) AS max_shelters_tents_hit,
SUM(CASE WHEN Unit LIKE 'death%' THEN REPLACE(`Value (number)`, ',', '') + 0 END) AS deaths_recorded
FROM tents.`2_storm_events`
WHERE Event LIKE '%storm%' OR Event LIKE '%rain%' OR Event LIKE '%Hypothermia%' OR Event LIKE '%wind%'
GROUP BY month HAVING month LIKE '20%'
ORDER BY month DESC;





SELECT `Date / period (as stated)` AS date_stated, Metric,
COALESCE(`Value (number)`, `Value (text, when not a single number)`) AS value, Unit, Source
FROM tents.`2_storm_events`
WHERE Metric LIKE '%tent%' OR Metric LIKE '%stock%' OR Event LIKE '%stock%' OR Event LIKE '%Tent quality%'
ORDER BY date_stated DESC;



SELECT `Date / period (as stated)` AS date_stated, Event, Metric,
COALESCE(`Value (number)`, `Value (text, when not a single number)`) AS value, Unit, Source
FROM tents.`2_storm_events`
WHERE Unit LIKE '%death%' OR Event LIKE '%Hypothermia%' OR Metric LIKE '%died%' OR Metric LIKE '%killed%'
ORDER BY date_stated DESC;




SELECT Source, COUNT(*) AS rows_count, MIN(`Date / period (as stated)`) AS first_date, MAX(`Date / period (as stated)`) AS last_date
FROM tents.`2_storm_events`
GROUP BY Source
ORDER BY rows_count DESC;












