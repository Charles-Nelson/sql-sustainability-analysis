# SQL Sustainability Analysis

## Project Overview

This project analyzes a Global Career Accelerator case-study dataset modeled around Intel device repurposing activity. The goal was to evaluate how repurposed devices contributed to energy savings and CO2 reductions, then identify which device categories and regions offered the greatest sustainability impact.

The analysis joins device-level records with impact records, creates device-age cohorts, and groups results by device type, age bucket, and region. The final recommendation focuses on balancing high-volume repurposing with higher-impact device and regional priorities.

> Note: This dataset was created for the Global Career Accelerator and is intended to reflect the structure of real sustainability data while protecting proprietary information. Findings should be treated as hypothetical and illustrative.

## Business Question

How can Intel improve its device repurposing strategy to maximize annual energy savings and CO2 emissions reductions?

## Tools Used

- SQL
- Common table expressions (CTEs)
- Joins
- CASE statements
- Aggregate functions
- Window functions

## Dataset

The project uses two tables:

| Table | Description |
|---|---|
| `intel.device_data` | Device-level information, including device ID, device type, and model year |
| `intel.impact_data` | Repurposing impact information, including usage purpose, energy savings, CO2 savings, recycling rate, and region |

The two tables are joined on `device_id`.

## Analysis Approach

1. Joined device records with impact records to create a complete analysis table.
2. Engineered a `device_age` field using the model year.
3. Created device age buckets: newer, mid-age, and older.
4. Calculated total devices repurposed, average annual energy savings, and total CO2 savings.
5. Compared results by device type, device age bucket, and region.
6. Used window functions to calculate each device type's share of regional energy and CO2 savings.

## Key Findings

- Intel repurposed 601,740 devices in the 2024 case-study dataset.
- Each repurposed device saved an average of 25.74 kWh per year.
- The full program saved approximately 6,768 tons of CO2 in one year.
- Laptops contributed the largest share of total savings because they were repurposed at much higher volume than desktops.
- Older devices were repurposed less often but produced higher average energy savings per device.
- Regional CO2 savings varied significantly, likely due to differences in electricity generation and carbon intensity.
- Asia showed the highest CO2 savings per device, making it a strong target region for high-impact repurposing.

## Recommendation

Intel should continue repurposing newer devices at scale while increasing targeted refurbishment of older devices where practical. Older devices produced greater average energy and CO2 savings per device, so expanding their share of the program could increase environmental impact without requiring a proportional increase in total devices processed.

Intel should also prioritize high-impact regions where repurposing produces greater CO2 reductions, especially regions with more carbon-intensive electricity grids. This approach balances operational scale with higher per-device sustainability impact.

## Repository Structure

```text
sql-sustainability-analysis/
|-- README.md
|-- queries/
|   `-- intel_sustainability_analysis.sql
`-- results/
    `-- key_findings.md
```

## Skills Demonstrated

- SQL joins across related datasets
- Data preparation and feature engineering
- Aggregation and segmentation
- Sustainability impact analysis
- Business recommendation development
- Translating data findings into actionable strategy