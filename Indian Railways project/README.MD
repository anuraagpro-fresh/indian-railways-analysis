# 🚂 Indian Railways Passenger & Operations Analysis

![Python](https://img.shields.io/badge/Python-3.10-blue?logo=python)
![SQL](https://img.shields.io/badge/MySQL-8.0-orange?logo=mysql)
![Excel](https://img.shields.io/badge/Excel-Advanced-green?logo=microsoft-excel)
![PowerBI](https://img.shields.io/badge/PowerBI-Dashboard-yellow?logo=powerbi)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

## 📌 Project Overview

An end-to-end data analysis project simulating one full year of Indian Railways operations — covering 50,000 passenger bookings, 100 trains, 51 stations, and 8,000 delay records across 2023.

This project demonstrates the complete data analyst workflow:
**Data Generation → SQL Analysis → Python EDA → Excel Reporting → Power BI Dashboard**

---

## 🎯 Business Questions Answered

- Which travel classes generate the most revenue?
- What are the peak booking months and seasonal demand patterns?
- Which routes and stations handle the highest passenger volume?
- What is the on-time performance rate and what causes most delays?
- How does delay severity vary by season?
- Which trains are the most commercially valuable?
- What payment modes dominate ticket purchases?

---

## 🗂️ Dataset

Realistic data simulated using Python (Faker, NumPy, Pandas) — designed to mirror actual Indian Railways operational patterns.

| Table | Rows | Description |
|---|---|---|
| bookings | 50,000 | Passenger ticket bookings with fare, class, status |
| trains | 100 | Train directory with real + simulated trains |
| stations | 51 | Real Indian railway stations with zone/state |
| delays | 8,000 | Train punctuality records with causes |

**Realistic patterns built in:**
- Festive season demand spike (Oct–Dec)
- Fog-related delays in winter (Dec–Feb)
- Flood-related delays in monsoon (Jun–Sep)
- Class-wise fare distributions matching real IRCTC pricing
- UPI dominance in payment modes (48%)

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python (Pandas, NumPy, Faker) | Data generation |
| Python (Matplotlib, Seaborn) | Exploratory data analysis & visualization |
| MySQL | Database creation and business queries |
| Microsoft Excel | Operational report with Pivot Tables |
| Power BI Desktop | Interactive 4-page dashboard |

---

## 📁 Project Structure

├── data/                          # Generated CSV datasets
├── notebooks/
│   ├── 01_data_generation.ipynb   # Dataset generation script
│   └── 02_eda.ipynb               # EDA and visualization
├── sql/
│   └── 01_schema_and_import.sql   # Schema + 10 business queries
├── charts/                        # EDA output charts (PNG)
├── excel/
│   └── Indian_Railways_Operational_Report.xlsx
├── powerbi/
│   └── Indian_Railways_Dashboard.pbix
└── README.md

---

## 🔍 SQL Analysis — 10 Business Queries

Queries written in MySQL covering:

1. Revenue and bookings by travel class
2. Top 10 highest revenue generating trains
3. Monthly booking trend and revenue across 2023
4. Cancellation rate by travel class
5. Busiest departure stations
6. Occupancy rate by train type
7. Trains with worst average delay
8. Delay causes by season
9. Revenue breakdown by payment mode
10. Top revenue generating routes

---

## 📊 Python EDA — Key Findings

- **Peak demand:** November is the busiest month with highest bookings and revenue
- **Revenue driver:** 2A and 1A classes generate highest revenue per booking despite lower volumes
- **Cancellation pattern:** ~9% cancellation rate consistent across all classes
- **Delay insight:** Average delay of ~70 minutes among delayed trains — fog in winter causes longest delays (up to 180 minutes)
- **Payment trend:** UPI accounts for ~48% of all transactions — highest among all payment modes

---

## 📈 Excel Report

Multi-sheet operational report containing:
- **KPI Summary** — 8 headline performance metrics
- **Revenue Analysis** — Pivot Table by class and month
- **Delay Analysis** — Pivot Table by cause and quarter
- **Charts** — 3 formatted operational charts

---

## 📱 Power BI Dashboard

4-page interactive dashboard:

| Page | Content |
|---|---|
| Executive Overview | KPI cards, monthly trend, booking status |
| Revenue Analysis | Class-wise revenue, payment mode, top trains |
| Route & Station Analysis | Busiest routes, stations, state-wise volume |
| Delay Analysis | Causes, seasonal trends, worst performing trains |

---

## 💡 Key Insights

1. **November–December** are peak revenue months — festive season drives 22% of annual bookings
2. **Sleeper class** accounts for 45% of bookings but **2A and 1A** drive disproportionate revenue
3. **New Delhi (NDLS)** is the busiest departure station — origin for 6 of the top 10 revenue trains
4. **Fog** is the single largest delay cause in winter — responsible for the longest average delays
5. **UPI** dominates payments at 48% — reflecting India's digital payment transformation post-2016

---

## 🚀 How to Run This Project

**1. Generate the dataset:**
```bash
cd notebooks
jupyter notebook 01_data_generation.ipynb
```
Run all cells — CSVs will be saved to `data/`

**2. SQL Analysis:**
- Open MySQL Workbench
- Run `sql/01_schema_and_import.sql`
- Import CSVs using LOAD DATA LOCAL INFILE

**3. Python EDA:**
```bash
jupyter notebook 02_eda.ipynb
```
Run all cells — charts saved to `charts/`

**4. Excel Report:**
- Open `excel/Indian_Railways_Operational_Report.xlsx`

**5. Power BI Dashboard:**
- Open `powerbi/Indian_Railways_Dashboard.pbix`
- Refresh data if prompted

---

## 👤 Author

**Anurag**
📧 [anuraag.t.pro@gmail.com]
🔗 [www.linkedin.com/in/anurag-thakur-69743b39a]

---

*This project was built as part of a data analyst portfolio to demonstrate end-to-end analytical skills across SQL, Python, Excel, and Power BI.*