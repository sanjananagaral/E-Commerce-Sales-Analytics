# E-Commerce Sales Analytics

An end-to-end data analytics project using **Python, SQL, and Power BI** to analyze online retail transactions, understand sales performance, and identify customer purchasing patterns.

## Project Overview

This project focuses on analyzing an online retail dataset to understand business performance through data cleaning, exploratory data analysis, SQL queries, and interactive Power BI visualizations.

The analysis covers sales trends, revenue, orders, country-wise performance, and RFM-based customer segmentation.

## Tools & Technologies

- **Python:** Pandas, NumPy
- **SQL:** MySQL
- **Power BI:** Interactive dashboards, DAX measures, KPIs, slicers and visualizations
- **Google Colab:** Python notebook environment

## Project Structure

```text
E-Commerce-Sales-Analytics/
│
├── Python/
│   └── Ecommerce_Sales_Analysis.ipynb
│
├── SQL/
│   └── Sales_Analysis.sql
│
├── PowerBI/
│   └── Ecommerce_Sales_Dashboard.pbix
│
├── Screenshots/
│   └── Dashboard_Screenshot.png
│
└── README.md
```

## Project Workflow

### 1. Data Cleaning and Preparation – Python

- Loaded and explored the online retail dataset.
- Examined missing values and data quality.
- Cleaned and prepared transaction data.
- Used Pandas and NumPy for data manipulation and analysis.

### 2. Data Analysis – SQL

- Wrote SQL queries to analyze retail transactions.
- Performed aggregations and filtering.
- Analyzed revenue, orders, and customer-related information.

### 3. Customer Segmentation – RFM Analysis

Applied RFM (Recency, Frequency, Monetary) analysis to understand customer purchasing behaviour.

- Recency: How recently a customer purchased.
- Frequency: How often a customer purchased.
- Monetary: How much a customer spent.

Used RFM results to categorize customers into different segments.

### 4. Interactive Dashboard – Power BI

Created an interactive dashboard to monitor key business metrics and sales performance.

Dashboard includes:

- Total Revenue
- Total Orders
- Average Order Value
- Total Customers
- Customer Revenue
- Top 10 Countries by Revenue
- Customer Segmentation Overview
- Country and time-based filtering

The dashboard uses DAX measures, interactive slicers, and cross-filtering to explore business performance.

## Key Dashboard Metrics

| Metric | Result |
|---|---:|
| Total Revenue | Approximately 11M |
| Total Orders | 19,960 |
| Average Order Value | 533.17 |
| Total Customers | Approximately 4K |
| Customer Revenue | Approximately 8.89M |

*Values are based on the completed analysis and dashboard. Displayed customer counts and revenue values may be rounded.*

## Dashboard Preview

![E-Commerce Sales Dashboard](Dashboard.png)

## Dataset

The project uses an Online Retail transaction dataset.

The original dataset and generated CSV files are not included in this repository. This keeps the repository lightweight and avoids redistributing dataset files.

To reproduce the analysis, obtain the same source dataset and follow the file paths and data preparation steps in the Python notebook and SQL scripts.

## Key Learnings

- Data cleaning and preprocessing using Python.
- Exploratory data analysis.
- SQL-based data analysis.
- Customer segmentation using RFM.
- Creating DAX measures and KPIs in Power BI.
- Designing interactive dashboards.
- Presenting business insights through data visualization.

## Project Status

Completed – Data cleaning, analysis, customer segmentation, and interactive dashboard development.

---

**Tools:** Python | SQL | MySQL | Power BI | Google Colab
