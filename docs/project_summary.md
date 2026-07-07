# Project Summary: SQL Sustainability Analysis

## Overview

This project analyzed a Global Career Accelerator case-study dataset modeled around Intel device repurposing. The goal was to evaluate how repurposed devices contributed to annual energy savings and CO2 emissions reductions, then recommend how the repurposing strategy could be improved.

The analysis used SQL to join device data with sustainability impact data, create device-age cohorts, and compare environmental impact by device type, age group, and region.

## Business Problem

Intel's repurposing program aims to reduce e-waste, lower energy consumption, and avoid emissions associated with manufacturing new devices. The key question was:

> Which devices and regions should be prioritized to maximize sustainability impact?

## Data Used

The analysis used two related tables:

| Table | Purpose |
|---|---|
| `intel.device_data` | Identifies each repurposed device, device type, and model year |
| `intel.impact_data` | Provides annual energy savings, CO2 savings, recycling rate, usage purpose, and region |

The tables were joined on `device_id`.

## Methods

The SQL analysis included:

- Joining device and impact records with a `LEFT JOIN`
- Creating a calculated `device_age` field
- Bucketing devices into newer, mid-age, and older cohorts
- Aggregating total devices, average energy savings, and CO2 savings
- Segmenting impact by device type, device age bucket, and region
- Using window functions to calculate each device type's share of regional energy and CO2 savings

## Key Results

| Metric | Result |
|---|---:|
| Total devices repurposed | 601,740 |
| Average annual energy savings per device | 25.74 kWh |
| Total annual CO2 savings | 6,768 tons |

The program produced meaningful total environmental savings because of the large number of devices repurposed.

## Main Insights

Laptops produced the largest share of total savings because they were repurposed at much higher volume than desktops. While average savings per device were similar between the two categories, laptop volume made them the larger contributor overall.

Older devices were repurposed less frequently but generated higher average energy savings per device. This creates a tradeoff between scale and per-device impact: newer devices are easier to repurpose at high volume, while older devices may offer stronger environmental returns when they can be refurbished effectively.

Regional CO2 savings varied more than energy savings. Asia showed the highest CO2 savings per device, likely because regional electricity generation is more carbon-intensive than in Europe or North America.

## Recommendation

Intel should continue repurposing newer devices at scale while increasing targeted refurbishment of older devices when practical. This would preserve the volume benefits of the current program while improving average environmental impact per device.

Intel should also prioritize high-impact regions where repurposing creates larger CO2 reductions. Based on the case-study results, Asia should be a priority region because it produced the highest average CO2 savings per device.

## Future Improvement

If cost data becomes available, the analysis should add cost-effectiveness metrics such as:

- kWh saved per dollar
- Tons of CO2 saved per dollar
- Total cost by device type and region

Adding cost data would help balance sustainability goals with operational budget constraints.

## Skills Demonstrated

- SQL data analysis
- Data joining and preparation
- Feature engineering
- Aggregation and segmentation
- Window functions
- Sustainability impact analysis
- Data-driven recommendation writing
