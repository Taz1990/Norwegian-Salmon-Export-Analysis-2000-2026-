
-- 1. Rows per product: expect 1404 each and only 2 clean product names
SELECT product, COUNT(*) AS n_rows, MIN(year) AS first_year, MAX(year) AS last_year
FROM salmon_exports
GROUP BY product;

-- 2. Duplicates: expect 0 rows
SELECT year, week, product, COUNT(*)
FROM salmon_exports
GROUP BY year, week, product
HAVING COUNT(*) > 1;

-- 3. Nulls, zeros, negatives: expect 0 rows
SELECT *
FROM salmon_exports
WHERE weight_tonnes IS NULL OR price_nok_kg IS NULL
   OR weight_tonnes <= 0 OR price_nok_kg <= 0;

-- 4. Weeks per year: expect 52 (53 in 2004, 2009, 2015, 2020) and 48 for 2026
SELECT year, COUNT(DISTINCT week) AS weeks_present
FROM salmon_exports
GROUP BY year
ORDER BY year;

-- 5. Stored export value matches weight x price / 1000: expect 0 rows
SELECT *
FROM salmon_exports
WHERE ABS(estimated_export_value_million - weight_tonnes * price_nok_kg / 1000) > 0.02;