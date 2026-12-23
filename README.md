# Accounts Receivable and Sales Analysis (SQL)

## Project Overview
This project analyzes **Accounts Receivable and Sales** data using **SQL** to evaluate billing performance, track invoice payments, calculate pending balances, and generate actionable financial insights for business decision-making.

## Database Schema
The analysis is built on a 4-table relational database:
- **`customers`**: Customer details, city, and segment (`Retail` vs. `Corporate`)
- **`invoices`**: Invoice amounts, invoice dates, due dates, customer IDs, and sales rep IDs
- **`payments`**: Payment amounts, dates, and payment modes (`Cash`, `UPI`, `Bank`)
- **`sales_reps`**: Sales representative details and assigned regions (`North`, `South`, `East`, `West`)

## Objectives
- Design and connect relational tables for customers, invoices, payments, and sales reps.
- Analyze sales performance across cities, regions, and sales representatives.
- Track paid, unpaid, and partially paid invoices and calculate pending balances.
- Apply SQL techniques including `JOIN`, `GROUP BY`, `COALESCE()`, CTEs (`WITH`), window functions (`RANK() OVER()`), and stored procedures.

## Key Insights
- **Top Billing City:** **Mumbai** generated the highest total billing at **₹14,22,000**, followed by **Bengaluru** (**₹11,20,000**) and **Nagpur** (**₹10,54,000**).
- **Highest Outstanding Balance:** **Mumbai** also holds the largest unpaid balance at **₹7,23,200**, while **Delhi** and **Chennai** have **₹0** outstanding.
- **Top Sales Representative:** **Rep_1 (West)** ranked #1 in sales with **₹13,69,000**, followed by **Rep_4 (North)** at **₹9,03,000**.
- **Payment Mode Breakdown:** **Cash** accounted for the highest collection (**₹17,91,800** across 18 payments), ahead of **UPI** (**₹12,86,800**) and **Bank** (**₹11,79,300**).

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## SQL Queries
This project includes 12 SQL queries covering:
- SELECT and WHERE
- ORDER BY and BETWEEN
- JOIN and GROUP BY
- Aggregate Functions (COUNT, SUM)
- HAVING
- CTE and COALESCE
- Stored Procedures
- Window Functions (RANK)
  
## Project Presentation
View the full SQL queries, outputs, and slides here: [Accounts Receivable and Sales Analysis (PDF)](ACCOUNTS_RECEIVABLE_AND_SALES_ANALYSIS_SQL_project_corrected%20(1).pdf)

## SQL Queries
You can view all 12 SQL queries used in this project here:
[View SQL Queries](./Accounts_Receivable_Sales_Analysis.sql)
