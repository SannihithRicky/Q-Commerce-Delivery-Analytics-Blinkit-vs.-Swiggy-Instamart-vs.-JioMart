# Q-Commerce Delivery Analytics: Blinkit vs. Swiggy Instamart vs. JioMart

An end-to-end data analytics project evaluating **100,000 quick-commerce orders** across India's three leading platforms (**Swiggy Instamart**, **Blinkit**, and **JioMart**) using **Python (Pandas)**, **SQL Server (SSMS)**, and **Power BI**.

---

## Dashboard Preview

![Q-Commerce Delivery Analytics Dashboard](dashboard_preview.png)

*(Replace `dashboard_preview.png` with the exact filename of your dashboard screenshot.)*

---

## Project Objective

Quick-commerce platforms compete on speed and reliability, yet late deliveries and missing/wrong items directly drive refund requests and customer churn. This project analyzes:
1. **Platform Performance:** Order volume, revenue, average order value (AOV), delivery speed, delay rate, refund rate, and service rating.
2. **Operational Bottlenecks:** How delivery delays affect refund rates and customer satisfaction.
3. **Customer Feedback Drivers:** Key positive and negative themes across platforms.
4. **Delivery Time Buckets:** Order distribution and rating drop-off across Fast, Normal, Slow, and Critical delivery windows.

---

## Dataset Overview

- **Source File:** `ecommerce_delivery_analytics.csv` (100,000 rows × 11 columns)
- **Cleaned File:** `clean_qcommerce_100k.csv`
- **Data Quality:** 0 missing values, 0 duplicate rows, 100,000 unique `order_id`s, and 9,000 unique `customer_id`s.
- **Platforms (Balanced):**
  - Swiggy Instamart: `33,449` orders
  - Blinkit: `33,424` orders
  - JioMart: `33,127` orders
- **Product Categories (6):** Dairy, Grocery, Snacks, Fruits & Vegetables, Beverages, Personal Care.

### Key Baseline Metrics
| Metric | Value |
| :--- | :--- |
| **Total Orders** | 100,000 |
| **Total Revenue** | ~₹59.10M (Avg ₹590.99 / order) |
| **Avg Delivery Time** | 29.54 mins (Min: 5 \| Median: 30 \| Max: 76) |
| **Delivery Delay Rate** | 13.67% (`13,672` delayed orders) |
| **Refund Request Rate** | 45.82% (`45,819` refund requests) |
| **Avg Service Rating** | 3.24 / 5.00 |

---

## Tech Stack & Pipeline

1. **Python (Pandas) — Data Cleaning & Feature Engineering**
   - Standardized column names (lowercase, snake_case, removed special characters).
   - Converted `delivery_delay` and `refund_requested` into binary flags (`is_delayed`, `is_refund`) for KPI aggregation.
   - Mapped 13 customer feedback labels into `sentiment` (`Positive` / `Negative`).
   - Created `delivery_bucket` using `pd.cut()` (`0-15 mins (Fast)`, `16-30 mins (Normal)`, `31-45 mins (Slow)`, `45+ mins (Critical)`).
   - Dropped `order_date_and_time` due to missing full date context (formatted only as `MM:SS.s`).

2. **SQL Server (SSMS) — Business Analysis**
   - Imported `clean_qcommerce_100k.csv` into the `qcommerce_analytics` database.
   - Wrote SQL queries covering platform scorecards, delay-vs-refund correlation, top negative feedback drivers (using `SUM() OVER (PARTITION BY ...)` window functions), and delivery bucket performance.

3. **Power BI — Interactive Dashboard**
   - Built DAX measures for `Total Orders`, `Total Revenue (INR)`, `Delay Rate %`, and `Refund Rate %`.
   - Added interactive slicers for `platform`, `product_category`, and `sentiment`.
   - Visualized Orders & Avg Delivery Time by Platform, Refund Rate % by Delay Status, Top Feedback Drivers by Sentiment, and Orders by Delivery Time Bucket.

---

## Repository Structure

```text
QCommerce-Delivery-Analytics/
│
├── clean_qcommerce_100k.csv            # Cleaned dataset ready for SQL & Power BI
├── qcommerce_cleaning.ipynb            # Python (Pandas) cleaning & feature engineering
├── sql_queries.sql                     # Interview-ready SQL business queries
├── QCommerce_Delivery_Analytics.pbix   # Interactive Power BI dashboard
├── dashboard_preview.png               # Full-page dashboard screenshot
└── README.md                           # Project documentation
