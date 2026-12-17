CREATE DATABASE IF NOT EXISTS regional_sales_db;
-- Query OK, 1 row affected (0.021 sec)
USE regional_sales_db;
-- Database changed

CREATE TABLE IF NOT EXISTS RegionalSales (
    OrderID VARCHAR(20) PRIMARY KEY,
    Date DATE,
    CustomerID VARCHAR(20),
    Region VARCHAR(20),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10, 2),
    TotalAmount DECIMAL(12, 2),
    OrderStatus VARCHAR(20),
    SalesAgent VARCHAR(50)
);
-- Query OK, 1 rows affected (0.040 sec)

SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS SaleMonth,
    Region,
    SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END) AS CompletedSales,
    SUM(TotalAmount) AS GrossSales,
    COUNT(OrderID) AS TotalOrders
FROM RegionalSales
GROUP BY SaleMonth, Region
ORDER BY SaleMonth, Region;
+-----------+--------+----------------+------------+-------------+
| SaleMonth | Region | CompletedSales | GrossSales | TotalOrders |
+-----------+--------+----------------+------------+-------------+
| 2025-01   | East   |       23865.00 |   31880.00 |         118 |
| 2025-01   | North  |       21700.00 |   25620.00 |         114 |
| 2025-01   | South  |       20270.00 |   29970.00 |          97 |
| 2025-01   | West   |       21290.00 |   26625.00 |         112 |
| 2025-02   | East   |       17775.00 |   25510.00 |          98 |
| 2025-02   | North  |       19325.00 |   24820.00 |          91 |
| 2025-02   | South  |       15515.00 |   24105.00 |          89 |
| 2025-02   | West   |       24185.00 |   29085.00 |         108 |
| 2025-03   | East   |       26970.00 |   34350.00 |         132 |
| 2025-03   | North  |       23315.00 |   30170.00 |         107 |
| 2025-03   | South  |       15690.00 |   24185.00 |          87 |
| 2025-03   | West   |       25585.00 |   31015.00 |         116 |
| 2025-04   | East   |       20145.00 |   25335.00 |         101 |
| 2025-04   | North  |       21105.00 |   28215.00 |         113 |
| 2025-04   | South  |       16230.00 |   23980.00 |          95 |
| 2025-04   | West   |       23915.00 |   27250.00 |         118 |
| 2025-05   | East   |       20420.00 |   26320.00 |         109 |
| 2025-05   | North  |       18595.00 |   22385.00 |          98 |
| 2025-05   | South  |       14115.00 |   26695.00 |          96 |
| 2025-05   | West   |       21555.00 |   28475.00 |         123 |
| 2025-06   | East   |       21895.00 |   25735.00 |         104 |
| 2025-06   | North  |       20815.00 |   26825.00 |         105 |
| 2025-06   | South  |       10030.00 |   18825.00 |          75 |
| 2025-06   | West   |       20880.00 |   25370.00 |         109 |
| 2025-07   | East   |       25375.00 |   37085.00 |         133 |
| 2025-07   | North  |       20710.00 |   22490.00 |         104 |
| 2025-07   | South  |       12080.00 |   21890.00 |          86 |
| 2025-07   | West   |       17325.00 |   21120.00 |          95 |
| 2025-08   | East   |       25480.00 |   29500.00 |         111 |
| 2025-08   | North  |       24955.00 |   28880.00 |         110 |
| 2025-08   | South  |       12745.00 |   19795.00 |          71 |
| 2025-08   | West   |       25080.00 |   31735.00 |         117 |
| 2025-09   | East   |       22785.00 |   26875.00 |         100 |
| 2025-09   | North  |       19065.00 |   24760.00 |          96 |
| 2025-09   | South  |       16680.00 |   23870.00 |          94 |
| 2025-09   | West   |       19730.00 |   24565.00 |         103 |
| 2025-10   | East   |       26800.00 |   31015.00 |         127 |
| 2025-10   | North  |       19460.00 |   27620.00 |         106 |
| 2025-10   | South  |       14090.00 |   21600.00 |          83 |
| 2025-10   | West   |       22605.00 |   28070.00 |         104 |
| 2025-11   | East   |       25780.00 |   31595.00 |         123 |
| 2025-11   | North  |       19790.00 |   23845.00 |         102 |
| 2025-11   | South  |       11985.00 |   19895.00 |          82 |
| 2025-11   | West   |       23275.00 |   27890.00 |         106 |
| 2025-12   | East   |       20735.00 |   28275.00 |         102 |
| 2025-12   | North  |       22545.00 |   29945.00 |         117 |
| 2025-12   | South  |       14235.00 |   20730.00 |          90 |
| 2025-12   | West   |       20280.00 |   27845.00 |         123 |
+-----------+--------+----------------+------------+-------------+
-- 48 rows in set (0.066 sec)

