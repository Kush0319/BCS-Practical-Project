<div align="center">

# 📊 Unlocking Revenue
### Regional Sales Pipeline & Bottleneck Analysis — 2025

**Turning 5,000 retail transactions into actionable business insights.**

![SQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Dataset](https://img.shields.io/badge/Records-5%2C000-2E8B57?style=for-the-badge)
![Year](https://img.shields.io/badge/Analysis-FY%202025-6C63FF?style=for-the-badge)

</div>

---

## 📌 Project Overview

**Unlocking Revenue** is a business analytics project focused on identifying revenue leakage and operational bottlenecks across a retail sales pipeline.

The project analyzes **5,000 retail transactions from FY 2025** across four regions — East, West, North, and South. SQL is used to investigate sales performance, cancellations, returns, product-level losses, sales-agent performance, and repeat-returning customers. The findings are presented in an interactive Power BI dashboard and an executive summary.

### 🎯 Business Objectives

- Monitor completed sales and key sales KPIs.
- Identify regions with unusually high cancellation and return rates.
- Find products and categories contributing to revenue loss.
- Compare sales-agent performance.
- Identify customers with repeated product returns.
- Recommend practical actions to improve revenue performance.

## 🖥️ Dashboard Preview

The Power BI dashboard provides a consolidated view of regional performance, category sales, order status, and monthly sales trends.

![Regional Sales Pipeline & Bottleneck Analysis Dashboard](<Dashboard/Output/Dashboard-Output.png>)

*Figure 1 — Regional Sales Pipeline & Bottleneck Analysis (2025).*

### Dashboard Features

- 💰 **Total Completed Sales** — completed revenue across the dataset.
- ❌ **Total Cancellations** — cancelled order count.
- 🧾 **Average Order Value (AOV)** — average value of completed orders.
- ⌚ **Most Returned Product** — product with the highest return count.
- 🌍 **Region vs. Category Sales** — compares category sales across regions.
- 📦 **Order Status by Region** — cancellation, completion, and return mix.
- 📈 **Monthly Sales Trends** — tracks regional sales over the year.
- 🎛️ **Interactive slicers** — filter by region, category, and sales agent.

## 📊 Key Business Metrics

| KPI | Result |
|---|---:|
| Total transactions | 5,000 |
| Total completed sales | **₹9,68,775** |
| Total lost revenue (cancelled + returned) | **₹3,04,860** |
| Cancelled orders | **631 (12.6%)** |
| Returned orders | **506 (10.1%)** |
| Average order value | **₹250.78** |
| Leading sales category | **Home & Kitchen** |
| Most returned product | **Smart Watch (78 returns)** |
| Customers with 3+ returns | **42** |

## 🔎 Key Findings

### 1. South is the highest-risk region
- South generated the lowest completed revenue: **₹1,73,665**.
- It recorded the highest combined cancellation and return rate: **38.1%**.
- The region accounted for **₹1,01,875** in lost revenue.
- Its cancellation and return rates are substantially higher than those of the other three regions.

### 2. Sales-agent performance varies
- Aarav Patel led the completed-revenue results with **₹99,750**.
- Vikram Desai followed with **₹96,505**.
- The executive analysis highlights elevated cancellation rates among South-region agents, indicating an area for targeted coaching and process review.

### 3. Product-level revenue loss
The three largest region/product loss combinations identified by SQL were:

| Region | Product | Lost revenue | Affected orders |
|---|---|---:|---:|
| East | Smart Watch | ₹24,300 | 51 |
| North | Smart Watch | ₹19,500 | 45 |
| South | Air Fryer | ₹16,640 | 41 |

### 4. Repeat returns need attention
- SQL identified **42 customers** with at least three returned orders.
- Their combined returned value was **₹40,850**.
- The South region had the highest number of returns: **179**.

### 5. Category contribution
- **Home & Kitchen** contributed the largest share of completed sales: **29.34% (₹2,84,195)**.
- **Electronics** had the highest average order value: **₹286.42**.
- Clothing contributed **21.18% (₹2,05,170)**, presenting an opportunity to review promotions and product bundling.

## 💡 Recommendations

1. **Audit South-region fulfilment:** Review delivery lead times, stock accuracy, and shipping partners.
2. **Coach sales agents:** Review order confirmation and follow-up processes for agents with elevated cancellations.
3. **Investigate high-return products:** Check Smart Watch and South-region Air Fryer quality, packaging, and product descriptions.
4. **Monitor repeat returns:** Create a review workflow for customers reaching three or more returns.
5. **Improve category mix:** Test bundles and seasonal promotions using higher-AOV Electronics and Home & Kitchen products.

## 🧰 Tools & Technologies

| Tool | Purpose |
|---|---|
| **MySQL** | Database creation and analytical SQL queries |
| **Microsoft Power BI** | Interactive dashboard and data visualization |
| **CSV** | Retail transaction dataset |
| **SQL** | Aggregation, filtering, grouping, conditional calculations, and customer analysis |

## 📁 Project Structure

```text
BCS-Practical_Project/
│
├── Dashboard/
│   ├── Assets/
│   │   ├── Avg. Order Value.png
│   │   ├── Cancellation.png
│   │   ├── Sales.png
│   │   └── product-return.png
│   │
│   ├── Output/
│   │   └── Dashboard-Output.png
│   │
│   └── BottleneckDashboard.pbix
│
├── ExecutiveSummary.txt
├── RegionalSales2025.csv
├── SalesBottleneck.sql
└── README.md
```

## 🚀 How to Use

### 1. Get the project files
Download or clone this repository and open the project folder.

### 2. Load the dataset
Import `RegionalSales2025.csv` into MySQL. The table structure is defined in `SalesBottleneck.sql`.

### 3. Run the SQL analysis
Open `SalesBottleneck.sql` in MySQL Workbench or another compatible MySQL client. Execute the database setup and analytical queries.

### 4. Open the Power BI dashboard
Open `Dashboard/BottleneckDashboard.pbix` in Microsoft Power BI Desktop. If the report prompts for a data source, update the source settings to point to your imported dataset or database.

### 5. Review the findings
Refer to `ExecutiveSummary.txt.txt` for the business findings, root-cause discussion, and proposed action plan.

## 📦 Deliverables

- `RegionalSales2025.csv` — source dataset containing 5,000 transaction records.
- `SalesBottleneck.sql` — database schema and seven analytical SQL queries.
- `BottleneckDashboard.pbix` — interactive Power BI dashboard.
- `ExecutiveSummary.txt.txt` — executive findings and recommendations.
- `Dashboard/Output/dashboard-overview.png` — dashboard preview image.

## 👤 Author

**Kush Bhatt**

*Project: Unlocking Revenue — Identifying Bottlenecks in Regional Sales Pipeline*  
*Analysis period: FY 2025*

---

<div align="center">

### ⭐ If you find this project useful, consider giving it a star!

**Data → Insights → Action**

</div>
