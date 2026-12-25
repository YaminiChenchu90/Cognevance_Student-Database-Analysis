# Project Report: Student Database Analysis
**Objective:** store student, course, marks and attendance data and report on performance with SQL.

**Data (synthetic):** 60 students, 5 courses, 240 marks rows, 240 attendance rows.

| Query | What it does |
|---|---|
| Q1 to Q3 | Filters by city, sorts by marks, searches by name |
| Q4 | COUNT, SUM, AVG, MAX, MIN |
| Q5, Q6 | Joins tables; course averages and pass counts |
| Q7 | Top 10 students |
| Q8 | Students below 75% attendance |
| Q9 | Counts students above the overall average (subquery) |

**Results:** the average mark is 65.88 (range 30 to 99). The top student averages 89.00. 9 students are below 75% attendance and could be followed up. 28 students are above the overall average. Full output: [query_outputs.txt](../outputs/query_outputs.txt).

**Testing:** all scripts ran on MySQL 8.0 (Linux).
