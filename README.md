# SQL-Final-Project
This is the final project for my SQL certification class, using the data of a fake ski company.
## Description
The goal of this project was to provide an effective overview of the skills learned in the SQL class through practical application using a dataset that simulates a real-life work environment.
## Data Structure Overview
The data is of a fake ski company meant to simulate a real-life company, with a quantity of data meant to simulate the size of real company data. The data is structured in 5 tables, connected with keys to enable joining, like real data would. The ERD is provided below, for reference.
<img width="448" height="789" alt="SQL Final Project Data 1" src="https://github.com/user-attachments/assets/cb710c6e-8e09-4fec-811a-ba7d977ecbff" />
<img width="439" height="751" alt="SQL Final Project Data 2" src="https://github.com/user-attachments/assets/a765c4dc-6b80-441f-985a-2a71ed4eaf06" />
## Summary of Queries
--Query 1--
--This query is intended to find the profits of the ski company, year by year--

Query 1 utilizes sub-queries, partitions, and aggregations to find the weekly revenue and cumulative revenue of the company.

--Query 2--
--This query is intended to rank the top 10 products by profit--

Query 2 utilizes window functions, sub-queries, and joins to find the top 10 products sold by the ski company.

--Query 3--
--This query is intended to find the monthly profits and compare them to determine whether the company is making a profit--

Query 3 utilizes multiple sub-queries and the lag function to find the monthly revenue of the company and comparing it to the previous month.

--Query 4--
--This query is intended to compare the stores in the different regions to determine which store is doing the best--

Query 4 utilizes basic functions and aggregations to compare the different store locations owned by the company to determine which is doing the best.

--Query 5--
--This query is intended to check the inventory for each product to determine whether or not it needs to be restocked--

Query 5 utilizes multiple sub-queries, multiple joins, and a case function to determine which items need a restock for the company.
## Key Insights
The company is failing to make a profit each year, spending more money than they are making, so the company needs to focus on increasing profit margins and reducing the cost of goods sold.

The company is generally losing money from month to month, with the exception of August and December, so the company should focus on increasing sales during those months, and lowing the amount of inventory during other months.

There are many stores that have sold few items over the past few years, so the company should shut down those stores and focus on the ones that are making more significant sales.

The company has many items that are out of stock and many others that have full stock, so the company needs to focus on only purchasing items that have little stock and are being sold often.

The company has some items that are making significant profits, so the company should focus on selling those and not sell any products that are losing money.
