# 🍕 The Great Pizza Analytics Challenge (IDC 21-Day SQL Challenge Mini-Project)

## Overview

This repository contains all the SQL scripts and files generated for the **Mini-Project** of the **Indian Data Club's 21 Days SQL Challenge**. This challenge, known as **The Great Pizza Analytics Challenge**, tasked me with transforming raw pizza sales data into actionable business insights, practicing advanced SQL concepts learned up to Day 15.

The project involved a comprehensive analysis of a multi-table schema (`orders`, `pizzas`, `pizza_types`, `order_details`) to answer 16 specific business questions covering sales performance, data quality, and relational analysis.

---

## 🎯 Key Analytical Objectives

The goal was to move beyond simple filtering and aggregation to perform complex relational analysis, including:

1.  **Sales Performance:** Calculating total order value, quantity sold per category, and identifying high-performing categories (`GROUP BY`, `SUM`, `HAVING`).
2.  **Relational Analysis:** Mastering various join types, including `INNER JOIN`, `LEFT JOIN` (to identify pizzas that were *never* ordered), and a strategic **`SELF JOIN`** (to analyze price differences between different pizza sizes).
3.  **Data Quality & Logic:** Utilizing functions like **`COALESCE`** for graceful NULL handling and **`LIKE`** for pattern matching.

---

## 🗂️ Repository Structure

| File Name | Description |
| :--- | :--- |
| `README.md` | This overview file. |
| `Sathya_R_V_IDC_Pizza_Submission.csv` | The final submission file containing all 16 analytical queries. |
| `Queries_for_pizza_challenge.sql` | Contains the 16 tested SQL queries for easy viewing. |
| `Creating_tables_for_pizza_challenge.sql` | The MySQL-compatible `CREATE TABLE` statements for setting up the schema. |
| `Inserting_values_for_pizza_challenge.sql` | The massive script containing all the `INSERT` statements to populate the tables. |

---

## 🛠️ Setup and Replication

This project was built and tested using **MySQL Workbench**.

### Prerequisites

* A running **MySQL** server instance.
* MySQL Workbench or a similar client.

### Steps to Run Locally

1.  **Create Schema:** Create an empty database (schema) named `idc_pizza`.
2.  **Run Creation Script:** Execute the commands in **`Creating_tables_for_pizza_challenge.sql`** to build the four empty tables. (Note: This script has been adjusted for MySQL compatibility, removing `WITHOUT TIME ZONE`.)
3.  **Run Insertion Script:** Execute the commands in **`Inserting_values_for_pizza_challenge.sql`** to populate the tables with sales data.
4.  **Run Analysis:** Execute the queries from **`Queries_for_pizza_challenge.sql`** to reproduce the analytical results.

---

## 🤝 Connect

I'm currently participating in the **Indian Data Club 21 Days SQL Challenge** and frequently share my progress on LinkedIn.

* **LinkedIn Post:** [www.linkedin.com/in/sathya-r-v-2ba818327](www.linkedin.com/in/sathya-r-v-2ba818327)
* **My GitHub Profile:** [https://github.com/zylan07](https://github.com/zylan07)

**#SQLWithIDC**
