# Global Food Delivery Market Analysis

## 1. Project Overview

This project presents a comprehensive SQL-based analysis of the global food delivery and restaurant service market using PostgreSQL 18.

The project analyzes 8,000 orders across 12 metropolitan cities, focusing on financial performance, customer satisfaction, discount strategies, and operational efficiency.

The main purpose is to demonstrate how relational databases and advanced SQL techniques can transform raw data into meaningful business insights.

## 2. Business Objectives

- Evaluate overall business and financial performance.
- Compare order volume and profitability across cities.
- Identify the most popular cuisine categories.
- Compare different order channels.
- Analyze discount strategies across restaurant price segments.
- Identify orders with negative estimated margins.
- Evaluate customer satisfaction levels.
- Analyze the relationship between weather conditions and delivery performance.
- Compare peak-hour and off-peak-hour operations.
- Investigate the relationship between delivery duration and customer satisfaction.

## 3. Dataset Description

**Dataset:** `global_food_delivery_enriched_market_2026.csv`

| Dataset characteristic | Value |
|---|---:|
| Total records | 8,000 |
| Original columns | 26 |
| Metropolitan cities | 12 |
| Cuisine categories | 7 |
| Order channels | 3 |
| Weather conditions | 4 |
| Restaurant price tiers | 3 |

The dataset contains financial, operational, geographical, and customer satisfaction information.

The original provenance and collection methodology of the dataset have not been independently verified. Therefore, the results should be interpreted within the context of this educational database project.

## 4. Technologies Used

- PostgreSQL 18
- pgAdmin 4
- SQL
- CSV
- Entity Relationship Diagram (ERD)
- GitHub
- Markdown

## 5. Database Architecture

The database consists of 10 tables, including one raw staging table and nine relational tables.

| Table | Purpose |
|---|---|
| `raw_food_delivery` | Original imported dataset |
| `cities` | Metropolitan city information |
| `cuisines` | Cuisine categories |
| `order_channels` | Available order channels |
| `weather_conditions` | Weather categories |
| `price_tiers` | Restaurant price segments |
| `orders` | Central order information |
| `order_financials` | Financial information and estimated margins |
| `delivery_operations` | Delivery and operational metrics |
| `customer_feedback` | Customer ratings and satisfaction |

The relational structure uses primary keys, foreign keys, unique constraints, and appropriate data types to maintain data integrity and reduce redundancy.

## 6. Entity Relationship Diagram

![Database ERD](diagrams/food_delivery_erd.png)

The `orders` table serves as the central entity connecting reference tables with financial, operational, and customer feedback information.

The raw staging table is maintained separately to preserve the original imported data.

## 7. SQL Implementation

The project demonstrates the following SQL concepts:

### Data Definition Language (DDL)

- `CREATE TABLE`
- `PRIMARY KEY`
- `FOREIGN KEY`
- `UNIQUE`
- `NOT NULL`
- `GENERATED AS IDENTITY`

### Data Manipulation Language (DML)

- `INSERT`
- `UPDATE`
- `DELETE`
- `SELECT`

### Data Analysis

