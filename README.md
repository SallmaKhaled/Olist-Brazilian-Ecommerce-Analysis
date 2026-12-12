# 📊 Olist Brazilian E-Commerce — Sales, Operations & Logistics Analysis

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Tableau](https://img.shields.io/badge/Tableau-E97627?style=for-the-badge&logo=tableau&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

> **End-to-End Analytics & Business Intelligence Solution** analyzing **98,666 orders** (`112,650` order items) across Brazil from **September 2016 to September 2018**.


---
## 📑 Table of Contents
- [Project Overview](#-project-overview)
- [Interactive Dashboards Preview](#️-interactive-dashboards-preview)
- [Team Members](#-team-members)
- [Instructor](#-instructor)
- [Roles & Responsibilities](#️-roles--responsibilities)
- [Executive KPIs & Key Insights](#-executive-kpis--key-insights)
- [Methodology & Work Plan](#️-methodology--work-plan)
- [Project Deliverables & Links](#-project-deliverables--links)
- [Repository Structure](#-repository-structure)

---

## 💡 Project Overview
This project delivers an end-to-end data analytics pipeline for the **Olist Brazilian E-Commerce** marketplace (`Sep 2016 – Sep 2018`). Starting from **9 relational raw tables**, the data was cleaned, merged, and enriched in **Python** into a master analytical dataset (`olist_cleaned_merged.csv` with `112,650` records and `42` features), queried using **SQL** to uncover operational bottlenecks, and visualized through dual interactive BI dashboards in **Tableau** and **Power BI**.

**Core Business Objectives:**
- Track revenue growth, Gross Merchandise Value (GMV), and Average Order Value (AOV) trends.
- Evaluate logistics performance, freight cost share, and on-time delivery rates across Brazilian states.
- Identify top revenue-generating product categories and regional demand hubs.
- Pinpoint the primary operational drivers impacting customer satisfaction and review scores.

---


## 🖥️ Interactive Dashboards Preview

### 1. Tableau Public Dashboard
[![Olist Brazilian E-Commerce Dashboard](assets/olist_dashboard.png.png)](https://public.tableau.com/views/Olist_Brazilian_Dashboard/OlistDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

> *Click the preview above to explore the live interactive dashboard on Tableau Public.*

---

### 2. Power BI Dashboard
[![Olist Power BI Dashboard](assets/powerbi_dashboard.png)](https://pbixtohtml.varnitsingh.com/d/c9tw3qhayt)

> *Click the preview above to explore the live interactive web version, or download the full `.pbix` report from the [Google Drive Project Folder](https://drive.google.com/drive/folders/1AddN39SLopkrXNomcHhxlTb9B5_qL3IG?usp=drive_link).*

---


## 👥 Team Members
- **Salma Khaled**
- **Ahmed Samy**

---



## 🎓 Instructor

**Kareem Bakli**


---


## 🛠️ Roles & Responsibilities
- **Salma Khaled:**
  - Data cleaning, preprocessing, relational merging, and feature engineering using **Python**.
  - Writing analytical queries and extracting business insights using **SQL**.
  - Designing, building, and publishing the interactive **Tableau** dashboard.
- **Ahmed Samy:**
  - Data modeling, DAX measures, and designing the interactive **Power BI** dashboard.

---

## 📊 Executive KPIs & Key Insights

### Core Performance Metrics (`Sep 2016 – Sep 2018`)

| Metric | Value | Details / Context |
| :--- | :--- | :--- |
| **Total Gross Merchandise Value (GMV)** | **R$ 15,843,553.24** | Product Revenue + Freight Value |
| **Total Product Revenue** | **R$ 13,591,643.70** | `85.79%` of total GMV |
| **Total Freight Value** | **R$ 2,251,909.54** | `14.21%` of total GMV |
| **Total Unique Orders** | **98,666** | `96,478` delivered (**97.78%** fulfillment rate) |
| **Total Order Items** | **112,650** | `32,951` unique products across 71 categories |
| **Average Order Value (AOV)** | **R$ 160.58** | Average Order Payment: `R$ 160.61` |
| **Marketplace Scale** | **95,420 Customers** | Served by **3,095** active sellers |
| **On-Time Delivery Rate** | **91.88%** | Average delivery lead time: **12.56 days** |
| **Customer Satisfaction** | **4.11 / 5.00** | Average review score across completed orders |

### Strategic Business Findings
- **High Geographic Concentration:** The Southeast region dominates marketplace demand—**São Paulo (`SP`: 41,375 orders)**, **Rio de Janeiro (`RJ`: 12,762 orders)**, and **Minas Gerais (`MG`: 11,544 orders)** account for over **66%** of all orders.
- **Top Revenue Categories:** **Health & Beauty** (`R$ 1,441,248.07`), **Watches & Gifts** (`R$ 1,305,541.61`), and **Bed, Bath & Table** (`R$ 1,241,681.72`) lead overall GMV.
- **Logistics & Customer Experience:** While **91.88%** of orders arrive on or before the estimated delivery date, shipping delays (`8.12%` of orders) are the single strongest driver of low (`1–2 star`) customer review scores.

---

## 🗓️ Methodology & Work Plan
1. **Phase 1 – Data Exploration & Schema Mapping:** Audited all 9 raw Olist relational tables (`orders`, `order_items`, `payments`, `reviews`, `customers`, `sellers`, `products`, `geolocation`, and `category_name_translation`) to map primary/foreign keys and detect missing values or duplicates.
2. **Phase 2 – Data Cleaning & Feature Engineering (`Python`):** Merged relational tables, mapped Portuguese product categories to English, aggregated multi-payment and multi-review records at the order level, and engineered key analytical columns (`total_item_value`, `total_payment_value`, `max_installments`, `has_comment`) to export `olist_cleaned_merged.csv`.
3. **Phase 3 – Business & Exploratory Analysis (`SQL`):** Executed analytical queries to evaluate monthly revenue seasonality, top-performing categories, regional seller-to-customer flows, and delivery delay impacts.
4. **Phase 4 – Interactive BI Dashboarding (`Tableau` & `Power BI`):** Designed executive and operational dashboards featuring dynamic filters, geographic maps, and KPI scorecards.
5. **Phase 5 – Documentation & Repository Publishing:** Consolidated scripts, queries, datasets, and interactive dashboards across GitHub, Tableau Public, and Google Drive.

---

## 🔗 Project Deliverables & Links
- **📁 Full Project Repository (Datasets, Python, SQL, Power BI `.pbix` & Tableau):**
  [Access Google Drive Folder](https://drive.google.com/drive/folders/1AddN39SLopkrXNomcHhxlTb9B5_qL3IG?usp=drive_link)
- **📊 Live Tableau Public Dashboard:**
  [Explore Interactive Tableau Dashboard](https://public.tableau.com/views/Olist_Brazilian_Dashboard/OlistDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
- **📈 Live Power BI Web Preview:**
  [Explore Interactive Power BI Dashboard](https://pbixtohtml.varnitsingh.com/d/c9tw3qhayt)
---



## 📂 Repository Structure

```text
├── assets/                             # Dashboard preview screenshots
├── raw_data/                           # Raw Olist source datasets
│   ├── olist_customers_dataset.csv
│   ├── olist_order_items_dataset.csv
│   ├── olist_order_payments_dataset.csv
│   ├── olist_order_reviews_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── olist_products_dataset.csv
│   ├── olist_sellers_dataset.csv
│   └── product_category_name_translation.csv
├── Brazilian_Python.ipynb              # Data cleaning, merging & feature engineering notebook
├── Python_code_for_SQL_Brazilian.ipynb # Database ingestion & SQL integration workflow
├── Brazilian_SQL.sql                   # Analytical SQL queries (sales, logistics, reviews)
├── Brazilian_Tableau_Dashboard.twb       # Final Tableau workbook
└── README.md                           # Project documentation & executive summary
```
