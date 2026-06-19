# Zepto Productt Data - SQL Analysis Project
📌 Project Overview

This project involves end-to-end SQL-based data cleaning and analysis on a real-world Zepto product dataset. The goal was to explore product pricing, discount patterns, inventory availability, and category-level insights to support data-driven business decisions.

Tool Used: MySQL

Dataset: Zepto product listings (zepto_v2)

Skills Demonstrated: Data Cleaning, Exploratory Data Analysis (EDA), Aggregations, CASE statements, Window Functions


🧹 Data Cleaning Steps

Renamed incorrectly encoded column (ï»¿Category → category)
Added a unique primary key (ID) to the table
Checked for and handled NULL values across all key columns
Identified and deleted records where MRP = 0 (invalid entries)
Converted MRP and Discounted Selling Price from paise to rupees (divided by 100)
Disabled and re-enabled SQL safe mode to perform bulk delete operations

💡 Key Insights


Several high-value products (MRP > ₹300) were found to be out of stock, representing potential lost revenue
Some categories consistently offered higher average discounts, making them more attractive to price-sensitive customers
Price-per-gram analysis helped identify best value products for weight-conscious shoppers
Estimated revenue calculation revealed top-performing categories by inventory value



📁 Project Structure

zepto-sql-analysis/
│
├── zepto_SQl_project.sql     # Complete SQL script with cleaning + analysis
├── zepto_v2.csv              # zepto dataset
└── README.md                 # Project documentation


🛠️ How to Run


Import the zepto_v2 dataset into MySQL
Create a database: CREATE DATABASE zepto;
Use the database: USE zepto;
Run the SQL script: zepto_SQl_project.sql



👩‍💻 Author

Sumayya F Darugar

📧 sumayyadarugar29@gmail.com
