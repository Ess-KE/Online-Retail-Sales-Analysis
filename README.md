# Online Retail Sales Analysis
## Project Overview

This project analyzes transactional sales data from a UK-based online retailer to uncover customer purchasing patterns, product performance, revenue trends, and country-level sales performance.

The project follows a complete analytics workflow, including:
Dataset Understanding,
Data Cleaning,
Exploratory Data Analysis (EDA),
Dashboard Development,
Business Insight Generation.

## Tools Used
PostgreSQL,
Power BI,
SQL.

## Dataset Overview
The dataset contains over 500,000 retail transactions and includes:
Invoice Number,
Stock Code,
Product Description,
Quantity Purchased,
Invoice Date,
Unit Price,
Customer ID,
Country.

## Data Cleaning Highlights

The dataset contained several real-world data quality challenges that required investigation before making cleaning decisions.

## Missing Values
1,454 missing product descriptions and
135,080 missing customer IDs

- These records were retained because they represented valid business transactions and could not be reliably inferred.

## Business Transaction Investigation

The dataset contained:
Cancellation invoices beginning with "C",
Negative quantities representing returns and adjustments,
Non-standard stock codes such as POST, DOT, M, D, and CRUK, and
Zero-value transactions linked to samples, promotions, and operational activities.

- These records were investigated and retained because they represented legitimate business events rather than data entry errors.

## Duplicate Handling
4,879 duplicate groups identified and 
5,268 duplicate rows removed after validation.

## Formatting Standardization
Removed leading and trailing spaces from product descriptions.
Investigated inconsistent casing patterns.

- Retained business-specific naming conventions where appropriate.

## Dashboard Preview
<img width="1424" height="799" alt="image" src="https://github.com/user-attachments/assets/574f4dd3-3e40-4dcf-81e8-86dee9a194c9" />

## Exploratory Data Analysis

The following analyses were performed:

- Analyzed sales performance over time to identify seasonality and growth patterns.
- Evaluated which countries generated the highest revenue.
- Identified products with the highest quantity sold.
- Measured product popularity using purchase frequency.
- Analyzed customer spending patterns and identified top revenue-generating customers.

## Key Findings
- Revenue peaked in November, indicating strong year-end sales activity.
- The United Kingdom generated the majority of total revenue.
- WHITE HANGING HEART T-LIGHT HOLDER was the most frequently purchased product.
- PAPER CRAFT, LITTLE BIRDIE recorded the highest quantity sold.
- Revenue was concentrated among a relatively small group of high-value customers.

## Project Files
- <a href="https://github.com/Ess-KE/Online-Retail-Sales-Analysis/blob/main/Online_Retail%20Final%20Script.sql">Online Retail SQL Script</a>
  
- <a href="https://github.com/Ess-KE/Online-Retail-Sales-Analysis/blob/main/Online%20Retail%20Analysis%20Documentation.pdf">Online Retail Documentation</a>
  
- <a href="https://github.com/Ess-KE/Online-Retail-Sales-Analysis/blob/main/Online_Retail_Dashboard.pbix">Power BI Dashboard</a>
  
- <a href="https://github.com/Ess-KE/Online-Retail-Sales-Analysis/blob/main/Online_Retail_img.pdf">Dashboard Image</a>

- <a href="https://github.com/Ess-KE/Online-Retail-Sales-Analysis/blob/main/Online%20Retail%20Summary%20Report.pdf">Summary Report</a>

## Skills Demonstrated
- SQL Querying
- Data Cleaning
- Data Validation
- Duplicate Handling
- Exploratory Data Analysis
- Business Intelligence
- Power BI Dashboard Development
- Business Insight Generation






















