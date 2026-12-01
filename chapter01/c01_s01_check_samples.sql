-- ABCs of Data Engineering · Chapter 1 · Step 1c
-- c01_s01_check_samples.sql: check the sample data

-- Step 1c.3: catalogs, schemas and the wanderbricks tables
SHOW CATALOGS;
SHOW SCHEMAS IN samples;
SHOW TABLES IN samples.wanderbricks;

-- Step 1c.4: row counts of the main tables
SELECT 'page_views' AS table_name, COUNT(*) AS row_count FROM samples.wanderbricks.page_views
UNION ALL SELECT 'users',       COUNT(*) FROM samples.wanderbricks.users
UNION ALL SELECT 'clickstream', COUNT(*) FROM samples.wanderbricks.clickstream
UNION ALL SELECT 'reviews',     COUNT(*) FROM samples.wanderbricks.reviews
UNION ALL SELECT 'bookings',    COUNT(*) FROM samples.wanderbricks.bookings
UNION ALL SELECT 'payments',    COUNT(*) FROM samples.wanderbricks.payments
UNION ALL SELECT 'properties',  COUNT(*) FROM samples.wanderbricks.properties
ORDER BY row_count DESC;
