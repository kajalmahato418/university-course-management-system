<div align="center">

# 🎓 University Course Management System

### A relational MySQL project for managing students, courses, instructors and enrollments

</div>

---

## 📑 Table of Contents

- [📖 Project Description](#-project-description)
- [🗂️ Database Schema](#️-database-schema)
- [🧬 ER Diagram](#-er-diagram)
- [📦 Sample Data Overview](#-sample-data-overview)
- [✨ Features](#-features)
- [🛠️ Technologies Used](#️-technologies-used)
- [🚀 How to Run / Installation](#-how-to-run--installation)
- [📁 Project Structure](#-project-structure)
- [📚 What I Learned](#-what-i-learned)
- [👩‍💻 Author](#-author)

---

## 📖 Project Description

**UniversityDB** is a relational database built in **MySQL** to manage the core data of a university:

| | |
|---|---|
| 👨‍🎓 | Which students are enrolled |
| 🏛️ | Which departments exist |
| 📘 | Which courses each department offers |
| 👨‍🏫 | Which instructors belong to which department |
| 📝 | Which students are enrolled in which courses |

The project starts with schema design (tables, primary keys, foreign keys and constraints), loads sample data, and then solves **16 SQL tasks** covering CRUD, joins, subqueries, string and date functions, window functions and the `CASE` expression.

---

## 🗂️ Database Schema

| Table | Purpose | Key Columns |
|---|---|---|
| 👨‍🎓 **Students** | Student personal details | `StudentID` (PK), `FirstName`, `LastName`, `Email` (UNIQUE), `BirthDate`, `EnrollmentDate` |
| 🏛️ **Departments** | University departments | `DepartmentID` (PK), `DepartmentName` (UNIQUE) |
| 📘 **Courses** | Courses offered | `CourseID` (PK), `CourseName`, `DepartmentID` (FK), `Credits` |
| 👨‍🏫 **Instructors** | Teaching staff | `InstructorID` (PK), `FirstName`, `LastName`, `Email` (UNIQUE), `DepartmentID` (FK), `Salary` |
| 📝 **Enrollments** | Links students to courses | `EnrollmentID` (PK), `StudentID` (FK), `CourseID` (FK), `EnrollmentDate` |

### 🔗 Relationships

- One **Department** → many **Courses**
- One **Department** → many **Instructors**
- One **Student** ↔ many **Courses** (many-to-many through `Enrollments`)

---

## 🧬 ER Diagram

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : employs
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : has

    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        date BirthDate
        date EnrollmentDate
    }
    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName UK
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        int DepartmentID FK
        decimal Salary
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

> The diagram renders automatically on GitHub.

---

## 📦 Sample Data Overview

| Table | Initial Records |
|---|---|
| 👨‍🎓 Students | 14 |
| 🏛️ Departments | 2 |
| 📘 Courses | 5 |
| 👨‍🏫 Instructors | 4 |
| 📝 Enrollments | 18 |

> Extra records were added beyond the project's sample rows so that queries such as "courses with more than 5 students" and "courses with more than 10 students" return meaningful results.

---

## ✨ Features

### 🏗️ Database Design
- Database and table creation with `CREATE DATABASE` and `CREATE TABLE`
- Primary keys with `AUTO_INCREMENT`
- Foreign key relationships between tables
- `NOT NULL`, `UNIQUE` and `CHECK` constraints (for example, unique emails and credits greater than 0)
- A `Salary` column in `Instructors`, added to support the maximum-salary query

### 🔄 CRUD Operations
| Operation | SQL Command | Applied To |
|---|---|---|
| ➕ Create | `INSERT` | All 5 tables |
| 👁️ Read | `SELECT` | All 5 tables |
| ✏️ Update | `UPDATE` | All 5 tables |
| 🗑️ Delete | `DELETE` | All 5 tables |

### 📊 Queries and Analysis
- 🔍 Filtering with `WHERE` and `YEAR()` (students who enrolled after 2022)
- 🔗 `JOIN` with `LIMIT` (courses offered by the Mathematics department)
- 📈 `GROUP BY` with `HAVING` (courses with more than 5 students)
- 🤝 Students enrolled in **both** courses (`HAVING COUNT(DISTINCT ...) = 2`)
- ↔️ Students enrolled in **either** course (`IN` with `DISTINCT`)
- 🧮 Aggregate functions: `AVG()`, `MAX()`, `COUNT()`
- 💰 Maximum instructor salary in the Computer Science department
- 🏛️ Number of students in each department (using `LEFT JOIN`)
- 🔗 `INNER JOIN` and `LEFT JOIN` across multiple tables
- 🪆 Subquery with the `IN` operator (students in courses with more than 10 students)
- 🔤 String and date functions: `CONCAT()`, `YEAR()`, `DATE_SUB()`, `CURDATE()`
- 📉 Window function: running total using `SUM(COUNT(...)) OVER (ORDER BY ...)`
- 🏷️ Conditional labelling with `CASE` (Senior / Junior students)

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| 🐬 **MySQL 8.0+** | Relational database management system |
| 📜 **SQL** | Data definition, manipulation and querying |
| 🖥️ **MySQL Workbench** | Running the script and viewing results |
| 💻 **VS Code** | Writing and editing the SQL script and README |
| 🐙 **Git and GitHub** | Version control and project hosting |

> ⚠️ Window functions need **MySQL 8.0 or higher**.

---

## 🚀 How to Run / Installation

### 1️⃣ Prerequisites
- Install [MySQL Server](https://dev.mysql.com/downloads/mysql/) (version 8.0 or higher)
- Install [MySQL Workbench](https://dev.mysql.com/downloads/workbench/) (optional, but recommended)

### 2️⃣ Clone the repository
```
git clone https://github.com/kajalmahato418/university-course-management-system.git
cd university-course-management-system
```

### 3️⃣ Run the SQL script

**Option A: MySQL Workbench**
1. Open MySQL Workbench and connect to your local server.
2. Go to **File → Open SQL Script** and select `university_data.sql`.
3. Click the ⚡ lightning bolt icon to execute the script.
4. Run each query one at a time (select it and press `Ctrl + Enter`) to see its result.

**Option B: Command line**
```bash
mysql -u root -p < university_data.sql
```

### 4️⃣ Verify the setup
```sql
USE UniversityDB;
SHOW TABLES;
SELECT * FROM Students;
```

### 📌 Notes
- Run the script **top to bottom** the first time, because later queries depend on earlier tables and data.
- The script begins with `DROP DATABASE IF EXISTS UniversityDB;`, which deletes any existing database with that name, so every run starts fresh.
- The CRUD section inserts temporary test rows (such as `StudentID = 99`) and deletes them again, so the main data stays unchanged.
- In MySQL, a `--` comment must be followed by a space (`-- comment`).

---

## 📁 Project Structure

```
├── 📝 output.txt            # Query results from MySQL Workbench
├── 📘 README.md             # Project documentation
└── 📄 university_data.sql   # Tables, sample data and all 16 queries
```

### 🧩 Inside the SQL script

| Step | Section |
|---|---|
| 1 | Database and table creation (Departments, Students, Courses, Instructors, Enrollments) |
| 2 | Sample data insertion |
| 3 | CRUD operations (Create, Read, Update, Delete) |
| 4 | Filtering, joins and aggregate queries |
| 5 | Subqueries |
| 6 | Functions (string, date, window, `CASE`) |

---

## 📚 What I Learned

- ✅ Designing a relational database with proper keys and constraints
- ✅ Writing multi-table joins and choosing between `INNER JOIN` and `LEFT JOIN`
- ✅ Using `GROUP BY` and `HAVING` for summaries
- ✅ Writing subqueries and window functions
- ✅ Handling real-world scenarios with `CASE` and date functions

---

## 👩‍💻 Author

**Kajal Mahato**



