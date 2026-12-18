<div align="center">

# -- ! Regional Sales Bottleneck Dashboard — Unlocking Revenue ! --
### *Interactive Sales Pipeline Analysis using SQL (MySQL) & Excel Dashboard*

[![MySQL](https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Excel](https://img.shields.io/badge/Excel-Dashboard-217346?style=for-the-badge&logo=microsoftexcel&logoColor=white)](#-part-b--excel-dashboard)
[![Dataset](https://img.shields.io/badge/Dataset-500%20Orders-4F8A80?style=for-the-badge)](#-overview)
[![Analysis](https://img.shields.io/badge/Analysis-Revenue%20Bottlenecks-E0802A?style=for-the-badge)](#-results--insights)

<br/>

> *"Find where orders are lost, and turn those leaks back into revenue."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [🧮 Part A — SQL Analysis](#-part-a--sql-analysis)
- [📊 Part B — Excel Dashboard](#-part-b--excel-dashboard)
- [📝 Part C — Executive Summary](#-part-c--executive-summary)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [💡 Suggested Actions](#-suggested-actions)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)

---

## 📌 Overview

**Regional Sales Bottleneck Dashboard** is a data analysis project built on **500 regional sales orders (Jan–Dec 2025)**. It finds out *where* the sales pipeline leaks revenue — which regions, products, categories and agents lose the most orders through **cancellations and returns**.

The project follows a complete analysis workflow:

- Load the `RegionalSales2025.csv` file into a **MySQL** table
- Answer **7 business questions** with SQL queries
- Build an **interactive Excel dashboard** with filters, KPI cards, heatmap and charts
- Write an **Executive Summary** with insights and recommended actions

> **Definitions used:** "Sales" = **Completed** orders only. **Revenue loss** = value of **Cancelled + Returned** orders.

### 📁 Dataset Information

| Item | Details |
|------|---------|
| Source File | `RegionalSales2025.csv` |
| Total Orders | **500** (Jan – Dec 2025) |
| Completed Orders | **412** |
| Regions | East, North, South, West |
| Categories | Apparel, Electronics, Furniture, Groceries, Home Appliances, Sports |
| Order Status | Completed, Cancelled, Returned |
| Columns | OrderID, OrderDate, CustomerID, Region, ProductName, Category, Quantity, UnitPrice, TotalAmount, OrderStatus, SalesAgent |

---

## 🎯 Problem Statement

> **Objective:** Identify the bottlenecks in the regional sales pipeline — which regions, products, categories and sales agents are losing revenue — and recommend actions to recover it.

| 📂 Project Area | 📄 Type | 🔍 Description |
|----------------|---------|----------------|
| Raw Data | Source Data | 500 regional sales orders for 2025 |
| SQL Analysis | Querying | 7 queries on trend, cancellations, returns, loss, AOV, agents and categories |
| Dashboard | Visualization | Excel dashboard with filters, KPIs, heatmap and charts |
| Executive Summary | Reporting | Insights and action plan for management |

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🗄️ **SQL Analysis** | 7 MySQL queries, each saved as its own result table (`q1_…` to `q7_…`) |
| 📌 **KPI Cards** | Total Completed Sales, Total Cancellations, Average Order Value, Most Returned Product |
| 🔥 **Heatmap** | Region × Category completed sales with colour scale (red = low, green = high) |
| 📊 **Stacked Column Chart** | Completed vs Cancelled vs Returned orders for every region |
| 📈 **Line Chart** | Monthly completed sales trend, Jan–Dec |
| 🎛️ **Dropdown Filters** | Region, Category and Sales Agent filters update all KPIs, tables and charts |
| 📝 **Executive Summary** | Plain-language findings and 7 suggested actions |

---

## 🏗️ Project Structure

```text
📦 SalesBottleneck-Project/
│
├── 📄 BottleneckDashboard.xlsx      ← Interactive Excel dashboard
├── 📄 SalesBottleneck.sql           ← MySQL analysis (Q1 – Q7)
├── 📄 ExecutiveSummary.txt          ← Findings & recommendations
├── 📄 README.md                     ← Project documentation
│
├── 📁 dataset/
│   └── 📄 RegionalSales2025.csv
│
└── 📁 assets/
    └── 🖼️ 01_dashboard.png
```

### 📚 Workbook Map

| Sheet | Purpose |
|-------|---------|
| **Dashboard** | Filters, KPI cards, heatmap, order-status table, monthly trend and 2 charts |
| **Data** | The 500 orders, plus helper columns `Month` and `InFilter` |
| **Lists** | Source lists for the dropdown filters |
| **Calc** | Returned-order count per product (used for *Most Returned Product*) |

---

## 🔄 Project Workflow

```text
Project Start
      │
      ▼
┌────────────────────────────────────┐
│  Step 1 — Load Data               │
│  CSV → MySQL table `sales`        │
└───────────────┬────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│  Step 2 — SQL Analysis            │
│  7 queries → result tables        │
└───────────────┬────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│  Step 3 — Excel Dashboard         │
│  KPIs, heatmap, charts, filters   │
└───────────────┬────────────────────┘
                │
                ▼
┌────────────────────────────────────┐
│  Step 4 — Executive Summary       │
│  Insights + suggested actions     │
└────────────────────────────────────┘
```

---

## 🧮 Part A — SQL Analysis

### 📌 1. Load the Data

1. Run `SalesBottleneck.sql` in MySQL
2. Change the path in `LOAD DATA LOCAL INFILE` to where your CSV is saved
3. Dates in the CSV are `dd-mm-yyyy`, so they are converted with `STR_TO_DATE(@d, '%d-%m-%Y')`
4. Check the row count — it should return **500**

### 🗂️ 2. Business Questions

| # | Question | Result Table |
|---|----------|--------------|
| Q1 | Monthly sales trend across regions (Completed) | `q1_monthly_sales_trend` |
| Q2 | % of Cancelled and Returned orders per region | `q2_cancel_return_pct` |
| Q3 | Top 3 regions and top 3 products by revenue loss | `q3a_top3_loss_regions`, `q3b_top3_loss_products` |
| Q4 | Average order value by category (Completed) | `q4_avg_order_value` |
| Q5 | Top 5 sales agents by completed revenue | `q5_top5_agents` |
| Q6 | Category-wise sales and % contribution to total | `q6_category_contribution` |
| Q7 | Customers with 3 or more returns | `q7_frequent_returners` |

### 💻 3. Sample Query (Q2 — Cancel & Return %)

```sql
SELECT Region,
       COUNT(*)                                                  AS total_orders,
       SUM(OrderStatus = 'Cancelled')                            AS cancelled_orders,
       SUM(OrderStatus = 'Returned')                             AS returned_orders,
       ROUND(100 * SUM(OrderStatus = 'Cancelled') / COUNT(*), 2) AS cancelled_pct,
       ROUND(100 * SUM(OrderStatus = 'Returned')  / COUNT(*), 2) AS returned_pct
FROM sales
GROUP BY Region
ORDER BY cancelled_pct DESC;
```

---

## 📊 Part B — Excel Dashboard

### 🎛️ Dashboard Filters

| Filter | Effect |
|--------|--------|
| **Region** | Filters every KPI, table and chart |
| **Category** | Filters every KPI, table and chart |
| **Sales Agent** | Filters every KPI, table and chart |

Use the **yellow dropdowns** at the top. Each is set to **All** by default.

### 🖼️ Dashboard Preview

![Regional Sales Bottleneck Dashboard](assets/01_dashboard.png)

### 📌 KPI Cards (no filters)

| KPI | Value |
|-----|-------|
| **Total Completed Sales** | 276,502 |
| **Total Cancellations** | 54 |
| **Average Order Value** | 671.12 |
| **Most Returned Product** | Bluetooth Speaker |

### 📈 Dashboard Sections

| Section | What it shows |
|---------|---------------|
| **1. Heatmap — Region vs Category** | Completed sales for each region and category with a red-to-green colour scale |
| **2. Order Status by Region** | Count of Completed, Cancelled and Returned orders, shown as a stacked column chart |
| **3. Monthly Sales Trend** | Completed sales for each month, shown as a line chart |

### 📋 Order Status by Region

| Region | Completed | Cancelled | Returned | Cancel % | Return % |
|--------|-----------|-----------|----------|----------|----------|
| East | 87 | 19 | 11 | 16.2% | 9.4% |
| North | 139 | 8 | 9 | 5.1% | 5.8% |
| South | 49 | 15 | 5 | **21.7%** | 7.2% |
| West | 137 | 12 | 9 | 7.6% | 5.7% |

---

## 📝 Part C — Executive Summary

The full write-up is in [`ExecutiveSummary.txt`](ExecutiveSummary.txt). It answers six questions:

- Which region is underperforming?
- Where is the revenue loss?
- Are certain agents linked to more cancellations?
- Which category needs promotion or improvement?
- Is customer dissatisfaction concentrated in one region?
- What does the monthly trend look like?

It ends with **7 suggested actions** for the business.

---

## 🛠️ Tech Stack

| Tool / Feature | Purpose |
|----------------|---------|
| 🗄️ **MySQL** | Data loading and the 7 analysis queries |
| 📗 **Microsoft Excel** | Dashboard and reporting |
| 🧮 **SUMIFS / COUNTIFS / INDEX-MATCH** | Filter-aware KPIs and tables |
| 🔽 **Data Validation** | Dropdown filters |
| 🎨 **Conditional Formatting** | Colour-scale heatmap |
| 📊 **Column & Line Charts** | Order status and trend visuals |

---

## 📈 Results & Insights

- ✅ **276,502** completed sales from **412** completed orders; average order value **671.12**
- ❌ **54 cancellations (10.8%)** and **34 returns (6.8%)** out of 500 orders
- 🔴 **South is the weakest region** — only 69 orders, about 10% of completed sales, and the highest cancellation rate at **21.7%**. Its cancelled + returned orders are worth about **48%** of what it actually sold (North: about 10%)
- 🟠 **East is the second problem region** — 16.2% cancellation rate and the highest return rate (**9.4%**)
- 🟢 **North and West are healthy** — together about **71%** of completed sales (North 99,604 and West 98,023)
- 💸 **Top 3 regions by revenue loss:** West 17,441 · East 14,658 · South 13,157. West is high only because it is a big region; East and South lose a much larger share of their sales
- 📱 **Top 3 products by revenue loss:** Smartphone 12,211 · Tablet 7,699 · Sofa Set 5,419
- 🎧 **Most returned product:** Bluetooth Speaker (5 returns)
- 👥 **Agents:** the highest cancellation rates are in South and East — Suresh Iyer and Karthik Reddy (25.0%), Neha Roy (21.4%), Rahul Das (20.0%). The best agents are at about 3%
- 🏷️ **Categories:** Electronics (45.8%) and Furniture (28.4%) give about **74%** of sales. Groceries (2.7%) and Sports (4.5%) contribute very little
- 🌍 **Biggest growth gap:** Electronics sells **60,209** in West but only **9,817** in South and **15,749** in East
- 🔁 **No customer returned 3 or more times**, so the problem is a region/agent process issue, not a few repeat customers
- 📅 **Seasonal trend:** lowest in Feb (11,217) and Jun (13,570), peak in Dec (37,309), then May (31,836) and Nov (28,761)

---

## 💡 Suggested Actions

1. **South:** review order confirmation and delivery, call customers before dispatch, and target a cancel rate below 10%
2. **Agent coaching:** pair Suresh Iyer, Karthik Reddy, Neha Roy and Rahul Das with top performers and track cancellation rate monthly
3. **East:** check quality and packaging of returned items and fix product description issues
4. **Bluetooth Speaker:** inspect quality and listing details
5. **Electronics & Furniture:** push them in South and East with bundle offers and financing, using West as the model
6. **Seasonality:** plan stock and staff for Nov–Dec, and run promotions in Feb and Jun
7. **Groceries:** bundle or discount to improve volume and fix the high cancellation rate

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🎓 **Beginner Friendly** | Shows a complete flow from CSV to SQL to dashboard to business report |
| 🎛️ **Interactive** | Dropdown filters update every KPI, table and chart |
| 🔍 **Actionable** | Points to exact regions, agents, products and categories to fix |
| 🔄 **Reusable** | Works with any sales file that has the same columns |
| 📚 **Portfolio Ready** | Clean structure with SQL, dashboard, summary and screenshot |

---

## 📄 License

This project is provided for **educational and portfolio purposes**.

You may adapt the report and documentation for your own learning or portfolio use, while keeping appropriate attribution for any source material you reuse.

---

## 👤 Author

<div align="center">

### Regional Sales Bottleneck Dashboard — Unlocking Revenue

> *"From raw orders to revenue insights — one query, one chart and one decision at a time."*

**👩‍💻 Author:** Yashvi Jasani  
**🎓 Project Type:** SQL Analysis & Excel Dashboard  
**📊 Focus:** Regional Sales, Cancellations, Returns & Revenue Loss  
**🛠️ Skills:** MySQL · Excel · SUMIFS / COUNTIFS · Conditional Formatting · Data Visualization · Business Reporting

</div>

---

<div align="center">

*Made with ❤️ and 📊 — Last updated: 10 December, 2026*

</div>
