

\# Global Food Delivery Market Analysis



\## 1. Project Overview



This project presents a comprehensive SQL-based analysis of the global food delivery and restaurant service market using PostgreSQL 18.



The project analyzes 8,000 orders across 12 metropolitan cities, focusing on financial performance, customer satisfaction, discount strategies, and operational efficiency.



The main purpose is to demonstrate how relational databases and advanced SQL techniques can transform raw data into meaningful business insights.



\## 2. Business Objectives



\- Evaluate overall business and financial performance.

\- Compare order volume and profitability across cities.

\- Identify the most popular cuisine categories.

\- Compare different order channels.

\- Analyze discount strategies across restaurant price segments.

\- Identify orders with negative estimated margins.

\- Evaluate customer satisfaction levels.

\- Analyze the relationship between weather conditions and delivery performance.

\- Compare peak-hour and off-peak-hour operations.

\- Investigate the relationship between delivery duration and customer satisfaction.



\## 3. Dataset Description



Dataset: global\_food\_delivery\_enriched\_market\_2026.csv



| Attribute | Description |

|---|---|

| Total records | 8,000 |

| Original columns | 26 |

| Metropolitan cities | 12 |

| Cuisine categories | 7 |

| Order channels | 3 |

| Weather conditions | 4 |

| Restaurant price tiers | 3 |



The dataset contains financial, operational, geographical, and customer satisfaction information.



\## 4. Technologies Used



\- PostgreSQL 18

\- pgAdmin 4

\- SQL

\- CSV

\- Entity Relationship Diagram (ERD)

\- GitHub

\- Markdown



\## 5. Database Architecture



The database consists of 10 tables, including one raw staging table and nine relational tables.



| Table | Purpose |

|---|---|

| raw\_food\_delivery | Original imported dataset |

| cities | Metropolitan city information |

| cuisines | Cuisine categories |

| order\_channels | Available order channels |

| weather\_conditions | Weather categories |

| price\_tiers | Restaurant price segments |

| orders | Central order information |

| order\_financials | Financial information |

| delivery\_operations | Operational and delivery information |

| customer\_feedback | Customer ratings and satisfaction drivers |



The relational structure uses primary keys, foreign keys, unique constraints, and appropriate data types to maintain data integrity and reduce redundancy.



\## 6. Entity Relationship Diagram



!\[Database ERD](diagrams/food\_delivery\_erd.png)



The orders table serves as the central entity connecting reference tables with financial, operational, and customer feedback information.



The raw staging table is maintained separately to preserve the original imported data.



\## 7. SQL Implementation



The project demonstrates the following SQL concepts:



\### Data Definition Language (DDL)



\- CREATE TABLE

\- PRIMARY KEY

\- FOREIGN KEY

\- UNIQUE

\- NOT NULL

\- GENERATED AS IDENTITY



\### Data Manipulation Language (DML)



\- INSERT

\- UPDATE

\- DELETE

\- SELECT



\### Data Analysis



\- WHERE

\- ORDER BY

\- DISTINCT

\- GROUP BY

\- HAVING

\- COUNT

\- SUM

\- AVG

\- MIN

\- MAX

\- ROUND

\- CASE

\- FILTER



\### Joins



\- INNER JOIN

\- LEFT JOIN



\### Advanced SQL



\- Subqueries

\- Common Table Expressions (CTEs)

\- UNION

\- UNION ALL

\- INTERSECT

\- EXCEPT

\- ROW\_NUMBER()

\- RANK()

\- DENSE\_RANK()

\- PARTITION BY



\### Database Management and Optimization



\- CREATE VIEW

\- CREATE INDEX

\- EXPLAIN ANALYZE

\- Transactions

\- ROLLBACK



\## 8. Business Analysis



The project includes 20 analytical SQL queries.



| No. | Analysis |

|---|---|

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



\## 9. Key Business Findings



\### 9.1 Overall Performance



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



\### 9.2 City Performance



New York recorded the highest order volume with 1,010 orders and the highest total estimated margin of $10,695.70.



London achieved the highest average estimated margin per order at $11.27.



Seven cities performed above the overall average estimated margin of $10.79.



\### 9.3 Cuisine Performance



Burgers \& Fast Food was the most popular cuisine category, generating 1,788 orders and a total gross order value of $52,656.84.



Japanese \& Sushi achieved the highest average order value among cuisine categories at $32.04.



\### 9.4 Order Channel Performance



Online Delivery App accounted for 5,255 orders, representing 65.69% of all orders.



However, Dine-In POS achieved a higher average estimated margin of $13.94 compared with $9.57 for online delivery orders.



\### 9.5 Discount Strategy



Orders with low discounts achieved the highest average estimated margin of $15.50.



Orders with high discounts achieved a lower average estimated margin of $9.34.



Average customer ratings remained relatively similar across discount categories.



These findings suggest that larger discounts are not necessarily associated with higher customer satisfaction.



\### 9.6 Customer Satisfaction



| Satisfaction category | Orders | Percentage |

|---|---:|---:|

| Delighted | 2,349 | 29.36% |

| Satisfied | 4,071 | 50.89% |

| Neutral | 1,406 | 17.58% |

| Dissatisfied | 174 | 2.18% |



Approximately 80.25% of orders received a customer rating of at least four stars.



\### 9.7 Weather and Delivery Performance



Delivery orders during heavy rain or storms recorded an average delivery time of 24.13 minutes and an average customer rating of 3.86.



Under clear weather conditions, the average delivery time was 15.96 minutes and the average rating was 4.27.



Adverse weather conditions were associated with slower delivery and lower customer satisfaction.



\### 9.8 Peak-Hour Performance



| Metric | Off-Peak Hours | Peak Hours |

