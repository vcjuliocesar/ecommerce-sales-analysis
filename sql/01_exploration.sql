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
SELECT 'category' AS table_name, COUNT(*) AS row_count FROM public.category

UNION ALL

SELECT 'customer', COUNT(*) FROM public.customer

UNION ALL

SELECT 'customercustomerdemographic', COUNT(*) FROM public.customercustomerdemographic

UNION ALL

SELECT 'customerdemographic', COUNT(*) FROM public.customerdemographic

UNION ALL

SELECT 'employee', COUNT(*) FROM public.employee

UNION ALL

SELECT 'employeeterritory', COUNT(*) FROM public.employeeterritory

UNION ALL

SELECT 'orderdetail', COUNT(*) FROM public.orderdetail

UNION ALL

SELECT 'product', COUNT(*) FROM public.product

UNION ALL

SELECT 'region', COUNT(*) FROM public.region

UNION ALL

SELECT 'salesorder', COUNT(*) FROM public.salesorder

UNION ALL

SELECT 'shipper', COUNT(*) FROM public.shipper

UNION ALL

SELECT 'supplier', COUNT(*) FROM public.supplier

UNION ALL

SELECT 'territory', COUNT(*) FROM public.territory

ORDER BY row_count DESC;


-- E04. Identify primary keys.

SELECT
  tc.table_schema,
  tc.table_name,
  tc.constraint_name,
  kc.column_name,
  kc.ordinal_position
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kc	
	ON kc.table_schema = tc.table_schema 
  AND kc.constraint_name = tc.constraint_name
  AND kc.table_name = tc.table_name
  AND kc.constraint_schema = tc.constraint_schema
WHERE tc.table_schema = 'public'
  AND tc.constraint_type = 'PRIMARY KEY'
ORDER BY tc.table_name, kc.ordinal_position;



-- E05. Identify foreign keys.

-- E05.2 Detect orphan records.

SELECT od.orderid,od.productid 
FROM orderdetail od
LEFT JOIN salesorder so
	ON od.orderid = so.orderid
WHERE so.orderid IS NULL AND od.orderid IS NOT NULL;

-- E05.3 — Reference integrity report

SELECT 
	'orderdetail → salesorder' AS relationship,
	COUNT(*) AS orphan_count
FROM orderdetail od
LEFT JOIN salesorder so
	ON od.orderid = so.orderid
WHERE so.orderid IS NULL 
	AND od.orderid IS NOT NULL

UNION ALL

SELECT 
	'orderdetail → product',
	COUNT(*)
FROM orderdetail od
LEFT JOIN product p
	ON od.productid = p.productid
WHERE p.productid IS NULL 
	AND od.productid IS NOT NULL

UNION ALL

SELECT 
	'salesorder → customer',
	COUNT(*)
FROM salesorder so
LEFT JOIN customer c
	ON so.custid = c.custid
WHERE c.custid IS NULL 
	AND so.custid IS NOT NULL

UNION ALL

SELECT 
	'product → category',
	COUNT(*)
FROM product p
LEFT JOIN category c
	ON p.categoryid = c.categoryid  
WHERE c.categoryid IS NULL 
	AND p.categoryid  IS NOT NULL

UNION ALL

SELECT 
	'product → supplier',
	COUNT(*)
FROM product p
LEFT JOIN supplier s
	ON p.supplierid = s.supplierid  
WHERE s.supplierid IS NULL 
	AND p.supplierid  IS NOT NULL
ORDER BY orphan_count DESC;



-- E06. Determine the sales date range.


-- E07. Identify missing values.


-- E08. Identify potential duplicate records.


-- E09. Determine table granularity.


-- E10. Identify data inconsistencies.