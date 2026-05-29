# 🌐 Global Logistics & Supply Chain Tracker

A relational database project built with **SQLite** and **Python** designed to simulate, track, and analyze international freight shipments across global warehouse hubs. This system tracks real-time package milestones, monitors transit modes (Air, Land, Sea), and computes critical supply chain performance metrics using advanced SQL queries.

---

## 🛠️ Tech Stack & Tools
* **Database Engine:** SQLite3
* **Data Engineering/Seeding:** Python 3 (Utilizing `Faker` for realistic dataset generation)
* **Database IDE:** JetBrains DataGrip
* **Version Control:** Git & GitHub

---

## 📊 Database Architecture (Schema)

The database consists of 4 main relational tables optimized with foreign key constraints:

1.  **`warehouses`**: Stores international hub details including capacity limitations.
2.  **`shipments`**: Holds central cargo records and customer tracking tokens.
3.  **`transit_legs`**: Establishes origin-to-destination routes and transport types.
4.  **`status_logs`**: Tracks real-time package milestones (In Transit, Delayed, Delivered) with time-series updates.

---

## 🚀 Getting Started

### 1. Initialize the Schema
Open your database management tool (e.g., DataGrip), connect to `logistics.db`, and execute the structural script to build the tables:
```sql
-- Run contents of schema.sql to initialize the database structures
