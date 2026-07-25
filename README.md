# Customer Behavior Analysis

An end-to-end retail customer analysis project built with Python, MySQL, SQL, and Power BI.

> **Learning-project disclosure:** This project is based on the public repository [amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI). I independently configured the environment, cleaned and loaded the data into MySQL, rebuilt the Power BI dashboard, and added the extension analyses documented below.

## Business Objective

Analyze retail customer behavior to understand revenue contributors, customer segments, subscription adoption, discount usage, payment preferences, and shipping behavior.

## Dataset

- 3,900 customer-level records
- 18 source fields, including demographics, category, purchase amount, subscription status, discounts, payment method, and shipping type
- Each row represents one customer record in this sample, not a transactional order history

## Tools

- **Python / Pandas:** data loading, cleaning, feature engineering, and exploratory analysis
- **MySQL 8:** cleaned-data storage and SQL analysis
- **SQL:** business questions, aggregation, segmentation, and window functions
- **Power BI:** interactive dashboard with gender and category slicers

## Workflow

```text
CSV data
  -> Python cleaning and feature engineering
  -> MySQL data loading
  -> SQL business analysis
  -> Power BI dashboard
```

## Data Preparation

The Python workflow:

1. Loads `customer_shopping_behavior.csv` with Pandas.
2. Checks data types and missing values.
3. Fills missing review ratings with the median rating within each category.
4. Standardizes column names to snake_case.
5. Creates `age_group` using age quartiles.
6. Converts purchase frequency to a days-based feature.
7. Removes the duplicated `promo_code_used` field after validation.

## Key Findings

- **Revenue by category:** Clothing is the largest revenue contributor, followed by Accessories, Footwear, and Outerwear.
- **Age groups:** Young Adult customers contribute the highest total purchase amount in the sample.
- **Subscription:** Subscription users represent about 27% of customers. Their average purchase amount ($59.49) is slightly below that of non-subscribers ($59.87).
- **Shipping:** Express shipping has a slightly higher average purchase amount than Standard shipping, but the difference is small.
- **Discounts:** Customers without discounts have a slightly higher average purchase amount ($60.13 vs. $59.28) and average review rating (3.76 vs. 3.74). This is an association, not causal evidence.
- **Payment methods:** Credit Card produces the highest total revenue ($40,310), while Debit Card has the highest average purchase amount ($60.92).

## Personal Extension Analyses

In addition to the original learning workflow, I added and validated three analyses in both SQL and Pandas:

1. **Gender x category spend** — average purchase amount and customer count by category and gender.
2. **Payment-method performance** — customer count, average purchase amount, and total revenue by payment method.
3. **Discount-effect analysis** — customer count, purchase amount, review rating, and revenue for discount users versus non-discount users.

## Project Files

| File | Description |
| --- | --- |
| `my_customer_behavior_analysis.ipynb` | Personal Python analysis notebook with extension analyses |
| `my_customer_behavior_queries.sql` | Personal MySQL query script, including Q11-Q13 extensions |
| `my_customer_behavior_dashboard.pbix` | Personal interactive Power BI dashboard |
| `customer_shopping_behavior.csv` | Source dataset |

## Reproduce Locally

1. Install Python 3.13+ and required packages:

   ```powershell
   python -m pip install pandas numpy matplotlib seaborn sqlalchemy pymysql ipykernel
   ```

2. Open `my_customer_behavior_analysis.ipynb` in VS Code and run the cleaning cells.
3. Create a MySQL database named `customer_behavior`:

   ```sql
   CREATE DATABASE customer_behavior;
   ```

4. In the notebook, enter your own local MySQL credentials and load the cleaned `customer` table.
5. Run `my_customer_behavior_queries.sql` in MySQL Workbench.
6. Open `my_customer_behavior_dashboard.pbix` in Power BI Desktop.

## Notes and Limitations

- This is a public learning dataset and should not be treated as real production data.
- The data is customer-level and does not contain detailed order timestamps; therefore, it is not suitable for true retention, cohort, or time-series analysis.
- Do not commit database passwords, connection strings, or local credential files.

## Reference

- Original public learning repository: [amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI](https://github.com/amlanmohanty1/customer-trends-data-analysis-SQL-Python-PowerBI)
- Original repository license: MIT
