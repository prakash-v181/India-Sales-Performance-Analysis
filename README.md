# India Sales Performance Analysis

An end-to-end sales analytics portfolio project using **Microsoft Excel, MySQL, and Power BI** to explore sales, profit, product categories, cities, states, regions, and payment methods across India.

> **Project status:** Excel analysis, SQL analysis, and an initial Power BI executive dashboard have been prepared. The Power BI Total Orders KPI still needs a final reconciliation: Excel and MySQL summaries show 2,000 records, while the current Power BI screenshot displays 2,001. Please resolve this before describing the dashboard as fully validated.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Business Objectives](#business-objectives)
- [Tools and Technologies](#tools-and-technologies)
- [Dataset Overview](#dataset-overview)
- [Key Performance Indicators](#key-performance-indicators)
- [Analysis Performed](#analysis-performed)
- [Dashboard Previews](#dashboard-previews)
- [Project Structure](#project-structure)
- [How to Use This Project](#how-to-use-this-project)
- [Data Validation](#data-validation)
- [Key Skills Demonstrated](#key-skills-demonstrated)
- [Future Improvements](#future-improvements)

## Project Overview

This project analyses an India-focused sales dataset to understand business performance across multiple dimensions. The workflow covers dataset inspection, spreadsheet analysis, SQL querying, DAX calculations, and interactive dashboard development.

The project is organised to demonstrate an end-to-end analytics process:

1. Inspect and prepare the source dataset.
2. Summarise sales and profit using Excel.
3. Query and analyse the data using MySQL.
4. Build KPI measures and visuals in Power BI.
5. Present findings through dashboard screenshots and project documentation.

## Business Objectives

- Measure overall sales revenue, profit, order volume, and quantity sold.
- Compare sales and profit across product categories and subcategories.
- Review monthly sales performance and trends.
- Identify the top 10 cities by sales.
- Compare sales and profit across Indian states and business regions.
- Understand sales and order distribution by payment mode.
- Apply data-quality checks to identify missing, duplicate, negative, or inconsistent values.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data inspection, cleaning checks, formulas, summaries, charts, and dashboard development |
| MySQL | SQL-based data exploration, aggregation, ranking, and validation queries |
| Power BI Desktop | Interactive report visuals, KPI cards, and DAX measures |
| DAX | Calculations for sales, profit, quantity, and order metrics |
| Git and GitHub | Version control and project sharing |

## Dataset Overview

The source dataset contains sales transaction details for India. The fields used in the analysis include:

| Field | Description |
|---|---|
| `OrderID` | Transaction or order identifier |
| `OrderDate` | Date of the order |
| `CustomerID` | Customer identifier |
| `Zone` | Business region/zone |
| `State` | State in which the sale was recorded |
| `City` | City in which the sale was recorded |
| `Category` | Product category |
| `SubCategory` | Product subcategory |
| `Product` | Product name |
| `Quantity` | Quantity sold |
| `UnitPrice_INR` | Unit price in Indian rupees |
| `DiscountPct` | Discount percentage |
| `DiscountAmount_INR` | Discount amount in Indian rupees |
| `NetSales_INR` | Net sales amount in Indian rupees |
| `GSTRatePct` | GST rate percentage |
| `GSTAmount_INR` | GST amount in Indian rupees |
| `InvoiceValue_INR` | Invoice value in Indian rupees |
| `Cost_INR` | Product or transaction cost in Indian rupees |
| `Profit_INR` | Profit in Indian rupees |
| `PaymentMode` | Payment method used |
| `OrderStatus` | Order status |

**Dataset note:** The Excel and MySQL summaries shown during the project report 2,000 transaction records. The current Power BI model screenshot reports 2,001 table rows and the dashboard card shows 2,001 orders. This difference must be checked against the source file and the distinct `OrderID` count before the report is treated as final.

## Key Performance Indicators

The following summary values are shown in the Excel analysis and MySQL results:

| KPI | Value |
|---|---:|
| Total Sales | ₹3,90,22,994.89 |
| Total Profit | ₹87,86,215.05 |
| Total Quantity | 6,998 |
| Average Sales per Record | ₹19,511.50 |
| Average Profit per Record | ₹4,393.11 |
| Highest Sale | ₹3,49,343.70 |
| Lowest Sale | ₹109.18 |
| Transaction Records in Excel/MySQL summaries | 2,000 |

The order count should be reported as **2,000 only after the Power BI distinct-order measure has been verified**. Do not rely on the current 2,001 card value until the discrepancy is resolved.

## Analysis Performed

### 1. Excel Analysis

The Excel work includes summary metrics and several breakdowns:

- Overall sales and profit summary.
- Category-wise sales, profit, and order count.
- Subcategory-wise sales and profit.
- State-wise sales, profit, and order count.
- City-wise sales, profit, and order count.
- Top 10 cities ranked by sales.
- Payment-mode analysis.
- Regional sales and profit analysis.
- Monthly sales performance and dashboard visuals.

### 2. MySQL Analysis

The SQL script contains queries for data exploration and business analysis, including:

- Record counts and date inspection.
- Sales and profit summaries.
- Year/month sales analysis.
- City-level aggregation and top 10 cities by sales.
- Region-wise sales and profit summaries.
- Duplicate OrderID checks.
- Missing-value checks for important fields.
- Checks for negative quantities, prices, sales, costs, and profits.
- Profit and invoice/GST consistency checks.

Run the SQL script after selecting or creating the project database and confirming that the table name and column names match your MySQL schema.

### 3. Power BI Dashboard

The current executive-summary page contains:

- KPI cards for Total Sales, Total Profit, Total Orders, and Total Quantity.
- Monthly Sales Performance line chart.
- State-wise Sales Analysis column chart.
- A custom dashboard background, title, and subtitle.

The Power BI file is the editable report. The screenshots are static previews and do not provide interactive filtering by themselves.

## Dashboard Previews

### Power BI Executive Summary

![Power BI Executive Summary](05_Dashboard_Screenshots/dashboard-final.png.png)

### Excel Dashboard

![Excel Dashboard](05_Dashboard_Screenshots/Excel_Dashboard.png)

### Category Analysis

![Category Analysis](05_Dashboard_Screenshots/Excel_Category_Analysis.png)

### Top 10 Cities by Sales

![Top 10 Cities by Sales](05_Dashboard_Screenshots/Excel_City_Analysis.png)

### Payment Mode Analysis

![Payment Mode Analysis](05_Dashboard_Screenshots/Excel_Payment_Analysis.png)

### Regional Analysis

![Regional Analysis](05_Dashboard_Screenshots/Excel_Regional_Analysis.png)

### State-wise Analysis

![State-wise Analysis](05_Dashboard_Screenshots/Excel_State_Analysis.png)

## Project Structure

```text
India-Sales-Performance-Analysis/
├── 01_Dataset/
│   ├── India_Sales_Performance_Analysis_Dataset.csv
│   ├── India_Sales_Performance_Analysis_Dataset.xlsx
│   └── India_Sales.xlsx
├── 02_Excel/
│   ├── India_Sales_Performance_Analysis_Dataset.xlsx
│   ├── India_Sales_Performance_Analysis_Dataset01.xlsx
│   └── dashboard.png
├── 03_MySQL/
│   └── India_Sales_Analysis.sql
├── 04_PowerBI/
│   ├── dashboard.pbix
│   └── dashboard.png
├── 05_Dashboard_Screenshots/
│   ├── Excel_Category_Analysis.png
│   ├── Excel_City_Analysis.png
│   ├── Excel_Dashboard.png
│   ├── Excel_Payment_Analysis.png
│   ├── Excel_Regional_Analysis.png
│   ├── Excel_State_Analysis.png
│   └── dashboard-final.png.png
├── 06_DAX_Measures/
│   └── DAX_Measures.txt
└── README.md
```

If you later rename a file or add the final presentation, update this folder tree and the relevant links so they match the actual repository paths.

## How to Use This Project

1. **Download or clone the repository.**
   ```bash
   git clone https://github.com/prakash-v181/India-Sales-Performance-Analysis.git
   ```
2. **Review the source data** in `01_Dataset/`.
3. **Open the Excel workbook** in `02_Excel/` to explore formulas, summaries, and dashboard sheets.
4. **Open MySQL Workbench**, select the project schema, and run `03_MySQL/India_Sales_Analysis.sql`. Confirm the database and table names before execution.
5. **Open `04_PowerBI/dashboard.pbix`** in Power BI Desktop to inspect the report and measures.
6. **Review `06_DAX_Measures/DAX_Measures.txt`** for the DAX calculations used in the report.

## Data Validation

Data-quality checks were included in the Excel and MySQL workflow. These checks cover:

- Record and OrderID counts.
- Duplicate OrderIDs.
- Missing values in important columns.
- Negative or invalid numeric values.
- Profit calculation consistency.
- GST and invoice-value calculation consistency.

Validation should be rerun whenever the source dataset is replaced or changed. In particular, reconcile the 2,000-record Excel/MySQL summary with the 2,001 rows currently shown in Power BI. Also investigate any GST differences identified by the SQL checks rather than assuming all validation checks passed.

## Key Skills Demonstrated

- Data cleaning and data-quality checking.
- Excel formulas, summaries, and dashboard design.
- SQL querying, grouping, filtering, aggregation, and ranking.
- Power BI data visualisation and report layout.
- DAX measure creation.
- Business analysis and communicating metrics.
- Git version control and GitHub documentation.

## Future Improvements

- Resolve the Power BI row-count and distinct-order discrepancy.
- Complete and verify all planned Power BI visuals, including category, city, region, and payment-mode analysis.
- Add slicers for date, category, and zone after checking the report model.
- Improve state-chart readability and add appropriate data labels/tooltips.
- Add a final presentation in `07_Final_Presentation/` if prepared.
- Refresh all screenshots after the final validation and dashboard updates.

---

**Author:** prakash-v181  
**GitHub Repository:** https://github.com/prakash-v181/India-Sales-Performance-Analysis
