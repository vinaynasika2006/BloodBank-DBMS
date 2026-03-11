# Blood Bank Management System (DBMS Project)

## Project Overview
This project implements a Blood Bank Management System using Oracle SQL.
It manages blood donors, hospitals, donations, and blood inventory.

## Features
- Donor Management
- Hospital Blood Requests
- Blood Inventory Tracking
- Automatic Stock Updates using Triggers
- Request Validation using Stored Procedures

## Database Tables
- Donor
- Hospital
- Blood_Inventory
- Donation
- Blood_Request

## Technologies Used
- SQL
- Oracle SQL*Plus
- DBMS Concepts

## How to Run

1. Run `blood_bank_schema.sql`
2. Run `insert_data.sql`
3. Run `triggers.sql`
4. Run `procedure.sql`

## Example Procedure Call

```sql
EXEC request_blood(5001,101,'O+',2);