# Task BE08 — SQL Queries, Joins, and Database Operations

This project builds on the **School Management System** database designed in Task BE07 (`school_management_db`) and implements all 16 SQL requirements: CRUD operations, filtering, sorting, joins, aggregations, subqueries, transactions (`START TRANSACTION` / `ROLLBACK` / `COMMIT`), DDL (`ALTER TABLE`, `DROP TABLE`), and `EXPLAIN` index analysis.

---

## Project Structure

| File | Description |
|---|---|
| [schema.sql](schema.sql) | Base `school_management_db` DDL from BE07 (`teachers`, `students`, `courses`, `classes`, `enrollments`, `student_attendance`). |
| [be08_queries.sql](be08_queries.sql) | Complete SQL script implementing Requirements **1 through 16** in numbered order. |
| [task_be08.txt](task_be08.txt) | Original assignment instructions and requirements. |

---

## Assignment Requirements Coverage

| # | Requirement | Implemented In |
|---|---|---|
| 1 | Insert at least 20 students | [be08_queries.sql](be08_queries.sql) (`22` students inserted) |
| 2 | Insert teachers and courses | [be08_queries.sql](be08_queries.sql) (`5` teachers, `5` courses, `6` classes) |
| 3 | Enroll students in different courses | [be08_queries.sql](be08_queries.sql) (`23` enrollments + `26` attendance records) |
| 4 | Display all students | `SELECT ... ORDER BY` and `LIMIT / OFFSET` pagination |
| 5 | Search students by name and email | `WHERE`, `AND`, `OR`, `LIKE`, plus `IN`, `BETWEEN`, `IS NULL` |
| 6 | Display students enrolled in a specific course | Multi-table `INNER JOIN` filtered on `c.course_code = 'CS-101'` |
| 7 | Display students along with their course names using JOIN | `INNER JOIN` and `RIGHT JOIN` across `students`, `enrollments`, `classes`, `courses`, `teachers` |
| 8 | Display courses along with the number of enrolled students | `LEFT JOIN` + `COUNT(DISTINCT e.student_id)` + `GROUP BY` |
| 9 | Find courses with more than five enrolled students | `GROUP BY` + `HAVING COUNT(DISTINCT e.student_id) > 5` (`CS-101`: 9, `CS-202`: 7) |
| 10 | Calculate average student attendance | Overall `AVG()` rate (`73.08%` attended, `65.38%` strict present) + per-student breakdown with `MIN()`/`MAX()` |
| 11 | Find students who are not enrolled in any course | `LEFT JOIN enrollments ... WHERE e.id IS NULL` |
| 12 | Update student information | `UPDATE students SET ... WHERE roll_number = 'STD-2026-003'` |
| 13 | Delete a test student | `DELETE FROM students WHERE roll_number = 'STD-2026-022'` |
| 14 | Demonstrate a transaction with rollback | `START TRANSACTION ... UPDATE ... ROLLBACK` (plus a `COMMIT` example) |
| 15 | Write at least two subqueries | 3 subqueries: scalar (`AVG`), `IN`, and correlated `SELECT` counts |
| 16 | Compare a query with and without an appropriate index using `EXPLAIN` | `EXPLAIN` on `students.date_of_birth` before and after `CREATE INDEX idx_students_dob` |

---

## Requirement 16: `EXPLAIN` With vs. Without Index

In [schema.sql](schema.sql), `students.date_of_birth` has no index initially. Running the range query:

```sql
EXPLAIN
SELECT id, roll_number, first_name, last_name, date_of_birth
FROM students
WHERE date_of_birth BETWEEN '2003-01-01' AND '2003-12-31';
```

* **Before creating the index:** MySQL performs a **full table scan** (`type: ALL`, `possible_keys: NULL`, `key: NULL`), inspecting every row in `students`.
* **After running `CREATE INDEX idx_students_dob ON students (date_of_birth);`:** MySQL switches to an **index range scan** (`type: range`, `possible_keys: idx_students_dob`, `key: idx_students_dob`), reading only matching B-Tree index entries rather than scanning the entire table.

---

## How to Run in MySQL

### Option 1: MySQL CLI
```bash
mysql -u root -p < schema.sql
mysql -u root -p < be08_queries.sql
```

### Option 2: MySQL Workbench / phpMyAdmin
1. Execute [schema.sql](schema.sql) to create a clean `school_management_db` database.
2. Execute [be08_queries.sql](be08_queries.sql) (all queries are ordered cleanly from Requirement 1 to 16).
