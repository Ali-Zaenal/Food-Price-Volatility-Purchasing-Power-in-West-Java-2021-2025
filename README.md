# Food Price Volatility & Purchasing Power in West Java (2021–2025)

## 📌 Project Overview

Food prices can change significantly over time, affecting how much people can afford with their income. This project explores commodity price movements and regional minimum wages across nine cities and regencies in West Java, Indonesia, from 2021 to 2025.

The analysis focuses on six essential food commodities: beef, rice, chicken, egg, cooking oil, and large red chili.

Rather than looking at price movements alone, I also compare commodity prices with regional minimum wages to understand how purchasing power changes over time.

The project covers four main areas:

1. Annual commodity price volatility
2. Monthly commodity price changes (Month-over-Month)
3. Purchasing power and expenditure-to-income ratio
4. Regional minimum wage growth (Year-over-Year)

## Objectives

- Identify which food commodities experience the highest price volatility.
- Analyze monthly price increases and decreases across cities and regencies.
- Compare purchasing power across different commodities and locations.
- Examine how regional minimum wages change between 2021 and 2025.
- Understand whether minimum wage growth keeps pace with essential food price increases.

## 🛠️ Tools & Technologies

- **Microsoft Excel** – Initial data review and preparation.
- **Power Query** – Combining, cleaning, and transforming datasets.
- **Google BigQuery** – Data transformation, calculations, and analysis.

## Data Sources

**1. Commodity Prices**

