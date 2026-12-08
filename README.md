
# Retail Sales Analysis Using SQL

## Project Overview

This project focuses on analyzing retail sales data using SQL Server. The goal is to clean the data, explore customer purchasing behavior, analyze sales performance, and answer important business questions using SQL queries.

The project uses two main tables:

- **Customers** – Contains customer information such as Customer ID, Name, Email, Phone, and Country.
- **Orders** – Contains order information such as Order ID, Customer ID, Book ID, Order Date, Quantity, and Total Amount.

The analysis helps understand customer spending patterns, sales revenue, order trends, and customer distribution across countries.

## Tools & Technologies

- SQL Server
- SQL
- SQL Server Management Studio (SSMS)

## SQL Concepts Used

This project demonstrates the following SQL concepts:

- SELECT statements
- WHERE conditions
- NULL value handling
- DELETE statements
- GROUP BY and HAVING
- Aggregate functions (COUNT, SUM, AVG)
- INNER JOIN and LEFT JOIN
- Common Table Expressions (CTEs)
- Window functions
- DENSE_RANK()
- Subqueries
- Date functions
- TOP clause
- TRY_CONVERT()
- EOMONTH()

## Data Cleaning

The project includes basic data-cleaning operations:

- Identifying NULL values in the Customers table
- Identifying NULL values in the Orders table
- Removing records containing NULL values from selected columns

These steps help prepare the data for analysis.

## Business Questions Answered

The SQL queries explore the following business questions:

1. Identify duplicate email addresses.
2. Identify duplicate customer names.
3. Find customers from India.
4. Find orders placed during 2024.
5. Find orders with a total amount greater than 500.
6. Calculate the number of customers in each country.
7. Find orders where the quantity is greater than 5.
8. Identify the top 10 customers based on total spending.
9. Find customers who have never placed an order.
10. Identify the top 10 books based on quantity sold and revenue.
11. Rank customers based on their total spending.
12. Calculate the average order value for each customer.
13. Find customers whose total spending is greater than the average customer spending.
14. Identify customers who have placed more than 3 orders.
15. Find the country generating the highest revenue.
16. Calculate monthly revenue and the total number of orders for each month.

## Key Analysis Areas

### Customer Analysis

- Customer distribution by country
- Duplicate customer records
- Customers who have never placed an order
- Customer spending behavior
- Customer order frequency

### Sales Analysis

- Total revenue
- High-value orders
- Monthly revenue trends
- Revenue by country
- Quantity sold by book

### Business Insights

The queries are designed to help identify:

- High-spending customers
- Countries contributing to revenue
- Customer purchasing patterns
- Books with high sales volume
- Monthly sales performance
- Customers who may require further engagement

## Project Structure

```text
Retail-Sales-Analysis/
│
├── REATAIL SALES QUEIRIES.sql
└── README.md
```

## How to Run the Project

1. Download or clone this repository.
2. Open SQL Server Management Studio (SSMS).
3. Connect to your SQL Server instance.
4. Open the SQL file.
5. Make sure the `sales` database exists and contains the required Customers and Orders tables.
6. Execute the queries to perform the analysis.

## Conclusion

This project demonstrates how SQL can be used to clean, explore, and analyze retail sales data.

It provides practical experience with data manipulation, joins, aggregations, ranking, and date-based analysis while answering real-world business questions.

The project is a part of my SQL learning journey and portfolio development.

---



**Project:** Retail Sales Analysis Using SQL
