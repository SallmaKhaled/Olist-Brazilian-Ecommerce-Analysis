# 📊 Olist Brazilian E-Commerce — Sales, Operations & Logistics Analysis

## 📌 Project Name
**Olist Brazilian E-Commerce End-to-End Analytics & BI Solution**

---

## 💡 Project Idea
This project provides a comprehensive end-to-end analysis of the **Olist Brazilian E-Commerce** dataset spanning from **September 2016 to September 2018**. Starting from 9 relational raw tables, the data was cleaned, transformed, and consolidated using **Python** into a unified analytical dataset (`olist_cleaned_merged.csv` with 112,650 order-item records across 42 features), queried using **SQL** for business insights, and visualized through interactive dashboards in **Tableau** and **Power BI**.

The main goal is to evaluate revenue growth, logistics and delivery efficiency, payment preferences, regional market concentration, and the key drivers behind customer review scores.

---

## 🖥️ Interactive Dashboards Preview

### 1. Tableau Public Dashboard

[![Olist Brazilian E-Commerce Dashboard](assets/olist_dashboard.png.png)](https://public.tableau.com/views/Olist_Brazilian_Dashboard/OlistDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

> *Click the dashboard preview above to explore the live interactive version on Tableau Public.*

---

### 2. Power BI Dashboard
[![Olist Power BI Dashboard](assets/powerbi_dashboard.png)](https://pbixtohtml.varnitsingh.com/d/c9tw3qhayt)

> *Click the dashboard preview above to explore the live interactive version.*
> *The Full interactive Power BI report is available in the [Google Drive project folder](https://drive.google.com/drive/folders/1AddN39SLopkrXNomcHhxlTb9B5_qL3IG?usp=drive_link).*

---

## 👥 Team Members
- **Salma Khaled**
- **Ahmed Samy**

---

## 🎓 Instructor
- **Kareem Bakli**

---

## 🗓️ Work Plan
1. **Phase 1 – Data Exploration & Understanding:** Inspecting the 9 raw Olist tables (orders, order items, payments, reviews, customers, sellers, products, geolocation, and category translations) to map primary/foreign keys and identify missing or duplicate records.
2. **Phase 2 – Data Cleaning & Feature Engineering (Python):** Merging relational tables, translating Portuguese product categories to English, aggregating multi-payment and multi-review records per order, and generating derived metrics (`total_item_value`, `total_payment_value`, `max_installments`, `has_comment`) to produce `olist_cleaned_merged.csv`.
3. **Phase 3 – Exploratory & Business Analysis (SQL):** Writing structured SQL queries to analyze monthly revenue trends, top-performing product categories, seller and customer regional distributions, and delivery delay impacts.
4. **Phase 4 – Interactive Dashboarding (Tableau & Power BI):** Building executive and operational dashboards to track core business KPIs, geographic sales patterns, and customer satisfaction metrics.
5. **Phase 5 – Documentation & Final Review:** Consolidating project deliverables, publishing the Tableau Public dashboard, organizing the Google Drive repository, and preparing final documentation.

---

## 🛠️ Roles & Responsibilities
- **Salma Khaled:**
  - Data cleaning, preprocessing, relational merging, and feature engineering using **Python**.
  - Writing analytical queries and extracting business insights using **SQL**.
  - Designing, building, and publishing the interactive **Tableau** dashboard.
- **Ahmed Samy:**
  - Data modeling, DAX measures, and designing the interactive **Power BI** dashboard.

---

## 📊 Key Performance Indicators (KPIs)
Based on the cleaned master dataset (`98,666` unique orders | `112,650` order items | `Sep 2016 – Sep 2018`):

- **Total Product Revenue:** `R$ 13,591,643.70`
- **Total Freight Value:** `R$ 2,251,909.54`
- **Total Gross Merchandise Value (GMV / Item + Freight):** `R$ 15,843,553.24`
- **Total Unique Orders:** `98,666` (`96,478` delivered — **97.78%** fulfillment rate)
- **Average Order Value (AOV):** `R$ 160.58` (Average Order Payment: `R$ 160.61`)
- **Customer & Marketplace Scale:** `95,420` unique customers | `3,095` unique sellers | `32,951` unique products
- **Customer Satisfaction (Average Review Score):** `4.11 / 5.00`
- **Logistics Performance:** Average delivery time of `12.56 days` with a **91.88% On-Time Delivery Rate**
- **Top Product Categories (by GMV):**
  1. `health_beauty` (`R$ 1,441,248.07`)
  2. `watches_gifts` (`R$ 1,305,541.61`)
  3. `bed_bath_table` (`R$ 1,241,681.72`)
- **Top Customer States (by Orders):** São Paulo (`SP`: 41,375), Rio de Janeiro (`RJ`: 12,762), Minas Gerais (`MG`: 11,544)

---

## 🔗 Project Files & Links
- **Project Google Drive Folder (Datasets, Python Scripts, SQL Queries, Power BI & Tableau Files):**
  [Access Full Project Files on Google Drive](https://drive.google.com/drive/folders/1AddN39SLopkrXNomcHhxlTb9B5_qL3IG?usp=drive_link)
- **Interactive Tableau Public Dashboard:**
  [View Olist Brazilian Dashboard on Tableau Public](https://public.tableau.com/views/Olist_Brazilian_Dashboard/OlistDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

### Included Deliverables in Google Drive:
- **Cleaned Dataset:** `olist_cleaned_merged.csv` (112,650 rows × 42 columns) alongside the 9 raw Olist CSV datasets.
- **Python:** Data cleaning, merging, and feature engineering script/notebook.
- **SQL:** Business analysis queries covering sales, logistics, payments, and reviews.
- **Tableau:** Packaged workbook & live Tableau Public dashboard.
- **Power BI:** Interactive `.pbix` analytical report.
