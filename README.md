# SQL-for-Data-Analysis
The goal of this project is to analyse Monday Coffee's sales data, a company that has been selling its products online since January 2023, and to recommend the top three major cities in India for opening new coffee shop locations based on consumer demand and sales performance.

Activities Completed

Activity 1 — Data Loading & Preprocessing

Imported Monday Coffee's raw sales dataset into a relational database
Inspected table structures, column data types, and row counts
Identified and handled NULL values, duplicates, and inconsistent entries
Standardised date formats and categorical fields for consistency
Validated data integrity across all tables before proceeding to analysis


Activity 2 — Data Transformation & Integration

Transformed raw sales records into structured, analysis-ready tables
Created derived columns such as revenue, order value, and time-based fields (month, quarter, year)
Joined multiple tables to integrate customer, product, and sales data into a unified view
Used CTEs (Common Table Expressions) and subqueries to build reusable data layers
Filtered and segmented data by city, product, and time period for targeted analysis


Activity 3 — Analysis & Aggregation

Performed city-level aggregation to compare sales volume, revenue, and order frequency
Analysed consumer demand trends across different cities and product categories
Calculated key metrics including:

📦 Total Orders per City
💰 Total Revenue per City
📈 Average Order Value
🔁 Repeat Customer Rate
📅 Monthly and Quarterly Sales Trends


Used GROUP BY, HAVING, RANK(), and window functions to rank and compare city performance
Identified high-demand cities based on consistent growth in online orders


Activity 4 — Decision Making & Recommendations

Synthesised analytical findings to evaluate each city's potential for a physical coffee shop
Applied weighted ranking logic based on:

Sales volume and revenue contribution
Consumer demand growth over time
Order frequency and customer retention signals


Recommended the top 3 cities in India for new Monday Coffee shop locations backed by data evidence
Presented findings in a clear, stakeholder-ready format with supporting SQL queries
