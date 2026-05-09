# 🏥 Healthcare Data Lakehouse: Clinical-Financial Integration

![Azure](https://img.shields.io/badge/azure-%230072C6.svg?style=for-the-badge&logo=microsoftazure&logoColor=white)
![SQL](https://img.shields.io/badge/T--SQL-blue?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![Power Bi](https://img.shields.io/badge/power_bi-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

## 📌 Project Overview
This project is an end-to-end cloud data engineering pipeline built on **Azure SQL (Serverless)**. It utilizes the **Medallion Architecture (Bronze, Silver, Gold)** to ingest, clean, and map highly fragmented clinical and financial healthcare datasets. 

The primary business objective was to resolve a 90% referential integrity gap and build a deterministic "Synthetic Bridge" to successfully reconcile **₹128.1M in revenue** across 12,000 clinical encounters without triggering silent data loss.

## 🏗️ Architecture & Tech Stack
* **Cloud Infrastructure:** Azure SQL Database (Serverless Compute for cost-governance)
* **Data Architecture:** Medallion Framework (ELT paradigm)
* **Transformations:** T-SQL (Window Functions, CTEs, Defensive Joins)
* **Visualization:** Power BI Desktop (Direct Import)
* **Security & FinOps:** Layer 4 IP Whitelisting, Automated Budget Triggers (₹50 Auto-pause)

## 💡 Key Engineering Solutions
1. **The Synthetic Bridge:** Source systems lacked shared Primary/Foreign keys between billing and clinical encounters. I engineered a deterministic mapping sequence using `ROW_NUMBER()` and CTEs to successfully link 5,000 bills to their exact clinical visits.
2. **Defensive Presentation Logic:** Source data suffered from 90% missing PII (Patient Names). Instead of using standard `INNER JOINS` that would delete unmatched revenue, I implemented `LEFT JOIN` and `COALESCE` logic to flag missing data as "Unknown Patient", retaining 100% of the financial metrics for the final dashboard.

## 📊 Business Impact
* Reconciled over **₹128M** in previously siloed revenue.
* Reduced manual Excel-based reconciliation time from 4+ hours to a **<10 second automated pipeline**.
* Provided executive visibility into high-performing departments (Neurology, Orthopedics) and data-entry failures.

## 📂 Repository Structure
* `/sql` - Contains the T-SQL DDL and DML scripts for the Bronze, Silver, and Gold layers.
* `/docs` - Contains the highly detailed Architecture and Approach documentation.
* `/assets` - Contains screenshots of the Azure configuration, ETL execution, and final Power BI dashboard.