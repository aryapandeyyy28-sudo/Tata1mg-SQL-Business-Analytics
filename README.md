# Tata1mg SQL Business Analytics

### E-Pharmacy Business Performance & Operations Analysis | MySQL

## Project Overview

This project focuses on analysing the sales and operational performance of an e-pharmacy business using MySQL.

The objective is to extract meaningful business insights from transactional data by evaluating monthly business performance, geographical order distribution, express delivery efficiency, and regional sales growth.

Using SQL-based data analysis techniques, this project identifies revenue trends, customer demand patterns, delivery bottlenecks, and regional growth opportunities to support data-driven business decisions.

## Technology Stack

- **Database:** MySQL
- **Query Language:** SQL
- **Database Tool:** MySQL Workbench

### SQL Concepts Used

- Multi-table JOINs
- Aggregate Functions (SUM, COUNT, AVG)
- Common Table Expressions (CTEs)
- Subqueries
- CASE WHEN Statements
- GROUP BY and ORDER BY
- Conditional Aggregation
- TIMESTAMPDIFF()
- Date-based Filtering
- Percentage Contribution Analysis
- Year-over-Year (YoY) Growth Calculation

## Database Schema

The project uses five interconnected relational tables:

| Table | Description |
|---|---|
| cities | City-level geographical information |
| customers | Customer details and city mapping |
| orders | Order transactions and delivery information |
| order_items | Individual products associated with orders |
| products | Product details and category information |

### Entity Relationship Diagram

The following ER diagram represents the database structure and relationships between the five tables.

![Database Data Model](Tata1mg-SQL-Business-Analytics/images/data%20model.png)

## Business Questions & Analysis

### Q1. Monthly Business Performance — Last Month at a Glance

**Objective:** Evaluate the overall business performance for October 2026 using key financial and operational metrics.

**Key Metrics:**

| Metric | Result |
|---|---:|
| Total Orders | 1,800 |
| Delivered Orders | 1,658 |
| Revenue | ₹18,97,452 |
| Average Order Value (AOV) | ₹1,144 |

**Key Insights:**

- The business recorded 1,800 orders during October 2026.
- 1,658 orders were successfully delivered.
- Total revenue generated was ₹18.97 lakh.
- Average Order Value stood at ₹1,144.
- Approximately 8% of orders did not translate into revenue due to cancellations or returns.

**Business Interpretation:**

Order cancellations and returns represent potential revenue leakage. Monitoring cancellation patterns and return reasons can help improve order fulfilment and revenue realisation.

### Q2. Geographical Order Distribution — Where Do Our Orders Come From?

**Objective:** Identify the cities contributing the highest share of total orders.

**Top 5 Cities:**

| City | Total Orders | Order Share |
|---|---:|---:|
| Delhi | 5,022 | 16.74% |
| Bengaluru | 4,501 | 15.00% |
| Mumbai | 3,929 | 13.10% |
| Hyderabad | 2,451 | 8.17% |
| Pune | 2,105 | 7.02% |

**Key Insights:**

- Delhi contributes the highest order volume at 16.74%.
- Bengaluru and Mumbai follow with 15% and 13.10%, respectively.
- Delhi, Bengaluru and Mumbai collectively contribute approximately 45% of total orders.
- Order demand is concentrated in a few major metropolitan markets.

**Business Interpretation:**

The high contribution from these three cities makes them important markets for inventory allocation, fulfilment planning and customer acquisition strategies.

### Q3. Express Delivery Performance — The 60-Minute Promise

**Objective:** Analyse express delivery efficiency by calculating the percentage of express orders delivered beyond the 60-minute delivery threshold in each city.

**City-wise Delivery Performance:**

| City | Express Orders | SLA Breach Rate |
|---|---:|---:|
| Pune | 723 | 28.22% |
| Delhi | 1,612 | 8.13% |
| Gurugram | 559 | 8.05% |
| Mumbai | 1,255 | 7.97% |
| Chennai | 661 | 7.56% |

**Key Insights:**

- Pune records the highest delivery breach rate at 28.22%.
- Its breach rate is approximately 3.5 times higher than the next-highest city.
- Other major cities maintain comparatively lower breach rates.
- Delivery performance varies significantly across geographical markets.

**Business Interpretation:**

Pune requires further operational investigation. Potential improvement areas include delivery partner availability, fulfilment capacity, order allocation and geographical coverage.

The findings suggest that the delivery SLA issue is concentrated in specific markets rather than being uniformly distributed across the business.

### Q4. Regional Sales Performance — Year-over-Year Growth

**Objective:** Compare Fever & Cold category sales between September–October 2025 and September–October 2026 across five regions.

**Regional Sales Comparison:**

| Region | 2025 Sales | 2026 Sales | YoY Growth |
|---|---:|---:|---:|
| North | ₹38,345 | ₹76,098 | +98.5% |
| Central | ₹3,231 | ₹4,732 | +46.4% |
| West | ₹26,844 | ₹38,673 | +44.1% |
| South | ₹32,253 | ₹41,890 | +29.9% |
| East | ₹5,429 | ₹6,757 | +24.5% |

**Key Insights:**

- North India recorded the highest YoY growth at approximately 98.5%, nearly doubling its sales.
- Central and West regions registered growth of 46.4% and 44.1%, respectively.
- South India experienced moderate growth of 29.9%.
- East India recorded the lowest growth at 24.5%.
- All five regions demonstrated positive year-over-year growth.

**Business Interpretation:**

North India emerged as the strongest growth market for the Fever & Cold category. The business could investigate regional demand patterns, seasonal purchasing behaviour and inventory requirements to understand the drivers behind this growth.

## Key Business Takeaways

1. **Revenue Realisation:** Approximately 8% of October orders did not generate revenue, highlighting the importance of monitoring cancellations and returns.

2. **Demand Concentration:** Delhi, Bengaluru and Mumbai collectively contribute approximately 45% of total orders, making them important markets for business operations.

3. **Delivery Efficiency:** Pune has a significantly higher express delivery breach rate of 28.22%, indicating a city-specific operational challenge.

4. **Regional Growth:** The Fever & Cold category recorded positive growth across all five regions, with North India leading at 98.5% YoY growth.

## Project Structure

```text
Tata1mg-SQL-Business-Analytics/
│
├── Analysis/
│   └── tata1mg project sql.sql
│
├── Data_set/
│   └── tata1mg_db.sq
│
├── images/
│   └── data model.png
│
└── README.md
```

## Conclusion

This project demonstrates the practical application of SQL in analysing transactional data and extracting actionable business insights.

By combining multi-table joins, CTEs, conditional aggregation, date-time functions and percentage calculations, the analysis evaluates sales performance, geographical demand, delivery efficiency and regional category growth.

The findings help identify high-performing markets, operational bottlenecks and opportunities for business improvement.

---

**Project Domain:** E-Pharmacy / E-commerce Analytics

**Tools:** MySQL | SQL | MySQL Workbench
