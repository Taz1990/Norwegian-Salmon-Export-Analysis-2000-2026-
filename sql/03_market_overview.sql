
-- Business question: How has Norway's salmon export market evolved 2000-2026?

SELECT year,
    COUNT(DISTINCT week) AS total_weeks,
    ROUND(SUM(weight_tonnes), 0) AS annual_volume_tonnes,
    ROUND(SUM(weight_tonnes * price_nok_kg) / SUM(weight_tonnes), 2) AS weighted_avg_price_nok_kg,
    ROUND(SUM(estimated_export_value_million), 1) AS annual_export_value_mnok
FROM salmon_exports
GROUP BY year
ORDER BY year;