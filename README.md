# Delivery-Manager

## Project Overview

Delivery Manager is a relational database project developed as part of my Back-End training at YouCode Safi. It helps a delivery company store, organize and analyze deliveries and the couriers responsible for them.

## Objectives

- Design a reliable relational database using MySQL.
- Manage couriers and deliveries using CRUD operations.
- Search, filter and sort delivery records.
- Calculate delivery statistics using SQL aggregate functions.
- Maintain data integrity through keys, relationships and constraints.

## Technologies

- MySQL 8.4
- SQL
- Docker
- Visual Studio Code
- dbdiagram.io (ERD)

## Database Design

Database name: `delivery_service`

The database contains two tables:

| Table | Description |
| --- | --- |
| `couriers` | Stores courier names, phone numbers, vehicle types and descriptions. |
| `deliveries` | Stores order references, descriptions, amounts, statuses, dates and assigned couriers. |

The relationship is **One-to-Many (1:N)**: a courier can have zero or many deliveries, and every delivery must belong to exactly one courier. The foreign key `deliveries.courier_id` references `couriers.id`.

### Entity Relationship Diagram (ERD)

![Delivery Manager ERD](./ERD.png)

## Project Structure

```text
Delivery-Manager/
├── database.sql
├── seed.sql
├── queries.sql
├── ERD.png
└── README.md
```

- `database.sql`: creates the database, tables and constraints.
- `seed.sql`: inserts six couriers and 35 sample deliveries.
- `queries.sql`: demonstrates updates, deletion, filtering, statistics and joins.
- `ERD.png`: illustrates the database structure.

## Installation and Usage

### Requirements

- A running MySQL 8.4 server (local installation or Docker).
- A MySQL client and an account with permission to create databases and tables.

### Run the SQL Scripts

If using a local MySQL client, open a terminal in the project directory:

```bash
mysql -u root -p < database.sql
mysql -u root -p < seed.sql
mysql -u root -p < queries.sql
```

If using the existing Docker container named `mysql-delivery`, start it if necessary and copy the scripts:

```bash
docker start mysql-delivery
docker cp database.sql mysql-delivery:/tmp/database.sql
docker cp seed.sql mysql-delivery:/tmp/seed.sql
docker cp queries.sql mysql-delivery:/tmp/queries.sql
docker exec -it mysql-delivery mysql -u root -p
```

Then, inside the MySQL client, run:

```sql
SOURCE /tmp/database.sql;
SOURCE /tmp/seed.sql;
SOURCE /tmp/queries.sql;
```

**Important:** Run these scripts in the listed order on a fresh database. They are not intended to be rerun on an existing populated database. The query script modifies and deletes sample records.

## Main Features

- Create, read, update and delete records.
- Filter deliveries by status, amount, date, courier and description.
- Sort deliveries and retrieve the highest-value or latest registered orders.
- Calculate totals, counts, averages, minimum and maximum amounts.
- Calculate monthly delivery statistics.
- Join courier and delivery records and group results by courier.

## Expected Results

After running the three scripts once on a fresh database:

| Metric | Expected result |
| --- | ---: |
| Couriers | 6 |
| Deliveries | 34 |
| Delivered | 27 |
| Pending | 7 |
| Total order amount | 64,610.00 DH |
| Average order amount | 1,900.29 DH |

The seed script creates 35 deliveries; the query script demonstrates deleting one record and leaves 34.

## Data Integrity and Security

The schema uses primary keys, foreign keys, auto-incremented identifiers, NOT NULL, UNIQUE, ENUM, DEFAULT and CHECK constraints. UPDATE and DELETE operations use WHERE conditions to target specific records.

Passwords must remain outside the project repository. If the database is later connected to a web application, use parameterized queries to prevent SQL injection and a database user with limited privileges.

## Author

**Amine El Khadraouy**  
YouCode Safi — A1, 2026/2027
