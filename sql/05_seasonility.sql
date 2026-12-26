WITH weekly AS (
    SELECT year, week,
           SUM(weight_tonnes)                                     AS tonnes,
           SUM(weight_tonnes * price_nok_kg) / SUM(weight_tonnes) AS price
    FROM salmon_exports
    WHERE year < 2026
    GROUP BY year, week
),
indexed AS (
    SELECT year, week,
           price  / AVG(price)  OVER (PARTITION BY year) AS price_idx,
           tonnes / AVG(tonnes) OVER (PARTITION BY year) AS volume_idx
    FROM weekly
)
SELECT week,
       ROUND(AVG(price_idx), 3)  AS price_seasonality_index,
       ROUND(AVG(volume_idx), 3) AS volume_seasonality_index,
       COUNT(*)                  AS years_of_data
FROM indexed
GROUP BY week
ORDER BY week;