|---|---:|---:|

| Orders | 3,114 | 2,141 |

| Average preparation time | 15.89 min | 23.54 min |

| Average delivery time | 14.87 min | 20.49 min |

| Average fulfillment time | 30.76 min | 44.03 min |

| Average customer rating | 4.30 | 4.12 |



Peak-hour orders experienced longer fulfillment times and lower average customer ratings.



\### 9.9 Delivery Duration and Customer Satisfaction



| Delivery category | Average rating | Dissatisfaction rate |

|---|---:|---:|

| Fast Delivery | 4.36 | 0.40% |

| Standard Delivery | 4.29 | 1.37% |

| Slow Delivery | 3.79 | 9.93% |

| Very Slow Delivery | 3.09 | 32.62% |



Longer delivery durations were strongly associated with lower customer ratings and higher dissatisfaction rates within the dataset.



\### 9.10 Negative Margin Analysis



Out of 8,000 orders, 91 were classified as negative-margin orders.



These orders represented approximately 1.14% of the dataset.



Mumbai recorded the highest proportion of negative-margin orders at 1.83%.



\## 10. Business Recommendations



Based on the analytical findings, the following actions could be considered:



1\. Optimize delivery operations during peak hours.

2\. Improve delivery planning during adverse weather conditions.

3\. Evaluate discount strategies based on estimated margins rather than order volume alone.

4\. Monitor negative-margin orders and investigate their characteristics.

5\. Prioritize delivery speed as an important customer satisfaction indicator.

6\. Adapt promotional strategies to different restaurant price segments.

7\. Monitor high-value orders that receive lower customer ratings.



These recommendations should be validated using additional real-world business data before implementation.



\## 11. Analytical Views



Four analytical views were created to simplify reporting and support reusable analysis.



| View | Purpose |

|---|---|

| vw\_order\_details | Combined order-level information |

| vw\_city\_performance | City-level business indicators |

| vw\_delivery\_performance | Delivery operational analysis |

| vw\_financial\_performance | Financial and margin analysis |



\## 12. Query Performance Optimization



Seven additional indexes were created to support frequently used filtering and joining operations.



The database contains 21 indexes in total, including indexes automatically created for primary key and unique constraints.



Query performance was evaluated using EXPLAIN (ANALYZE, BUFFERS).



| Metric | Before Index | After Index |

|---|---:|---:|

| Execution time | 0.444 ms | 0.233 ms |

| Estimated total cost | 174.00 | 84.26 |

| Returned records | 297 | 297 |



Before index creation, PostgreSQL used a Sequential Scan.



After index creation, PostgreSQL used a Bitmap Index Scan combined with a Bitmap Heap Scan.



The observed execution time decreased by approximately 47.5% in this individual test.



Actual performance may vary depending on caching, planning overhead, hardware, and database workload.



\## 13. Data Integrity and Validation



Final database validation confirmed:



\- 10 database tables.

\- 4 analytical views.

\- 21 database indexes.

\- 8,000 original orders.

\- 8,000 unique joined orders.

\- 0 duplicate joined orders.

\- 0 missing corresponding order records.

\- 0 missing financial records.

\- 0 missing delivery operation records.

\- 0 missing customer feedback records.



\## 14. Project Structure



&#x20;   global-food-delivery-analysis/

&#x20;   |

&#x20;   |-- data/

&#x20;   |   |-- global\_food\_delivery\_enriched\_market\_2026.csv

&#x20;   |

&#x20;   |-- diagrams/

&#x20;   |   |-- food\_delivery\_erd.png

&#x20;   |

&#x20;   |-- docs/

&#x20;   |

&#x20;   |-- sql/

&#x20;   |   |-- 01\_data\_quality\_audit.sql

&#x20;   |   |-- 02\_database\_schema.sql

&#x20;   |   |-- 03\_data\_population.sql

&#x20;   |   |-- 04\_crud\_operations.sql

&#x20;   |   |-- 05\_basic\_business\_analysis.sql

&#x20;   |   |-- 06\_advanced\_business\_analysis.sql

&#x20;   |   |-- 07\_views\_and\_optimization.sql

&#x20;   |   |-- 08\_final\_validation.sql

&#x20;   |

&#x20;   |-- README.md



\## 15. How to Run the Project



1\. Install PostgreSQL and pgAdmin 4.

2\. Create a new PostgreSQL database.

3\. Open 01\_data\_quality\_audit.sql.

4\. Execute only the CREATE TABLE statement for raw\_food\_delivery.

5\. Import the CSV dataset using the pgAdmin Import/Export Data tool.

6\. Select CSV format, enable Header, use a comma delimiter, and select UTF-8 encoding.

7\. Execute the remaining data quality audit queries.

8\. Execute SQL scripts 02 through 08 in numerical order.

9\. Review the analytical results and final validation outputs.



The original development database was named hr.



Use a fresh database when reproducing the project to avoid conflicts with existing tables and records.



\## 16. Project Limitations



\- The dataset's original provenance and collection methodology have not been independently verified.

\- Estimated restaurant margins should not be interpreted as audited accounting profits.

\- The dataset does not contain order dates, preventing time-series analysis.

\- Individual customer and restaurant identifiers are unavailable.

\- Observed relationships represent associations and do not establish causation.

\- Delivery-specific analyses exclude dine-in and takeaway orders.

\- Index performance results are based on an individual execution test.



\## 17. Conclusion



This project demonstrates the complete workflow of a relational database analytics project, from raw data preparation and database design to advanced SQL analysis, performance optimization, and business interpretation.



The results highlight the importance of operational efficiency, customer satisfaction, and financially sustainable discount strategies.



\## 18. Author



Nurdana Soltanova



Database Systems — Final Project



