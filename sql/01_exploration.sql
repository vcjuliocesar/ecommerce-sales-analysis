/*
 * Project: ecommerce-sales-analysis
 * File: 01_exploration.sql
 * Database: Northwind
 * Engine: PostgreSQL
 * Purpose: Explore database structure and data quality.
 */

-- E01. List available tables

SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
    AND table_type = 'BASE TABLE'
ORDER BY table_name;


-- E02. Inspect columns and data types.

SELECT
  c.table_name,
  c.column_name,
  c.ordinal_position
  c.data_type,
  c.is_nullable,
  c.column_default
FROM information_schema.columns c
JOIN information_schema.tables t
  ON t.table_schema = c.table_schema
 AND t.table_name = c.table_name
WHERE c.table_schema = 'public'
  AND t.table_type = 'BASE TABLE'
ORDER BY c.table_name, c.ordinal_position;

-- E03. Count records by table.


-- E04. Identify primary keys.


-- E05. Identify foreign keys.


-- E06. Determine the sales date range.


-- E07. Identify missing values.


-- E08. Identify potential duplicate records.


-- E09. Determine table granularity.


-- E10. Identify data inconsistencies.