-- Northwind SQL exploration
-- PostgreSQL
-- These are reusable analysis queries written for the standard Northwind
-- schema. They are starter examples, not claimed course submission results.
-- Run each query in pgAdmin after connecting to the Northwind database.

-- 1. Inspect the customer list by country.
SELECT
    country,
    COUNT(*) AS customer_count
FROM customers
GROUP BY country
ORDER BY customer_count DESC, country;

-- 2. Summarize order volume by customer.
SELECT
    c.customerid,
    c.companyname,
    COUNT(o.orderid) AS order_count
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customerid = o.customerid
GROUP BY
    c.customerid,
    c.companyname
ORDER BY order_count DESC, c.companyname;

-- 3. Identify best-selling products by quantity ordered.
SELECT
    p.productid,
    p.productname,
    SUM(od.quantity) AS units_ordered
FROM products AS p
JOIN order_details AS od
    ON p.productid = od.productid
GROUP BY
    p.productid,
    p.productname
ORDER BY units_ordered DESC, p.productname
LIMIT 10;

-- 4. Calculate order value before freight, using quantity, unit price,
-- and discount from order_details.
SELECT
    o.orderid,
    o.orderdate,
    c.companyname,
    SUM(od.unitprice * od.quantity * (1 - od.discount)) AS order_subtotal
FROM orders AS o
JOIN customers AS c
    ON o.customerid = c.customerid
JOIN order_details AS od
    ON o.orderid = od.orderid
GROUP BY
    o.orderid,
    o.orderdate,
    c.companyname
ORDER BY order_subtotal DESC;

-- 5. Compare product counts and average unit price by category.
SELECT
    cat.categoryname,
    COUNT(p.productid) AS product_count,
    ROUND(AVG(p.unitprice)::numeric, 2) AS average_unit_price
FROM categories AS cat
LEFT JOIN products AS p
    ON cat.categoryid = p.categoryid
GROUP BY cat.categoryid, cat.categoryname
ORDER BY product_count DESC, cat.categoryname;

-- 6. Review orders by employee.
SELECT
    e.employeeid,
    e.firstname,
    e.lastname,
    COUNT(o.orderid) AS orders_handled
FROM employees AS e
LEFT JOIN orders AS o
    ON e.employeeid = o.employeeid
GROUP BY
    e.employeeid,
    e.firstname,
    e.lastname
ORDER BY orders_handled DESC, e.lastname, e.firstname;
