SELECT year,
       product,
       COUNT(*)                                  AS weeks,
       ROUND(AVG(price_nok_kg), 2)               AS avg_weekly_price_nok_kg,
       ROUND(STDDEV(price_nok_kg), 2)            AS price_std_dev_nok_kg,
       MIN(price_nok_kg)                         AS lowest_weekly_price,
       MAX(price_nok_kg)                         AS highest_weekly_price
FROM salmon_exports
GROUP BY year, product
ORDER BY year, product;