SELECT 
    Region,
    COUNT(OrderID) AS TotalOrders,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,
    SUM(CASE WHEN OrderStatus = 'Returned' THEN 1 ELSE 0 END) AS ReturnedOrders,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(OrderID), 2) AS CancelledPct,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Returned' THEN 1 ELSE 0 END) / COUNT(OrderID), 2) AS ReturnedPct
FROM RegionalSales
GROUP BY Region
ORDER BY (CancelledPct + ReturnedPct) DESC;
+--------+-------------+-----------------+----------------+--------------+-------------+
| Region | TotalOrders | CancelledOrders | ReturnedOrders | CancelledPct | ReturnedPct |
+--------+-------------+-----------------+----------------+--------------+-------------+
| South  |        1045 |             219 |            179 |        20.96 |       17.13 |
| North  |        1263 |             124 |            117 |         9.82 |        9.26 |
| East   |        1358 |             149 |            104 |        10.97 |        7.66 |
| West   |        1334 |             139 |            106 |        10.42 |        7.95 |
+--------+-------------+-----------------+----------------+--------------+-------------+
-- 4 rows in set (0.062 sec)

SELECT 
    Region,
    ProductName,
    SUM(TotalAmount) AS LostRevenue,
    COUNT(OrderID) AS AffectedOrders
FROM RegionalSales
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY Region, ProductName
ORDER BY LostRevenue DESC
LIMIT 3;
+--------+-------------+-------------+----------------+
| Region | ProductName | LostRevenue | AffectedOrders |
+--------+-------------+-------------+----------------+
| East   | Smart Watch |    24300.00 |             51 |
| North  | Smart Watch |    19500.00 |             45 |
| South  | Air Fryer   |    16640.00 |             41 |
+--------+-------------+-------------+----------------+
-- 3 rows in set (0.027 sec)

SELECT 
    Category,
    COUNT(OrderID) AS CompletedOrders,
    ROUND(AVG(TotalAmount), 2) AS AvgOrderValue
FROM RegionalSales
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY AvgOrderValue DESC;
+----------------+-----------------+---------------+
| Category       | CompletedOrders | AvgOrderValue |
+----------------+-----------------+---------------+
| Electronics    |             921 |        286.42 |
| Home & Kitchen |            1030 |        275.92 |
| Sports         |             951 |        226.73 |
| Clothing       |             961 |        213.50 |
+----------------+-----------------+---------------+
-- 4 rows in set (0.036 sec)

SELECT 
    SalesAgent,
    Region,
    COUNT(OrderID) AS CompletedOrders,
    SUM(TotalAmount) AS TotalCompletedRevenue
