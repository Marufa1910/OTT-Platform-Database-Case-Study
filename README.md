# 📂 OTT Platform Database Case Study (T-SQL)

[](https://www.microsoft.com/en-us/sql-server)
[](https://learn.microsoft.com/en-us/sql/t-sql/)
[](https://opensource.org/licenses/MIT)

## 📌 Project Overview

A comprehensive, production-ready relational database system engineered for an **OTT (Over-the-Top) Streaming Service**. This project covers the full database lifecycle—from **3rd Normal Form (3NF)** architectural design to advanced business logic automation and security protocols.

Built with a focus on **Data Integrity**, **Scalability**, and **Analytical Insights**, this system manages users, content libraries, subscription lifecycles, and financial transactions.

-----

## 📊 Database Design (ERD)
![OTT Platform ER Diagram](./OTTPlatformDB_Diagram.png)

-----

## 🚀 Key Technical Features

### 🏗️ Database Architecture (DDL)

  * **3NF Normalization:** Optimized schema across 10+ tables to eliminate data redundancy.
  * **Storage Management:** Custom configuration for **Data (.mdf)** and **Log (.ldf)** files, including specific `FILEGROWTH` and `MAXSIZE` parameters.
  * **Performance:** Strategic use of **Non-Clustered Indexing** for faster content retrieval.

### ⚙️ Programmable Logic

  * **Advanced Triggers:** `INSTEAD OF` triggers for defensive programming (preventing bulk data loss) and `AFTER` triggers for auditing.
  * **Stored Procedures:** Unified CRUD operations using `OUTPUT` parameters and `RETURN` values for seamless application integration.
  * **Custom Functions:** Implementation of both **Scalar** and **Multi-statement Table-valued Functions** for dynamic revenue summaries.

### 📊 Analytics & Reporting

  * **Complex Queries:** Heavy use of **CTEs**, **Window Functions** (`RANK`, `DENSE_RANK`, `NTILE`), and **Sub-queries**.
  * **Data Transformation:** String manipulation (`SUBSTRING`, `REPLACE`) and Date logic (`DATEDIFF`, `DATEADD`) for business intelligence.

### 🔐 Security & Administration

  * **RBAC (Role-Based Access Control):** Managed security via Logins, Users, and granular permissions (`GRANT`/`REVOKE`).
  * **Transactional Integrity:** Secured data operations using `BEGIN TRANSACTION` with `TRY...CATCH` blocks to ensure **ACID** compliance.

-----

## 🛠️ Installation & Setup

To deploy this database on your local environment, follow these steps:

### 1\. Prerequisites

  * **Microsoft SQL Server** (2016 or later recommended).
  * **SQL Server Management Studio (SSMS)** or Azure Data Studio.

### 2\. Configuration (Mandatory Step)

Before running the script, locate the `CREATE DATABASE` section at the top. You **must** update the `FILENAME` paths to match your local system directory:

```sql
-- Locate and modify these paths:
FILENAME = 'C:\Your\Local\Path\OTTPlatformDB.mdf'
FILENAME = 'C:\Your\Local\Path\OTTPlatformDB.ldf'
```

*Alternatively, you can remove the `FILENAME` lines entirely to let SQL Server use your default data directory.*

### 3\. Execution

1.  Open the `.sql` script in SSMS.
2.  Press `F5` or click **Execute**.
3.  The script will automatically create the database, tables, relationships, and seed the initial data.

-----

## 📖 Case Study Highlights: The "OTT" Logic

| Feature | Implementation |
| :--- | :--- |
| **User History** | Tracks recent watches, episodes, and series progress. |
| **Subscription Engine** | Automatically calculates `EndDate` based on `PlanValidity`. |
| **Revenue Tracking** | A dedicated **View** providing real-time financial summaries. |
| **Bulk Protection** | A Trigger that blocks accidental multi-row deletions on critical tables. |

-----

## 👨‍💻 Developed By

**Marufa Monjuri** 

------------