- `WHERE`
- `ORDER BY`
- `DISTINCT`
- `GROUP BY`
- `HAVING`
- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`
- `ROUND()`
- `CASE`
- `FILTER`

### Joins

- `INNER JOIN`
- `LEFT JOIN`

### Advanced SQL

- Subqueries
- Common Table Expressions (CTEs)
- `UNION`
- `UNION ALL`
- `INTERSECT`
- `EXCEPT`
- `ROW_NUMBER()`
- `RANK()`
- `DENSE_RANK()`
- `PARTITION BY`

### Database Management and Optimization

- `CREATE VIEW`
- `CREATE INDEX`
- `EXPLAIN ANALYZE`
- Transactions
- `ROLLBACK`

## 8. Business Analysis

The project includes 20 analytical SQL queries.

| No. | Analysis |
|---:|---|
| 1 | Overall business performance |
| 2 | Order distribution by city |
| 3 | Financial performance by city |
| 4 | Cuisine category performance |
| 5 | Order channel performance |
| 6 | Restaurant price tier performance |
| 7 | Discount strategy analysis |
| 8 | Negative margin analysis by city |
| 9 | Customer satisfaction segmentation |
| 10 | Weather and delivery performance |
| 11 | City performance ranking |
| 12 | Top 3 cuisine categories in each city |
| 13 | Comparison of ranking functions |
| 14 | Above-average financial performance |
| 15 | Discount performance within price tiers |
| 16 | High-value or highly rated orders |
| 17 | High-value and highly rated orders |
| 18 | High-value orders without five-star ratings |
| 19 | Peak-hour delivery performance |
| 20 | Delivery time and customer satisfaction |

## 9. Key Business Findings

### 9.1 Overall Performance

| Metric | Result |
|---|---:|
| Total orders | 8,000 |
| Gross order value | $241,782.71 |
| Average order value | $30.22 |
| Total discounts | $26,628.86 |
| Total delivery fees | $23,700.78 |
| Total customer payments | $238,854.63 |
| Total estimated restaurant margin | $86,318.38 |
| Average customer rating | 4.28 / 5 |

### 9.2 City Performance

- New York recorded the highest order volume with 1,010 orders and the highest total estimated margin of $10,695.70.
- London achieved the highest average estimated margin per order at $11.27.
- Seven cities performed above the overall average estimated margin of $10.79.

### 9.3 Cuisine Performance

Burgers & Fast Food was the most popular cuisine category, generating 1,788 orders and a total gross order value of $52,656.84.

Japanese & Sushi achieved the highest average order value among cuisine categories at $32.04.

### 9.4 Order Channel Performance

Online Delivery App accounted for 5,255 orders, representing 65.69% of all orders.

However, Dine-In POS achieved a higher average estimated margin of $13.94 compared with $9.57 for online delivery orders.

### 9.5 Discount Strategy

Orders with low discounts achieved the highest average estimated margin of $15.50.

Orders with high discounts achieved a lower average estimated margin of $9.34.

Average customer ratings remained relatively similar across discount categories.

These findings suggest that larger discounts are not necessarily associated with higher customer satisfaction.

### 9.6 Customer Satisfaction

| Satisfaction category | Orders | Percentage |
|---|---:|---:|
| Delighted | 2,349 | 29.36% |
| Satisfied | 4,071 | 50.89% |
| Neutral | 1,406 | 17.58% |
| Dissatisfied | 174 | 2.18% |

Approximately 80.25% of orders were classified as either satisfied or delighted.

Percentages may not add up to exactly 100% due to rounding.

### 9.7 Weather and Delivery Performance

Delivery orders during heavy rain or storms recorded an average delivery time of 24.13 minutes and an average customer rating of 3.86.

Under clear weather conditions, the average delivery time was 15.96 minutes and the average rating was 4.27.

Adverse weather conditions were associated with slower delivery and lower customer satisfaction.

### 9.8 Peak-Hour Performance

| Metric | Off-Peak Hours | Peak Hours |
|---|---:|---:|
| Orders | 3,114 | 2,141 |
| Average preparation time | 15.89 min | 23.54 min |
| Average delivery time | 14.87 min | 20.49 min |
| Average fulfillment time | 30.76 min | 44.03 min |
| Average customer rating | 4.30 | 4.12 |

Peak-hour orders experienced longer fulfillment times and lower average customer ratings.

### 9.9 Delivery Duration and Customer Satisfaction

| Delivery category | Average rating | Dissatisfaction rate |
|---|---:|---:|
| Fast Delivery | 4.36 | 0.40% |
| Standard Delivery | 4.29 | 1.37% |
| Slow Delivery | 3.79 | 9.93% |
| Very Slow Delivery | 3.09 | 32.62% |

Longer delivery durations were associated with lower customer ratings and higher dissatisfaction rates within the dataset.

### 9.10 Negative Margin Analysis

Out of 8,000 orders, 91 were classified as negative-margin orders.

These orders represented approximately 1.14% of the dataset.

Mumbai recorded the highest proportion of negative-margin orders at 1.83%.

## 10. Business Recommendations

Based on the analytical findings, the following actions could be considered:

1. Optimize delivery operations during peak hours.
2. Improve delivery planning during adverse weather conditions.
3. Evaluate discount strategies based on estimated margins rather than order volume alone.
4. Monitor negative-margin orders and investigate their characteristics.
5. Prioritize delivery speed as an important customer satisfaction indicator.
6. Adapt promotional strategies to different restaurant price segments.
7. Monitor high-value orders that receive lower customer ratings.

These recommendations should be validated using additional real-world business data before implementation.

## 11. Analytical Views

Four analytical views were created to simplify reporting and support reusable analysis.

| View | Purpose |
|---|---|
| `vw_order_details` | Combined order-level information |
| `vw_city_performance` | City-level business indicators |
| `vw_delivery_performance` | Delivery operational analysis |
| `vw_financial_performance` | Financial and margin analysis |

## 12. Query Performance Optimization

Seven additional indexes were created to support frequently used filtering and joining operations.

The database contains 21 indexes in total, including indexes automatically created for primary key and unique constraints.

### Created Indexes

| Index | Table | Indexed column |
|---|---|---|
| `idx_feedback_rating` | `customer_feedback` | `customer_rating` |
| `idx_delivery_weather` | `delivery_operations` | `weather_id` |
| `idx_financials_order_value` | `order_financials` | `order_value_usd` |
| `idx_orders_channel` | `orders` | `channel_id` |
| `idx_orders_city` | `orders` | `city_id` |
| `idx_orders_cuisine` | `orders` | `cuisine_id` |
| `idx_orders_price_tier` | `orders` | `price_tier_id` |

### Performance Comparison

Query performance was evaluated using `EXPLAIN (ANALYZE, BUFFERS)`.

| Metric | Before Index | After Index |
|---|---:|---:|
| Execution time | 0.444 ms | 0.233 ms |
| Estimated total cost | 174.00 | 84.26 |
| Returned records | 297 | 297 |

Before index creation, PostgreSQL used a Sequential Scan.

After index creation, PostgreSQL used a Bitmap Index Scan combined with a Bitmap Heap Scan.

The observed execution time decreased by approximately 47.5% in this individual test.

Actual performance may vary depending on caching, planning overhead, hardware, and database workload.

## 13. Data Integrity and Validation

Final database validation confirmed the following results:

| Validation metric | Result |
|---|---:|
| Database tables | 10 |
| Analytical views | 4 |
| Database indexes | 21 |
| Original orders | 8,000 |
| Unique joined orders | 8,000 |
| Duplicate joined orders | 0 |
| Missing corresponding order records | 0 |
| Missing financial records | 0 |
| Missing delivery operation records | 0 |
| Missing customer feedback records | 0 |

The validation results demonstrate that the original order records were preserved and that the relational tables can be joined without introducing duplicate orders.

## 14. Project Structure

```text
global-food-delivery-analysis/
|
|-- data/
|   |-- global_food_delivery_enriched_market_2026.csv
|
|-- diagrams/
|   |-- food_delivery_erd.png
|
|-- docs/
|
|-- sql/
|   |-- 01_data_quality_audit.sql
|   |-- 02_database_schema.sql
|   |-- 03_data_population.sql
|   |-- 04_crud_operations.sql
|   |-- 05_basic_business_analysis.sql
|   |-- 06_advanced_business_analysis.sql
|   |-- 07_views_and_optimization.sql
|   |-- 08_final_validation.sql
|
|-- README.md
```

### SQL Script Description

| File | Description |
|---|---|
| `01_data_quality_audit.sql` | Raw table creation and data quality assessment |
| `02_database_schema.sql` | Relational database schema and constraints |
| `03_data_population.sql` | Data transformation and population of relational tables |
| `04_crud_operations.sql` | Demonstration of CRUD operations and transactions |
| `05_basic_business_analysis.sql` | Basic analytical queries and business indicators |
| `06_advanced_business_analysis.sql` | Advanced SQL queries, rankings, CTEs, and set operations |
| `07_views_and_optimization.sql` | Analytical views, indexes, and performance optimization |
| `08_final_validation.sql` | Final database structure and data integrity verification |

## 15. How to Run the Project

### Step 1: Install the Required Software

Install PostgreSQL 18 and pgAdmin 4.

### Step 2: Create a Database

Create a new PostgreSQL database using pgAdmin 4.

### Step 3: Create the Raw Staging Table

Open `01_data_quality_audit.sql`.

Execute only the `CREATE TABLE` statement for `raw_food_delivery`.

### Step 4: Import the Dataset

Import `global_food_delivery_enriched_market_2026.csv` into the raw staging table using the pgAdmin Import/Export Data tool.

Use the following import settings:

| Setting | Value |
|---|---|
| Format | CSV |
| Header | Yes |
| Delimiter | Comma |
| Encoding | UTF-8 |

### Step 5: Perform the Data Quality Audit

Execute the remaining queries in `01_data_quality_audit.sql`.

### Step 6: Execute the Remaining SQL Scripts

Execute the following scripts in numerical order:

1. `02_database_schema.sql`
2. `03_data_population.sql`
3. `04_crud_operations.sql`
4. `05_basic_business_analysis.sql`
5. `06_advanced_business_analysis.sql`
6. `07_views_and_optimization.sql`
7. `08_final_validation.sql`

### Step 7: Review the Results

Review the analytical results, database views, query execution plans, and final validation outputs.

**Note:** The original development database was named `hr`. Use a fresh database when reproducing the project to avoid conflicts with existing tables and records.

## 16. Project Limitations

- The dataset's original provenance and collection methodology have not been independently verified.
- Estimated restaurant margins should not be interpreted as audited accounting profits.
- The dataset does not contain order dates, preventing time-series analysis.
- Individual customer and restaurant identifiers are unavailable.
- Observed relationships represent associations and do not establish causation.
- Delivery-specific analyses exclude dine-in and takeaway orders.
- Index performance results are based on an individual execution test.
- The findings describe the provided dataset and should not be generalized to the entire global food delivery market without further validation.

## 17. Conclusion

This project demonstrates the complete workflow of a relational database analytics project, from raw data preparation and database design to advanced SQL analysis, performance optimization, and business interpretation.

The project integrates data quality assessment, relational database design, CRUD operations, analytical queries, window functions, set operations, analytical views, and indexing techniques.

The results highlight the importance of operational efficiency, customer satisfaction, and financially sustainable discount strategies.

Overall, the project demonstrates how PostgreSQL can be used to transform structured data into meaningful business insights and support data-driven decision-making.

## 18. Author

**Nurdana Soltanova**

Database Systems — Final Project

2026
