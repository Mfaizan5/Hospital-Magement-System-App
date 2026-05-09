# Hospital Management System

This repository contains a full-stack Hospital Management System built with MySQL, Python (mysql-connector-python), and Streamlit.

## Prerequisites
- Python 3.10+
- MySQL 8+
- pip

## Installation
1. Create and activate a Python virtual environment:

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
```

2. Install dependencies:

```bash
pip install -r requirements.txt
```

## Database setup
1. Start your MySQL server and update credentials in `db_connection.py` (DB_CONFIG).
2. Run the schema and seed scripts from a MySQL client:

```sql
SOURCE schema.sql;
SOURCE seed_data.sql;
```

Or from command line:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < seed_data.sql
```

## Running the app

```bash
streamlit run app.py
```

Open the Streamlit UI and use the Pages sidebar to navigate between `1_Patients`, `2_Doctors`, `3_Appointments`, `4_Prescriptions`, and `5_BI_Dashboard`.

## Project structure

- `schema.sql` — Database DDL
- `seed_data.sql` — Sample data insertion
- `analytics_queries.sql` — Advanced SQL queries
- `indexes.sql` — Index definitions with justifications
- `views.sql` — SQL views
- `db_connection.py` — Centralized DB connector
- `app.py` — Streamlit main entry
- `pages/` — Streamlit pages for CRUD and BI

## Features
- Full CRUD for Patients and Doctors
- Appointment scheduling, update, deletion
- Prescription creation with medicine mapping
- BI dashboard with 6 visualizations (Plotly)
- Search and filters across pages
- Proper error handling and UX feedback

## Notes
- Update DB credentials in `db_connection.py` before running.
- The app uses raw SQL via `mysql-connector-python` (no ORM).
