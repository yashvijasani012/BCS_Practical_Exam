-- ============================================================
-- SalesBottleneck.sql
-- Exam: Unlocking Revenue - Identifying Bottlenecks in Regional Sales Pipeline
-- Part 1 - SQL Analysis (MySQL)
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Database + table + load CSV
-- ------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS sales_bottleneck;
USE sales_bottleneck;

DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    OrderID      VARCHAR(15) PRIMARY KEY,
    OrderDate    DATE,
    CustomerID   VARCHAR(10),
    Region       VARCHAR(10),
    ProductName  VARCHAR(50),
    Category     VARCHAR(30),
    Quantity     INT,
    UnitPrice    DECIMAL(10,2),
    TotalAmount  DECIMAL(12,2),
    OrderStatus  VARCHAR(15),
    SalesAgent   VARCHAR(50)
);

-- Change the file path to where your CSV is saved.
-- (CSV date format is dd-mm-yyyy, so it is converted with STR_TO_DATE)
LOAD DATA LOCAL INFILE 'C:/path/to/RegionalSales2025.csv'
INTO TABLE sales
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(OrderID, @d, CustomerID, Region, ProductName, Category,
 Quantity, UnitPrice, TotalAmount, OrderStatus, SalesAgent)
SET OrderDate = STR_TO_DATE(@d, '%d-%m-%Y');

-- Quick check (should be 500)
SELECT COUNT(*) AS total_rows FROM sales;


-- ------------------------------------------------------------
-- Q1. Monthly trend of sales across regions (Completed sales)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS q1_monthly_sales_trend;
CREATE TABLE q1_monthly_sales_trend AS
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS sales_month,
       Region,
       COUNT(*)                        AS completed_orders,
       ROUND(SUM(TotalAmount), 2)      AS total_sales
FROM sales
WHERE OrderStatus = 'Completed'
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m'), Region
ORDER BY sales_month, Region;

SELECT * FROM q1_monthly_sales_trend;


-- ------------------------------------------------------------
-- Q2. Percentage of Cancelled and Returned orders per region
-- ------------------------------------------------------------
DROP TABLE IF EXISTS q2_cancel_return_pct;
CREATE TABLE q2_cancel_return_pct AS
SELECT Region,
       COUNT(*)                                                         AS total_orders,
       SUM(OrderStatus = 'Cancelled')                                   AS cancelled_orders,
       SUM(OrderStatus = 'Returned')                                    AS returned_orders,
       ROUND(100 * SUM(OrderStatus = 'Cancelled') / COUNT(*), 2)        AS cancelled_pct,
       ROUND(100 * SUM(OrderStatus = 'Returned')  / COUNT(*), 2)        AS returned_pct
FROM sales
GROUP BY Region
ORDER BY cancelled_pct DESC;

SELECT * FROM q2_cancel_return_pct;


-- ------------------------------------------------------------
-- Q3. Top 3 regions and top 3 products with most revenue loss
--     (revenue loss = Cancelled + Returned amount)
-- ------------------------------------------------------------
-- 3a. Top 3 regions
DROP TABLE IF EXISTS q3a_top3_loss_regions;
CREATE TABLE q3a_top3_loss_regions AS
SELECT Region,
       ROUND(SUM(TotalAmount), 2) AS revenue_loss
FROM sales
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY Region
ORDER BY revenue_loss DESC
LIMIT 3;

SELECT * FROM q3a_top3_loss_regions;

-- 3b. Top 3 products
DROP TABLE IF EXISTS q3b_top3_loss_products;
CREATE TABLE q3b_top3_loss_products AS
SELECT ProductName,
       ROUND(SUM(TotalAmount), 2) AS revenue_loss
FROM sales
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY ProductName
ORDER BY revenue_loss DESC
LIMIT 3;

SELECT * FROM q3b_top3_loss_products;


-- ------------------------------------------------------------
-- Q4. Average order value by product category (Completed orders)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS q4_avg_order_value;
CREATE TABLE q4_avg_order_value AS
SELECT Category,
       COUNT(*)                   AS completed_orders,
       ROUND(AVG(TotalAmount), 2) AS avg_order_value
FROM sales
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY avg_order_value DESC;

SELECT * FROM q4_avg_order_value;


-- ------------------------------------------------------------
-- Q5. Top 5 performing sales agents (by completed revenue)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS q5_top5_agents;
CREATE TABLE q5_top5_agents AS
SELECT SalesAgent,
       Region,
       COUNT(*)                   AS completed_orders,
       ROUND(SUM(TotalAmount), 2) AS completed_revenue
FROM sales
WHERE OrderStatus = 'Completed'
GROUP BY SalesAgent, Region
ORDER BY completed_revenue DESC
LIMIT 5;

SELECT * FROM q5_top5_agents;


-- ------------------------------------------------------------
-- Q6. Category-wise total sales and contribution to grand total
--     (Completed sales)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS q6_category_contribution;
CREATE TABLE q6_category_contribution AS
SELECT Category,
       ROUND(SUM(TotalAmount), 2) AS total_sales,
       ROUND(100 * SUM(TotalAmount) /
             (SELECT SUM(TotalAmount) FROM sales WHERE OrderStatus = 'Completed'), 2)
                                  AS contribution_pct
FROM sales
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY total_sales DESC;

SELECT * FROM q6_category_contribution;


-- ------------------------------------------------------------
-- Q7. Customers with highest frequency of returns (>= 3 times)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS q7_frequent_returners;
CREATE TABLE q7_frequent_returners AS
SELECT CustomerID,
       COUNT(*)                   AS return_count,
       ROUND(SUM(TotalAmount), 2) AS returned_amount
FROM sales
WHERE OrderStatus = 'Returned'
GROUP BY CustomerID
HAVING COUNT(*) >= 3
ORDER BY return_count DESC, returned_amount DESC;

SELECT * FROM q7_frequent_returners;
