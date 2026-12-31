# Norwegian-Salmon-Export-Analysis-2000-2026

Analyze 26 years of Norwegian fresh and frozen farmed salmon export data to identify long-term trends in export volumes, price movements, price volatility and seasonality. Use SQL, Docker, Python and Power BI to evaluate export performance and generate data-driven insights to support commercial planning and decision-making.

## 1. Project at a glance

**Business question:** How has Norway's farmed-salmon export market evolved since 2000, how stable are export prices, how do fresh and frozen differ and when are prices seasonally strong or weak?

**This project answers four questions:**

- *1. Market development:* how have export volume, price, and value changed since 2000?

- *2. Price stability:* how volatile are weekly export prices, and has that changed over time?

- *3. Fresh vs frozen:* how do the two products differ in size, price, and price behaviour?

- *4. Seasonality:* are there recurring good and bad times of the year for prices and volumes?

**Data:** Weekly export weight and price per kg for fresh and frozen farmed salmon, 2000 to 2026

**Data Source:** Statistics Norway (SSB)

**Size:** 2,808 rows: 1,404 weeks x 2 products

**Tools:** PostgreSQL 16 (Docker), SQL window functions and CTEs, Python (pandas, matplotlib, seaborn), Power BI

**Deliverables:** 5 SQL scripts, an EDA notebook with 8 charts, a 3-page Power BI dashboard

The original SSB workbook is in wide format, with a pair of weight and price columns for each week.Using Python I reshaped it into the following analytical structure:

| Column                           | Description                                         |
| -------------------------------- | --------------------------------------------------- |
| `year`                           | Export reporting year                               |
| `week`                           | Reporting week number                               |
| `product`                        | `Fresh` or `Frozen`                                 |
| `weight_tonnes`                  | Weekly exported weight in tonnes                    |
| `price_nok_kg`                   | Reported weekly average export unit value in NOK/kg |
| `estimated_export_value_million` | Estimated export value in NOK million               |

## 2. Results at a glance:

- Between 2000 and 2026, export volume grew 3.8x, volume-weighted export price grew 2.5x, and estimated export value grew 9.4x (about 9,620 to 90,281 NOK million).

- Export value fell in only 5 of 25 year-on-year changes (2001, 2002, 2011, 2020, 2024).

- Prices rose in steps (around 2013, 2016, and 2022-2023) rather than gradually, with a series high of 92 and 58 NOK/kg in 2023.
- Weekly price variation within a year became much wider in recent years: the standard deviation of weekly fresh prices went from 0.70 NOK/kg (2002) to 17.20 NOK/kg (2024).

- Fresh salmon dominates exports and its share of volume has risen over time, while frozen has shrunk to a few percent.

- Fresh prices show a seasonal tendency: higher in spring and lower from late summer through autumn, strongest in recent years but not consistent every year.

- Dashboard totals were reconciled against SQL (volume, value, and weighted price match exactly).

![alt text](image.png) ![alt text](image-1.png) ![alt text](image-2.png)

## 3. Key definitions:

Measure Definition

Annual volume Sum of weekly weight (tonnes), fresh and frozen combined

Volume-weighted price SUM(weight x price) / SUM(weight), so heavy-volume weeks count
more than light ones
Estimated export value Weight (tonnes) x price (NOK/kg) / 1000, in NOK million

Price volatility Standard deviation of weekly prices within a year, by product

Seasonal price index A week's price divided by that year's average weekly price (1.00 = average),
averaged across years

**Data notes:**

- 53-week years: 2004, 2009, 2015, and 2020 contain 53 ISO weeks.
- 2026 is a partial year (48 weeks). It is shown where labelled and excluded from long-term growth comparisons.
- Prices are nominal NOK, not adjusted for inflation.

## 3. Repository structure:  

Norwegian-Salmon-Export-Analysis-2000-2026/    
├── data/  
│ ├── raw/  
| └── salmone export data.xlsx # original SSB download  
│ └── processed/  
│ └── salmon_export_clean.csv  
├── sql/  
│ ├── 01_create_table.sql  
│ ├── 02_quality_checks.sql   
│ ├── 03_market_overview.sql  
│ ├── 04_price_volatility.sql  
│ └── 05_seasonality.sql  
├── notebooks/  
│ └── 01_data_cleaning.ipynb  
| └── 02_eda_salmon.ipynb  
├── docs/  
│ └── data_quality_log.md  
| └── market_overview_log.md  
├── docker-compose.yaml # charts and dashboard screenshots used below  
├── requirements.txt  
└── README.md  

## 4. Method:

**Step 1. Load and validate (SQL)**

The cleaned CSV was loaded into PostgreSQL running in Docker. Five checks were run before any analysis:

- Rows per product 1,404 rows each, only two clean product names.
- Duplicates No repeated year, week, and product combinations.
- Nulls, zeros, negatives All weights and prices are valid.
- Weeks per year 52 weeks per year, 53 in 2004, 2009, 2015, and 2020, and 48 in 2026.
- Export value Stored value equals weight x price / 1000 (within rounding).

**Step 2. Analyse (SQL)**

Script Purpose
02_quality_check.sql Check for null,zero and negative values and primary key added on (year, week,  
 product)
03_market_overview.sql Annual volume, volume-weighted price and export value, plus weeks per year
04_price_analysis.sql Average, standard deviation, minimum and maximum of weekly price by year and
product
05_seasonality.sql Seasonal price and volume index by week of year (both products, 2000-2025),  
 using a CTE and a window function

**Step 3. Explore (Python)**

A notebook loads the cleaned data and produces:

- Summary statistics by product
- Price distribution histograms (2000-2026 and 2021-2026) for fresh and frozen
- Fresh-salmon seasonal heatmap (weekly price relative to the year's average)
- Stacked bar of fresh vs frozen share of export volume by year
- Boxplot of weekly fresh price by year

**Step 4. Communicate (Power BI)**

A 3-page dashboard: market overview, fresh vs frozen product performance and price trends and seasonality.

## 5. Limitations:

- **Market-level, not company-level:** The data covers Norwegian exports, not an individual company's transactions.
- **Estimated value, not profit:** `weight × average unit value` is an estimated export value, not audited revenue, margin or profit.
- **No destination or customer data:** The dataset cannot identify the most profitable countries, buyers or contracts.
- **No causal attribution:** Exchange rates, supply, global demand, biological conditions, freight and other influences are not considered here.
- **Nominal prices:** Long-run price comparisons are not adjusted for inflation.
- **Incomplete 2026:** The source extract stops at week 48.

## 6. Skills demonstrated:

**SQL:** schema design, data validation queries, aggregation, CTEs, window functions, volume-weighted metrics, index calculations.

**Python:** pandas data handling, exploratory analysis, seaborn and matplotlib visualisation.

**Power BI:** multi-page dashboard design, KPI cards, slicers, time-series and share charts.

**Docker:** used PostgreSQL in Docker for reproducible project structure.

**Analytical practice:** handling partial years, and clearly stating limitations and what the data cannot show.

## 7. Author and data credit:

Author: Taz Ahmed
Email: tazete90@gmail.com

Data: Statistics Norway (SSB), weekly exports of fish-farm bred salmon
