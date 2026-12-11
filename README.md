# Dry Port Booking & Logistics Management System

An Inland Container Depot (Dry Port) database built in **MySQL 8** for the *Introduction to Databases* course (S P Jain, Data Science Program).

**Author:** Kartik Surana

## What it does
Manages container bookings at a dry port: customers, containers, yards, services, equipment, employees, bookings and payments.

## Database design
- 11 tables in 3rd Normal Form (master, transaction and audit tables)
- Two many-to-many relationships resolved by junction tables: `Booking_Service` and `Booking_Equipment`
- Primary keys, foreign keys, UNIQUE, NOT NULL and CHECK constraints
- A view (`v_booking_bill`) and a trigger (`trg_booking_insert`) that writes an audit log
- A transaction demo showing ACID (COMMIT, ROLLBACK, row locking)

ER diagram: `ER_Diagram.png`

## Files
| File | Purpose |
|---|---|
| `dryport_db_backup.sql` | Full backup (structure + data + view + trigger). Restore it to get the whole database |
| `03_queries.sql` | The 16 queries (filter, aggregate, GROUP BY/HAVING, INNER JOIN, LEFT JOIN, subqueries, view, trigger) |
| `ER_Diagram.png` | Entity-relationship diagram |
| `Project_Report.docx` | Full project report with screenshots |

## How to run
1. Open MySQL Workbench and connect to your local server.
2. Run `dryport_db_backup.sql` (File → Open SQL Script, then execute). It creates `dryport_db` with all tables and data.
3. Run `03_queries.sql` to see the query outputs.

## Database administration
- **Backup and restore:** exported with MySQL Workbench Data Export (uses `mysqldump`), deleted the audit table rows, restored from the backup file and verified the row count.
- **User privileges:** created a read-only user with `CREATE USER` and `GRANT SELECT`; verified that SELECT works and DELETE is denied (error 1142).
