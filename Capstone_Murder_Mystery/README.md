# 🔪 Capstone Project: SQL Murder Mystery - "Who Killed the CEO?"

## 📝 Table of Contents

1.  [Mission Briefing](#1-mission-briefing)
2.  [The Scenario](#2-the-scenario)
3.  [Data Schema and Tables](#3-data-schema-and-tables)
4.  [Investigation Flow and Clues](#4-investigation-flow-and-clues)
5.  [Solution Log and Conclusion](#5-solution-log-and-conclusion)

---

## 1. Mission Briefing

This project served as the Capstone for the Indian Data Club's 21-Day SQL Challenge, designed to assess the application of all skills learned (Joins, Subqueries, Aggregation, Filtering, and Logical Reasoning) to solve a complex, multi-layered data puzzle.

The objective is to act as the lead data analyst, utilizing SQL to analyze the company's internal databases to answer three key questions: **Who**, **Where/When**, and **How** the crime was committed.

---

## 2. The Scenario

The CEO of TechNova Inc. was found dead in their office on **October 15, 2025, at 9:00 PM (21:00:00)**.

You must use SQL queries to uncover the hidden truth within the company's keycard logs, phone call records, alibis, and physical evidence.

---

## 3. Data Schema and Tables

The investigation relies on the following five interconnected tables:

| Table Name | Description | Key Columns |
| :--- | :--- | :--- |
| `employees` | Employee details (Name, Role, Dept). | `employee_id` |
| `keycard_logs` | Logs of employees entering/exiting rooms. | `employee_id`, `room`, `entry_time` |
| `calls` | Records of phone communication. | `caller_id`, `receiver_id`, `call_time` |
| `alibis` | Employees' claimed locations at a specific time. | `employee_id`, `claimed_location` |
| `evidence` | Physical evidence found at various locations. | `room`, `description` |

---

## 4. Investigation Flow and Clues

The investigation must proceed logically, using the output of one query to form the criteria for the next.

| Step | Objective | Key SQL Concepts |
| :--- | :--- | :--- |
| **1-2** | Identify initial suspects at the crime scene. | `WHERE`, `BETWEEN`, `JOIN` |
| **3** | Cross-check alibis with actual logs. | `JOIN`, `WHERE` (Finding the contradiction) |
| **4** | Investigate suspicious calls. | `UNION` / `WHERE` (Filtering the timeline) |
| **5-6** | Match evidence and infer the method. | `JOIN`, `WHERE` (Connecting role and method) |

---

## 5. Solution Log and Conclusion

The full step-by-step SQL solution, findings, and final conclusion are available in the dedicated log file.

**[Click here to view the full SOLUTION LOG](SOLUTION_LOG.md)** 
