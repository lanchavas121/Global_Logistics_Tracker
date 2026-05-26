# Global Supply Chain & Logistics Database Tracker

## 📌 Project Overview
This project models an enterprise-level relational database for a global logistics network. It manages warehouses across multiple continents, tracks live shipments, defines transit routes, and maintains a complete historical audit trail of package status updates.

## 🏗️ Data Architecture (ERD)
Here is the structural mapping of the database, generated using JetBrains DataGrip:
![Database Schema](./visuals/schema_diagram.png)

## 🚀 Key Database Features
* **Full Data Audit Trail:** Status changes are systematically logged chronologically via the `status_logs` system rather than destructively overwritten.
* **Referential Data Integrity:** Strict `FOREIGN KEY` constraints prevent orphan delivery legs or ghost warehouse routes.
* **Advanced Window Functions:** Leverages analytical Common Table Expressions (CTEs) to isolate the single latest location checkpoint for massive item streams simultaneously.

## 💻 How to Run This Project
1. Clone this repository.
2. Open **DataGrip** and create a new local **SQLite** connection.
3. Open a database console, run `database/schema.sql` to initialize the structure, then run `database/seed_data.sql` to populate the dataset.
4. Execute the optimization queries inside `database/analytics.sql` to view live reports.