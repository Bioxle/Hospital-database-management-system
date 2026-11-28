# Hospital Database Management System

A group project built during our second year of Computer Engineering at the UM6P College of Computing for the Data Management course (Fall 2025). We designed a relational database for the Moroccan National Health Services (MNHS) case study and built a Python command-line interface to use it.

## What it does

- Models hospitals, departments, staff, patients, appointments, prescriptions, medication stock, and billing.
- Schedules an appointment by inserting its clinical activity and appointment records in a single MySQL transaction.
- Lists patients by last name, reports medication stock below reorder levels or with missing stock records, and shows each staff member's share of appointments at their hospital.
- Uses SQL views for reporting and triggers to enforce rules such as preventing double booking and invalid stock values.

## Entity–relationship diagram

![Entity–relationship diagram for the hospital database](ERDiagram.png)

## Repository contents

| Path | Contents |
| --- | --- |
| [ERDiagram.png](ERDiagram.png) | Entity–relationship diagram |
| [SQL Files/](SQL%20Files/) | Schema, sample data, example queries, views, and triggers |
| [App/](App/) | Python command-line interface and MySQL connection code |
| [Reports/](Reports/) | Lab reports covering database design, SQL, application development, indexing, partitioning, and concurrency control |
| [lab7_plot.ipynb](lab7_plot.ipynb) | Lab 7 plotting notebook |

## Run locally

1. In MySQL Workbench, run [Lab5-DBCreation.sql](SQL%20Files/Lab5-DBCreation.sql) to create the `lab3` schema, then run [SQLSample.sql](SQL%20Files/SQLSample.sql) to load sample data. With `lab3` selected, run [SQL Views.sql](SQL%20Files/SQL%20Views.sql) and [SQL Triggers.sql](SQL%20Files/SQL%20Triggers.sql) to explore the database-side features.
2. Set the following values in your local `App/config.env` using your MySQL credentials. Keep your local credentials out of commits.

   ```dotenv
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DB=lab3
   MYSQL_USER=your_mysql_user
   MYSQL_PASSWORD=your_mysql_password
   ```

3. From the repository root, use Python 3.12 or later to install the dependencies and run the CLI.

   ```bash
   python -m pip install mysql-connector-python python-dotenv
   cd App
   python main.py list_patients
   python main.py low_stock
   python main.py staff_share
   python main.py schedule_appt --help
   ```
