/*
SQL Sustainability Analysis
Global Career Accelerator case-study dataset modeled around Intel device repurposing.

Tables:
  - intel.device_data
  - intel.impact_data

Primary join key:
  - device_id
*/

-- 1. Join device and impact data.
SELECT
    d.*,
    i.*
FROM
    intel.device_data AS d
    LEFT JOIN intel.impact_data AS i
        ON d.device_id = i.device_id;


-- 2. Add device age.
SELECT
    d.*,
    i.*,
    2024 - d.model_year AS device_age
FROM
    intel.device_data AS d
    LEFT JOIN intel.impact_data AS i
        ON d.device_id = i.device_id;


-- 3. Add device age bucket.
SELECT
    d.*,
    i.*,
    2024 - d.model_year AS device_age,
    CASE
        WHEN 2024 - d.model_year <= 3 THEN 'newer'
        WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
        ELSE 'older'
    END AS device_age_bucket
FROM
    intel.device_data AS d
    LEFT JOIN intel.impact_data AS i
        ON d.device_id = i.device_id;


-- 4. Overall program impact.
WITH joined_data AS (
    SELECT
        d.*,
        i.*,
        2024 - d.model_year AS device_age,
        CASE
            WHEN 2024 - d.model_year <= 3 THEN 'newer'
            WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
            ELSE 'older'
        END AS device_age_bucket
    FROM
        intel.device_data AS d
        LEFT JOIN intel.impact_data AS i
            ON d.device_id = i.device_id
)
SELECT
    COUNT(*) AS total_devices_repurposed,
    ROUND(AVG(device_age), 2) AS avg_device_age_2024,
    ROUND(AVG(energy_savings_yr), 2) AS avg_annual_energy_savings_kwh,
    ROUND(SUM(co2_saved_kg_yr) / 1000.0, 2) AS total_co2_saved_tons
FROM
    joined_data;


-- 5. Impact by device type.
WITH joined_data AS (
    SELECT
        d.*,
        i.*,
        2024 - d.model_year AS device_age,
        CASE
            WHEN 2024 - d.model_year <= 3 THEN 'newer'
            WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
            ELSE 'older'
        END AS device_age_bucket
    FROM
        intel.device_data AS d
        LEFT JOIN intel.impact_data AS i
            ON d.device_id = i.device_id
)
SELECT
    device_type,
    COUNT(*) AS total_devices_repurposed,
    ROUND(AVG(energy_savings_yr), 2) AS avg_annual_energy_savings_kwh,
    ROUND(AVG(co2_saved_kg_yr) / 1000.0, 4) AS avg_co2_saved_tons
FROM
    joined_data
GROUP BY
    device_type
ORDER BY
    device_type;


-- 6. Impact by device age bucket.
WITH joined_data AS (
    SELECT
        d.*,
        i.*,
        2024 - d.model_year AS device_age,
        CASE
            WHEN 2024 - d.model_year <= 3 THEN 'newer'
            WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
            ELSE 'older'
        END AS device_age_bucket
    FROM
        intel.device_data AS d
        LEFT JOIN intel.impact_data AS i
            ON d.device_id = i.device_id
)
SELECT
    device_age_bucket,
    COUNT(*) AS total_devices_repurposed,
    ROUND(AVG(energy_savings_yr), 2) AS avg_annual_energy_savings_kwh,
    ROUND(AVG(co2_saved_kg_yr) / 1000.0, 4) AS avg_co2_saved_tons
FROM
    joined_data
GROUP BY
    device_age_bucket
ORDER BY
    CASE device_age_bucket
        WHEN 'newer' THEN 1
        WHEN 'mid-age' THEN 2
        WHEN 'older' THEN 3
    END;


-- 7. Impact by region.
WITH joined_data AS (
    SELECT
        d.*,
        i.*,
        2024 - d.model_year AS device_age,
        CASE
            WHEN 2024 - d.model_year <= 3 THEN 'newer'
            WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
            ELSE 'older'
        END AS device_age_bucket
    FROM
        intel.device_data AS d
        LEFT JOIN intel.impact_data AS i
            ON d.device_id = i.device_id
)
SELECT
    region,
    COUNT(*) AS total_devices_repurposed,
    ROUND(AVG(energy_savings_yr), 2) AS avg_annual_energy_savings_kwh,
    ROUND(AVG(co2_saved_kg_yr) / 1000.0, 4) AS avg_co2_saved_tons
FROM
    joined_data
GROUP BY
    region
ORDER BY
    region;


-- 8. Regional contribution by device type.
WITH joined_data AS (
    SELECT
        d.*,
        i.*,
        2024 - d.model_year AS device_age,
        CASE
            WHEN 2024 - d.model_year <= 3 THEN 'newer'
            WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
            ELSE 'older'
        END AS device_age_bucket
    FROM
        intel.device_data AS d
        LEFT JOIN intel.impact_data AS i
            ON d.device_id = i.device_id
),
device_type_totals AS (
    SELECT
        region,
        device_type,
        COUNT(*) AS total_devices_repurposed,
        AVG(energy_savings_yr) AS avg_annual_energy_savings_kwh,
        AVG(co2_saved_kg_yr) / 1000.0 AS avg_co2_saved_tons,
        SUM(energy_savings_yr) AS total_energy_savings_kwh,
        SUM(co2_saved_kg_yr) / 1000.0 AS total_co2_saved_tons
    FROM
        joined_data
    GROUP BY
        region,
        device_type
)
SELECT
    region,
    device_type,
    total_devices_repurposed,
    ROUND(avg_annual_energy_savings_kwh, 2) AS avg_annual_energy_savings_kwh,
    ROUND(avg_co2_saved_tons, 4) AS avg_co2_saved_tons,
    ROUND(
        total_energy_savings_kwh
        / SUM(total_energy_savings_kwh) OVER (PARTITION BY region)
        * 100,
        2
    ) AS pct_region_energy_savings,
    ROUND(
        total_co2_saved_tons
        / SUM(total_co2_saved_tons) OVER (PARTITION BY region)
        * 100,
        2
    ) AS pct_region_co2_savings
FROM
    device_type_totals
ORDER BY
    region,
    device_type;


/*
9. Optional cost-effectiveness extension.

The original case-study dataset does not include repurpose_cost. If a future dataset adds
that field, this template can be used to compare sustainability impact per dollar.

WITH joined_data AS (
    SELECT
        d.*,
        i.*,
        2024 - d.model_year AS device_age,
        CASE
            WHEN 2024 - d.model_year <= 3 THEN 'newer'
            WHEN 2024 - d.model_year BETWEEN 4 AND 6 THEN 'mid-age'
            ELSE 'older'
        END AS device_age_bucket
    FROM
        intel.device_data AS d
        LEFT JOIN intel.impact_data AS i
            ON d.device_id = i.device_id
)
SELECT
    region,
    device_type,
    COUNT(*) AS total_devices_repurposed,
    ROUND(AVG(repurpose_cost), 2) AS avg_cost_per_device,
    ROUND(SUM(energy_savings_yr) / SUM(repurpose_cost), 2) AS kwh_saved_per_dollar,
    ROUND(
        (SUM(co2_saved_kg_yr) / 1000.0) / SUM(repurpose_cost),
        6
    ) AS tons_co2_saved_per_dollar
FROM
    joined_data
GROUP BY
    region,
    device_type
ORDER BY
    tons_co2_saved_per_dollar DESC;
*/
