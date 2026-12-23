# Project 6: Business Performance Dashboard

## Project Overview
A multi-table **Business Performance Analytics** project designed for **Power BI** and **Microsoft Excel**. It models 180 sales orders across 8 products, 10 customers, and 4 regions throughout 2026, complete with Power Query (M) transformations, DAX measures, star-schema CSVs, and a working Excel companion dashboard.

## Objective
To build a clean star-schema data model, calculate executive financial KPIs (`Total Revenue`, `Total Profit`, `Total Orders`, `Average Order Value`, `Profit Margin`), and visualize monthly, regional, and product-level performance.

## Problem Statement
Business leaders need unified visibility into both top-line revenue and bottom-line profit margins across regions and product lines. Flat spreadsheets hide margin leakage; a relational star schema with DAX/Excel measures surfaces actionable insights immediately.

## Technologies Used
- **Microsoft Power BI Desktop** (Power Query M, Star Schema Modeling, DAX Measures, Interactive Visuals)
- **Microsoft Excel** (`.xlsx` companion dashboard with KPIs, `INDEX/MATCH`, `SUMIF`, `COUNTIF`, and native charts)
- **CSV Datasets** (`orders.csv`, `products.csv`, `customers.csv`, `regions.csv`)

## Folder Structure
```text
06_Business_Performance_Dashboard/
├── Business_Performance_Dashboard.xlsx   # Excel companion dashboard & multi-table source
├── orders.csv                            # 180 fact order records (2026)
├── products.csv                          # 8 product dimension records (price & cost)
├── customers.csv                         # 10 customer dimension records
├── regions.csv                           # 4 region dimension records
├── power_query_transform.m               # Power Query M script for cleaning & Calendar table
├── dax_measures.dax                      # DAX measures for all KPIs & MoM growth
├── User_Guide.md                         # Step-by-step Power BI Desktop & Excel guide
└── README.md                             # Project documentation
```

## Features and Functionalities
- **Star-Schema Data Model**: Fact table (`Orders`) linked to `Products`, `Customers`, `Regions`, and `Calendar`.
- **Power Query M (`power_query_transform.m`)**: Enforces data types, filters null keys, deduplicates `Order_ID`, and builds a dynamic `Calendar` table.
- **DAX Measures (`dax_measures.dax`)**: `Total Sales`, `Total Revenue`, `Total Cost`, `Total Profit`, `Total Orders`, `Total Units Sold`, `Average Order Value`, `Profit Margin`, `Previous Month Revenue`, `MoM Revenue Growth %`.
- **Excel Dashboard (`Business_Performance_Dashboard.xlsx`)**: KPI cards, Region-wise Performance, Product-wise Performance, Monthly Revenue vs Profit Trend, and two native charts.

## Dataset Information
- `orders.csv`: 180 orders (`ORD-2001`–`ORD-2180`) from `2026-01-01` to `2026-12-20`.
- **Verified Totals**:
  - **Total Orders**: `180`
  - **Total Revenue**: `\$286,645.00`
  - **Total Profit**: `\$86,323.00`
  - **Overall Profit Margin**: `30.11%`

## Installation & Execution Instructions
1. Open `Business_Performance_Dashboard.xlsx` in Microsoft Excel and click **Enable Editing** to view the Excel dashboard.
2. To build and save the `.pbix` report in Power BI Desktop, follow `User_Guide.md`.

## Testing Results
- **OOXML & Archive Integrity**: Verified `Business_Performance_Dashboard.xlsx` contains 15 valid XML entries with forward-slash OPC paths and 0 XML errors.
- **Dataset Verification**: Verified 180 orders (`\$286,645.00` revenue, `\$86,323.00` profit, `30.11%` margin) across 8 products, 10 customers, and 4 regions.

## Screenshots
Capture screenshots from `Business_Performance_Dashboard.xlsx` and your Power BI Desktop report canvas after following `User_Guide.md`.

## Project Outcome
Delivered a complete Power BI-ready star schema, Power Query M script, DAX measure library, and an interactive Excel companion dashboard.

## Known Limitations
- **`.pbix` file**: Power BI Desktop (`PBIDesktop.exe`) is not installed in this environment, and `.pbix` is a proprietary binary format that can only be compiled by Power BI Desktop. Use `User_Guide.md` with `Business_Performance_Dashboard.xlsx`, `power_query_transform.m`, and `dax_measures.dax` to generate and save `Business_Performance_Dashboard.pbix` in Power BI Desktop.
