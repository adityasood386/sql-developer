-- 1. Create the table using Oracle-native datatypes
CREATE TABLE sales_records (
    sale_id     NUMBER PRIMARY KEY,
    rep_name    VARCHAR2(50),
    department  VARCHAR2(50),
    region      VARCHAR2(50),
    units_sold  NUMBER,
    unit_price  NUMBER(10, 2),
    commission  NUMBER(10, 2),
    sale_date   DATE
);

-- 2. Insert sample records using ANSI DATE literals (YYYY-MM-DD)
INSERT ALL
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (101, 'Alice Smith',    'Hardware', 'North', 12, 150.00,  180.00, DATE '2024-01-15')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (102, 'Bob Jones',      'Software', 'West',   4, 500.00,  NULL,   DATE '2024-01-18')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (103, 'Charlie Brown',  'Hardware', 'North', 25,  45.00,   85.50, DATE '2024-01-20')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (104, 'Diana Prince',   'Services', 'East',  10, 120.00,  NULL,   DATE '2024-01-22')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (105, 'Evan Wright',    'Software', 'West',   8, 450.00,  250.00, DATE '2024-02-01')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (106, 'Fiona Gallagher','Hardware', 'South', 30,  40.00,  120.00, DATE '2024-02-05')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (107, 'George Clark',   'Services', 'North',  5, 200.00,   75.00, DATE '2024-02-10')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (108, 'Hannah Abbott',  'Software', 'East',  15, 300.00,  315.00, DATE '2024-02-14')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (109, 'Ian Malcolm',    'Hardware', 'West',   2, 1200.00, 150.00, DATE '2024-02-18')
    INTO sales_records (sale_id, rep_name, department, region, units_sold, unit_price, commission, sale_date)
        VALUES (110, 'Julia Roberts',  'Services', 'South', 18,  95.00,  NULL,   DATE '2024-02-25')
SELECT * FROM dual;

-- 3. Commit the transaction
COMMIT;

SELECT * FROM sales_records;
-- AGGREGATE FUNCTIONS

 --column wise
SELECT COUNT(*)                   AS total_rows, --returns num of rows
       COUNT(commission)          AS comm_count,
       SUM(units_sold)            AS total_units, --returns sum
       SUM(commission)            AS total_comm,
       ROUND(AVG(commission), 2)  AS avg_comm_ignoring_null, -- returns avg
       ROUND(AVG(NVL(commission, 0)), 2) AS avg_comm_nulls_as_0,
       MAX(unit_price)            AS max_price, --max
       MIN(unit_price)            AS min_price --min
FROM sales_records;


--row wise
SELECT sale_id, rep_name,
       units_sold * unit_price                      AS revenue,
       NVL(commission, 0)                           AS commission,
       units_sold * unit_price + NVL(commission, 0) AS revenue_plus_comm
FROM sales_records
ORDER BY sale_id;


--group wise
SELECT department,
       COUNT(*)                     AS sales,
       SUM(units_sold)              AS units,
       SUM(units_sold * unit_price) AS revenue,
       SUM(commission)              AS total_comm
FROM sales_records
GROUP BY department
ORDER BY revenue DESC;


--rows total and grand total
SELECT NVL(department, 'GRAND TOTAL') AS department,
       SUM(units_sold)                AS units,
       SUM(units_sold * unit_price)   AS revenue
FROM sales_records
GROUP BY ROLLUP(department);

--each row besides its column(analytic function)
SELECT sale_id, rep_name, department,
       units_sold * unit_price                               AS revenue,
       SUM(units_sold * unit_price) OVER (PARTITION BY department) AS dept_revenue,
       ROUND(100 * units_sold * unit_price
             / SUM(units_sold * unit_price) OVER (), 2)      AS pct_of_total
FROM sales_records;

--having example
SELECT region, SUM(units_sold * unit_price) AS revenue
FROM sales_records
GROUP BY region
HAVING SUM(units_sold * unit_price) > 5000;

-- LIKE function %is wildcard it is case sensitive
SELECT rep_name from sales_records 
WHERE rep_name LIKE 'A%';

SELECT rep_name from sales_records 
WHERE rep_name LIKE '%a%';

SELECT rep_name from sales_records 
WHERE rep_name LIKE 'C%n';

--IN is used to specify multiple values in WHERE
SELECT * FROM sales_records
WHERE sale_id IN (108,109,110);

--BETWEEN
SELECT * FROM sales_records
WHERE sale_id BETWEEN 101 AND 105;


SELECT * FROM sales_records
WHERE sale_id NOT BETWEEN 101 AND 105;


--GROUP BY
SELECT department,region,COUNT(rep_name) FROM sales_records
GROUP BY department,region;

--ROLL UP
SELECT 
    region, 
    department, 
    SUM(units_sold) AS total_units
FROM sales_records
GROUP BY  ROLLUP(region,department)
ORDER BY region , department ;

--cube
SELECT 
    region, 
    department, 
    SUM(units_sold) AS total_units
FROM sales_records
GROUP BY CUBE(region, department)
ORDER BY region NULLS LAST, department NULLS LAST;


--grouping sets

SELECT 
    region, 
    department, 
    SUM(units_sold) AS total_units
FROM sales_records
GROUP BY GROUPING SETS (
    (region, department), -- Detailed combination
    (department),         -- Department-level total only (skips region-only total)
    ()                    -- Grand total
);