Source: [Bank Indonesia – PIHPS National Strategic Food Price Information Center](https://www.bi.go.id/hargapangan/TabelHarga/ProdusenKomoditas)

Monthly commodity price data covering 2021–2025.

**2. Regional Minimum Wages**

Source: [West Java Government – Regional Minimum Wage Dataset](https://galura.jabarprov.go.id/dataset/daftar-upah-minimum-kabupatenkota-di-daerah-provinsi-jawa-barat)

Annual minimum wage data for nine cities and regencies in West Java.

## Dataset Scope

| Category | Details |
|---|---|
| Period | 2021–2025 |
| Geographic coverage | 9 cities/regencies in West Java |
| Commodities | 6 |
| Commodity price frequency | Monthly |
| Minimum wage frequency | Yearly |
| Commodity price observations | 2021–2025 |
| Minimum wage observations | 45 records |

**Commodities analyzed:**
- Beef
- Rice
- Chicken
- Egg
- Cooking Oil
- Large Red Chili

## Data Preparation

The original commodity datasets were downloaded separately for each commodity. Since the files had a similar structure, I combined them using Power Query.

The main preparation steps were:

1. Combined the six commodity datasets into one table.
2. Standardized city/regency and commodity names to maintain consistency across datasets.
3. Transformed the monthly date columns from a horizontal format into a vertical structure using the Unpivot feature in Power Query.
4. Cleaned and organized the resulting data into a structured format.
5. Created `commodity_dim` and `city_dim` dimension tables to assign unique IDs to commodities and cities/regencies.
6. Prepared the regional minimum wage dataset and connected it to the city dimension.
7. Uploaded the cleaned datasets into Google BigQuery for further analysis.

The final structure uses a fact table for commodity prices and dimension tables for commodities and cities/regencies.

Before:
<p align="center">
  <img width="743" height="406" alt="Before" src="https://github.com/user-attachments/assets/fe57f960-871b-440b-b100-34867e7956c8" />
</p>

After:
<p align="center">
  <img width="690" height="419" alt="After" src="https://github.com/user-attachments/assets/24d4e659-7b5d-4b35-957a-68cb1ee1f92a" />
</p>

## 🔍 Data Analysis & Methodology

### 1. Commodity Price Volatility

The first analysis focuses on understanding how much commodity prices fluctuate across different cities and years.

I calculated the following metrics:

- Minimum price
- Maximum price
- Average price
- Standard deviation
- Coefficient of Variation (CV)

**Formula:** -- [View SQL query](price-volatility.sql)

Coefficient of Variation (%) = (Standard Deviation / Average Price) × 100

The CV helps compare price volatility between commodities with different average price levels.

A higher CV indicates greater price fluctuations relative to the commodity's average price.
<p align="center">
<img width="633" height="283" alt="image" src="https://github.com/user-attachments/assets/ee5bb782-19a0-4101-aa2a-3bc8413f0e9f" />
</p>

### 2. Month-over-Month (MoM) Price Changes

The second analysis examines monthly price increases and decreases for each commodity across the nine cities and regencies.

I used the `LAG()` window function in BigQuery to retrieve the previous month's price.

**Formula:** -- [View SQL query](price-MoM.sql)

MoM Change (%) = ((Current Month Price - Previous Month Price) / Previous Month Price) × 100

This calculation helps identify periods of significant price increases and decreases.

The first observation in each city-commodity series has no previous month for comparison, so its MoM result is NULL.
<p align="center">
<img width="735" height="290" alt="image" src="https://github.com/user-attachments/assets/4c4466a5-1897-47b3-a115-493b36903ae8" />
</p>
<p align="center">
<img width="733" height="282" alt="image" src="https://github.com/user-attachments/assets/806a1ca9-5a4d-402e-b1c0-62ebc8bd7629" />
</p>

### 3. Purchasing Power & Expenditure-to-Income Ratio
--[View SQL query](purchasing-power.sql)

The third analysis connects commodity prices with regional minimum wages to estimate how much of a commodity could theoretically be purchased using one month's minimum wage.

Two indicators were used:

**Purchasing Power Ratio (PPR)** 

PPR = Monthly Minimum Wage / Commodity Price

This represents the theoretical quantity of a commodity that could be purchased using an entire month's minimum wage.

A higher PPR indicates that more units of a commodity could be purchased relative to the minimum wage.


**Expenditure-to-Income Ratio (EIR)**

EIR (%) = (Commodity Price / Monthly Minimum Wage) × 100

This represents the percentage of one month's minimum wage needed to purchase one unit of a commodity.

A higher EIR means that purchasing one unit requires a larger share of monthly minimum wage.

These indicators provide another perspective on affordability by comparing commodity prices with income levels.
<p align="center">
<img width="679" height="286" alt="image" src="https://github.com/user-attachments/assets/2529532f-1e1f-464c-a596-7bb4aa2cefac" />
</p>
### 4. Regional Minimum Wage Growth (YoY)

The fourth analysis examines annual minimum wage changes across nine cities and regencies in West Java.

I used the `LAG()` window function to retrieve the previous year's minimum wage for each city or regency.

**Formula:** --[View SQL query](wage-YoY.sql)

YoY Wage Growth (%) = ((Current Year Wage - Previous Year Wage) / Previous Year Wage) × 100

This analysis helps identify which areas experienced higher or lower minimum wage growth during the observation period.
<p align="center">
<img width="497" height="293" alt="image" src="https://github.com/user-attachments/assets/f4edfacb-f000-41eb-888b-bb0d55c68f7a" />
</p>

## 💡 Key Insights

### 1. Large Red Chili Has the Highest Price Volatility

Among the six commodities analyzed, Large Red Chili recorded the highest average coefficient of variation, at approximately 31.4%. --[View SQL query](highest-volatility.sql)

For comparison:
<p align="center">
<img width="302" height="152" alt="avg_cv" src="https://github.com/user-attachments/assets/359ee36e-5b8d-443e-9d11-76c9cc04a982" />
</p>
This suggests that chili prices were considerably less stable than the other commodities in the dataset.

### 2. 2024 Was Particularly Volatile for Large Red Chili

Large Red Chili recorded its highest average annual volatility in 2024, with an average CV of approximately 43.1%.
<p align="center">
<img width="442" height="126" alt="Large_chili_cv" src="https://github.com/user-attachments/assets/66c04bda-e28b-47f2-8524-b0355f2da8d8" />
</p>
Cirebon Regency recorded one of the highest individual volatility results in the dataset during 2024, at approximately 51%. -- [View SQL query](volatile-large-red-chili.sql)
<p align="center">
<img width="595" height="280" alt="cirebon_large_chili_cv" src="https://github.com/user-attachments/assets/73b07dd4-0fd7-4815-9b7d-a0ede7b91504" />
</p>

### 3. Large Red Chili Experienced Significant Monthly Price Changes

The MoM analysis also highlights Large Red Chili as a commodity with substantial monthly price movements.

Examples include:

- Cirebon Regency, December 2023: approximately 176% increase.
- Cirebon City, December 2023: approximately 144% increase. --[View SQL query](significant-monthly-price-changes.sql)
<p align="center">
  <img width="776" height="287" alt="large_chili_high_MoM" src="https://github.com/user-attachments/assets/d7cd04cd-4619-46a6-b0b2-82eb8564b1fc" />
</p>
- Cirebon Regency, May 2025: approximately 57% decrease.
<p align="center">
  <img width="729" height="283" alt="large_chili_decrease" src="https://github.com/user-attachments/assets/702f4482-e1e7-451a-b733-2a0625cd0312" />
</p>


These movements show that commodity prices can change significantly within a relatively short period.


### 4. Purchasing Power Declined for Several Commodities

Comparing average PPR in 2021 and 2025 shows that purchasing power declined for four of the six commodities. -- [View SQL query](ppr-change.sql)
<p align="center">
<img width="436" height="143" alt="image" src="https://github.com/user-attachments/assets/e9dcd8ee-091c-4892-89e0-ab1b857f58f4" />
</p>
Large Red Chili recorded the largest decline in purchasing power, at approximately 18%.

This is particularly interesting because chili also had the highest price volatility and the largest increase in average price during the observation period.

Together, these findings suggest that large red chili became more expensive relative to regional minimum wages.

### 5. Regional Minimum Wages Increased Between 2021 and 2025

All nine cities and regencies experienced minimum wage increases during the observation period.

Average annual wage growth: -- [View SQL query](avg-annual-wage-growth.sql)
<p align="center">
<img width="190" height="123" alt="image" src="https://github.com/user-attachments/assets/65120b9c-ff53-4f0e-b388-49538a983973" />
</p>

2023 recorded the highest average annual wage growth, while 2024 had a slower increase.

Tasikmalaya City recorded the highest average annual wage growth across the four year-over-year comparisons, while Cirebon Regency recorded the lowest. -- [View SQL query](city-avg-wage-growth-4-YoY.sql)
<p align="center">
<img width="248" height="209" alt="image" src="https://github.com/user-attachments/assets/d3f5cafb-82e9-4b77-9bd6-ad11ed03dd08" />
</p>

### 6. Wage Growth Does Not Always Keep Pace with Commodity Price Increases

Comparing wage growth, commodity price movements, and purchasing power provides a broader picture of affordability.

Although regional minimum wages increased between 2021 and 2025, purchasing power declined for rice, cooking oil, eggs, and large red chili.

This suggests that wage increases did not fully offset the relative price increases of these commodities over the observation period.

In contrast, purchasing power for beef and chicken increased.

The findings highlight that changes in affordability are not the same across all food commodities.

## Limitations

There are several limitations to consider when interpreting the results:

- **Commodity coverage:** The analysis only includes six selected food commodities and does not represent all household food expenses.
- **Geographic coverage:** The analysis focuses on nine cities and regencies in West Java.
- **Data frequency:** Commodity prices are analyzed monthly, so daily or weekly fluctuations are not captured.
- **Income measurement:** Regional minimum wages are used as an income reference, but they do not represent the actual income of every household or worker.
- **Historical comparison:** The analysis covers 2021–2025 and may not represent current commodity prices or purchasing power.

## Conclusion

This project explores the relationship between food commodity price movements and regional minimum wages in West Java from 2021 to 2025.

The analysis shows that Large Red Chili experienced the highest price volatility and the largest increase in average price among the six commodities. It also recorded the largest decline in purchasing power.

Meanwhile, regional minimum wages increased across all nine cities and regencies the four-year period.

However, purchasing power did not improve equally across all commodities. While beef and chicken became relatively more affordable based on the PPR comparison, rice, cooking oil, eggs, and large red chili experienced declines in purchasing power.

Overall, the findings show why analyzing commodity prices alone may not provide a complete picture of affordability. Comparing price movements with income indicators provides additional context for understanding how changes in food prices can affect purchasing power.
