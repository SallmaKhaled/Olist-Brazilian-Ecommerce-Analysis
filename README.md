# 📊 Olist Brazilian E-Commerce — Sales, Operations & Logistics Analysis

## 📌 Project Idea
This project provides an end-to-end data analysis and interactive business intelligence solution for **Olist**, the largest department store in Brazilian marketplaces. By cleaning, merging, and analyzing multi-relational e-commerce datasets (`olist_cleaned_merged`), the project uncovers actionable insights into sales performance, payment behaviors, freight costs, and delivery Service Level Agreement (SLA) efficiency—ultimately examining how logistics delays directly impact customer satisfaction (`review_score`).

---

## 👥 Team Members
* **[Your Name — e.g., Salma ...]** — Team Leader / Data Analyst
* **[Member 2 Name]** — Data Analyst
* **[Member 3 Name]** — Data Analyst
* **[Member 4 Name]** — Data Analyst

---

## 🗓️ Work Plan
| Phase | Task Description | Status |
| :--- | :--- | :--- |
| **Phase 1: Data Discovery & Cleaning** | Inspecting raw datasets, handling missing values, standardizing timestamps, and removing duplicates using Python (`pandas`). | ✅ Completed |
| **Phase 2: Data Modeling & Merging** | Joining orders, items, products, customers, sellers, payments, reviews, and geolocation tables into a unified dataset (`olist_cleaned_merged.csv`). | ✅ Completed |
| **Phase 3: Exploratory Data Analysis (EDA)** | Analyzing revenue trends, regional distribution, payment installments, and delivery lead times. | ✅ Completed |
| **Phase 4: Dashboard Development** | Building an interactive Tableau dashboard (`Olist Dashboard`) with dynamic filters, parameters, and KPI cards. | ✅ Completed |
| **Phase 5: Documentation & Final Delivery** | Compiling insights, preparing the final presentation, and organizing project deliverables. | ✅ Completed |

---

## 🛠️ Roles & Responsibilities
* **[Your Name]:** End-to-end data cleaning & merging in Python, calculated fields engineering, and interactive Tableau dashboard architecture & design.
* **[Member 2 Name]:** Exploratory Data Analysis (EDA) on sales trends, product categories, and customer demographics.
* **[Member 3 Name]:** Logistics & SLA analysis (actual vs. estimated delivery times, late delivery rates, and freight cost impact).
* **[Member 4 Name]:** Presentation deck design, insights storytelling, and quality assurance.

---

## 📈 Key Performance Indicators (KPIs)
The interactive dashboard tracks the following core business and operational metrics:
1. **Total Payment Revenue & Average Order Value (AOV):** Tracks overall gross payment volume (`Order Payment Value`) and average spend per unique order (`SUM(Order Payment Value) / COUNTD(order_id)`).
2. **Unique Orders & Basket Size:** Monitors total distinct orders (`COUNTD(order_id)`) alongside average items per order (`COUNT(order_id) / COUNTD(order_id)`).
3. **Total Freight Cost & Freight Ratio:** Evaluates total shipping expenses and freight as a percentage of item price (`SUM(freight_value) / SUM(price)`).
4. **Customer Satisfaction (CSAT) & Delivery SLA:**
   * **Average Review Score:** Overall customer rating (`1 ★` to `5 ★`).
   * **Actual Delivery Days:** Average lead time from purchase to customer delivery.
   * **Late Delivery Rate (%):** Percentage of delivered orders arriving after the estimated delivery date.

---

## 👨‍🏫 Instructor
* **[Instructor's Name]** — Data Analysis Track Instructor

---

## 📂 Project Files & Links
* **Interactive Dashboard & Project Folder (Google Drive):** [Insert Your Google Drive Link Here]
* **Presentation Slides / Figma (if applicable):** [Insert Link Here]

### Included Deliverables in the Project Folder:
* `Olist_Dashboard.twb` / `.twbx`: Interactive Tableau Workbook featuring KPI cards, Monthly TIV vs. Unique Orders, Payment Method Share Donut Chart, Delivery Days & Late % by Review Score, Top Customer States, Top 8 Categories by TIV, and dynamic SLA/Category/State filters.
* `Data_Cleaning_and_EDA.ipynb`: Python script/notebook used for preprocessing and merging the Olist tables.
* `olist_cleaned_merged.csv`: Final cleaned and merged dataset.
* `Olist_Presentation.pdf`: Executive summary and business recommendations presentation.
