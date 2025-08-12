-- View 1: Customer Orders Summary
CREATE VIEW vw_CustomerOrders AS
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    SUM(oi.Quantity * p.Price) AS TotalSpend,
    MIN(o.OrderDate) AS FirstOrderDate,
    MAX(o.OrderDate) AS LastOrderDate
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LEFT JOIN OrderItems oi ON o.OrderID = oi.OrderID
LEFT JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY c.CustomerID, c.FirstName, c.LastName, c.Email;

-- View 2: Product Sales Summary
CREATE VIEW vw_ProductSales AS
SELECT 
    p.ProductID,
    p.ProductName,
    p.Category,
    SUM(oi.Quantity) AS TotalQuantitySold,
    SUM(oi.Quantity * p.Price) AS TotalRevenue,
    COUNT(DISTINCT oi.OrderID) AS OrdersContainingProduct
FROM Products p
LEFT JOIN OrderItems oi ON p.ProductID = oi.ProductID
GROUP BY p.ProductID, p.ProductName, p.Category;

-- View 3: Monthly Sales Trends
CREATE VIEW vw_MonthlySales AS
SELECT 
    YEAR(o.OrderDate) AS Year,
    MONTH(o.OrderDate) AS Month,
    DATENAME(MONTH, o.OrderDate) AS MonthName,
    SUM(oi.Quantity * p.Price) AS TotalRevenue,
    COUNT(DISTINCT o.OrderID) AS OrderCount
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate), DATENAME(MONTH, o.OrderDate);

-- View 4: Detailed Order Lines (for drill-through)
CREATE VIEW vw_OrderDetails AS
SELECT 
    o.OrderID,
    o.OrderDate,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    p.ProductName,
    p.Category,
    oi.Quantity,
    p.Price,
    (oi.Quantity * p.Price) AS LineTotal
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN OrderItems oi ON o.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID;