FROM RegionalSales
WHERE OrderStatus = 'Completed'
GROUP BY SalesAgent, Region
ORDER BY TotalCompletedRevenue DESC
LIMIT 5;
+--------------+--------+-----------------+-----------------------+
| SalesAgent   | Region | CompletedOrders | TotalCompletedRevenue |
+--------------+--------+-----------------+-----------------------+
| Aarav Patel  | East   |             400 |              99750.00 |
| Vikram Desai | West   |             367 |              96505.00 |
| Neha Sharma  | East   |             368 |              96015.00 |
| Ananya Iyer  | North  |             350 |              86815.00 |
| Karan Joshi  | West   |             356 |              84610.00 |
+--------------+--------+-----------------+-----------------------+
-- 5 rows in set (0.048 sec)

SELECT 
    Category,
    SUM(TotalAmount) AS CategorySales,
    ROUND(100.0 * SUM(TotalAmount) / (SELECT SUM(TotalAmount) FROM RegionalSales WHERE OrderStatus = 'Completed'), 2) AS ContributionPct
FROM RegionalSales
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY CategorySales DESC;
+----------------+---------------+-----------------+
| Category       | CategorySales | ContributionPct |
+----------------+---------------+-----------------+
| Home & Kitchen |     284195.00 |           29.34 |
| Electronics    |     263790.00 |           27.23 |
| Sports         |     215620.00 |           22.26 |
| Clothing       |     205170.00 |           21.18 |
+----------------+---------------+-----------------+
-- 4 rows in set (0.043 sec)

SELECT 
    CustomerID,
    COUNT(OrderID) AS ReturnCount,
    SUM(TotalAmount) AS TotalReturnedValue
FROM RegionalSales
WHERE OrderStatus = 'Returned'
GROUP BY CustomerID
HAVING COUNT(OrderID) >= 3
ORDER BY ReturnCount DESC, TotalReturnedValue DESC;
+------------+-------------+--------------------+
| CustomerID | ReturnCount | TotalReturnedValue |
+------------+-------------+--------------------+
| CUST-452   |           5 |            1485.00 |
| CUST-482   |           5 |            1360.00 |
| CUST-225   |           5 |            1045.00 |
| CUST-111   |           4 |            1470.00 |
| CUST-456   |           4 |            1320.00 |
| CUST-515   |           4 |            1265.00 |
| CUST-205   |           4 |            1245.00 |
| CUST-276   |           4 |            1120.00 |
| CUST-473   |           4 |            1110.00 |
| CUST-468   |           4 |             965.00 |
| CUST-274   |           4 |             945.00 |
| CUST-421   |           4 |             880.00 |
| CUST-432   |           4 |             820.00 |
| CUST-569   |           4 |             770.00 |
| CUST-587   |           4 |             560.00 |
| CUST-481   |           3 |            1650.00 |
| CUST-551   |           3 |            1640.00 |
| CUST-526   |           3 |            1320.00 |
| CUST-397   |           3 |            1250.00 |
| CUST-386   |           3 |            1225.00 |
| CUST-337   |           3 |            1195.00 |
| CUST-269   |           3 |            1130.00 |
| CUST-490   |           3 |            1100.00 |
| CUST-339   |           3 |            1035.00 |
| CUST-562   |           3 |            1020.00 |
| CUST-480   |           3 |            1010.00 |
| CUST-233   |           3 |            1005.00 |
| CUST-334   |           3 |             885.00 |
| CUST-327   |           3 |             865.00 |
| CUST-449   |           3 |             805.00 |
| CUST-181   |           3 |             800.00 |
| CUST-326   |           3 |             785.00 |
| CUST-355   |           3 |             755.00 |
| CUST-391   |           3 |             730.00 |
| CUST-373   |           3 |             715.00 |
| CUST-316   |           3 |             700.00 |
| CUST-215   |           3 |             630.00 |
| CUST-398   |           3 |             605.00 |
| CUST-378   |           3 |             525.00 |
| CUST-128   |           3 |             390.00 |
| CUST-426   |           3 |             375.00 |
| CUST-125   |           3 |             345.00 |
+------------+-------------+--------------------+
-- 42 rows in set (0.020 sec)