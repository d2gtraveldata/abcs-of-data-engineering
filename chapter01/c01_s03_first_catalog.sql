-- ABCs of Data Engineering · Chapter 1 · Step 3
-- c01_s03_first_catalog.sql: your first schema and table
-- Needs the catalog d2gtravel_sandbox (Step 3a, created in Catalog Explorer).

-- Step 3b.3: the schema
CREATE SCHEMA IF NOT EXISTS d2gtravel_sandbox.getting_started
COMMENT 'Chapter 1: my first schema';

-- Step 3b.4: the table, copied from the samples with CTAS
CREATE OR REPLACE TABLE d2gtravel_sandbox.getting_started.bookings
COMMENT 'Copy of samples.wanderbricks.bookings'
AS SELECT * FROM samples.wanderbricks.bookings;

-- Step 3b.5: check the row count
SELECT COUNT(*) AS row_count
FROM d2gtravel_sandbox.getting_started.bookings;

-- Step 3c.3: look inside the table (run each line on its own with Run selected)
DESCRIBE DETAIL d2gtravel_sandbox.getting_started.bookings;

DESCRIBE HISTORY d2gtravel_sandbox.getting_started.bookings;
