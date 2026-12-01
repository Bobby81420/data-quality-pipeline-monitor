
# Data Quality & Pipeline Reliability Monitor

## Project Overview
This project uses SQL to identify data quality issues in order records and classify records as VALID or NEEDS_REVIEW.

## Objectives
- Detect duplicate order IDs.
- Identify missing customer names.
- Find negative order amounts.
- Detect invalid order statuses.
- Generate data quality reports.
- Calculate valid record counts and percentages.

## Technologies Used
- MySQL
- SQL
- Common Table Expressions (CTEs)
- Window Functions
- CASE Expressions
- SQL Views and Aggregate Functions

## Project Files
- `01_create_tables.sql` — Creates the database and tables.
- `02_data_cleaning.sql` — Validates and classifies order records.
- `03_quality_reports.sql` — Generates issue reports and a quality dashboard.

## Data Quality Rules
A record is marked NEEDS_REVIEW if:
- Its order ID is duplicated.
- Its customer name is missing.
- Its order amount is negative.
- Its order status is not Delivered, Pending, or Cancelled.

Otherwise, it is marked VALID.

## Current Sample Results
- Total records: 7
- Valid records: 3
- Records needing review: 4
- Valid percentage: 42.86%


## How to Run

Execute the SQL files in this order:

1. `01_create_tables.sql` — Create the database and tables.
2. `04_sample_data.sql` — Insert the sample order records.
3. `02_data_cleaning.sql` — Validate and classify the records.
4. `03_quality_reports.sql` — Generate issue reports and the dashboard.

## Expected Sample Results

- Total records: 7
- Valid records: 3
- Records needing review: 4
- Valid percentage: 42.86%

Note: Run the sample data script only once on a fresh database setup. Running it repeatedly can insert duplicate sample rows.
