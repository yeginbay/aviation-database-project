# Aviation Database Project ✈️
**Assignment 1 — Advanced Databases (NoSQL)**  
Author: *Your Name*  
Date: *October 2025*

---

## 📘 Description
This project uses the **OpenFlights** open-source dataset to build a relational database about global airlines, airports, and routes.

**Tools used:**
- PostgreSQL
- Python (pandas, psycopg2)
- SQL for data analysis

---

## 🗂 Project structure
aviation-database-project/
│
├── data/ # raw CSV files (airports.dat, routes.dat, etc.)
├── db/
│ └── schema.sql # create tables
├── scripts/
│ └── import_data.sh # import all data
├── queries.sql # 10 analytical queries
├── main.py # Python code to run queries
└── README.md

---

## 🧩 How to run locally
```bash
# Clone the repo
git clone https://github.com/yourusername/aviation-database-project
cd aviation-database-project

# Create PostgreSQL database
createdb openflights_db

# Run schema and import data
psql -d openflights_db -f db/schema.sql
bash scripts/import_data.sh

# Run queries
psql -d openflights_db -f queries.sql

# Run Python analytics
python main.py
Dataset

Source: OpenFlights.org/data

Tables used:

airports

airlines

routes

planes

countries
Analysis Examples

Top 10 countries by number of airports

Most connected airports

Most active airlines

Code-share routes statistics

Average airport altitude by country
