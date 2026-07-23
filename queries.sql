USE ev_database;

SELECT *
FROM ev_vehicles
WHERE manufacture_date > '2024-01-01';

SELECT
    company_name,
    AVG(range_km) AS avg_range_km
FROM ev_vehicles
GROUP BY company_name
ORDER BY avg_range_km DESC;

SELECT *
FROM ev_vehicles
WHERE warranty_years = 0;

SELECT *
FROM ev_vehicles
WHERE battery_chemistry = 'LFP'
  AND price_usd < 50000
  AND region_sold IN ('India', 'Asia Pacific');

SELECT
    company_name,
    model_name,
    price_usd,
    battery_capacity_kwh,
    range_km,
    ROUND(price_usd / battery_capacity_kwh, 2) AS price_per_kwh,
    ROUND(price_usd / range_km, 2) AS price_per_km_range
FROM ev_vehicles
WHERE battery_capacity_kwh > 0
  AND range_km > 0
ORDER BY price_per_km_range ASC
LIMIT 5;
