/* SQL Server: Satış, müştəri və işçi analizi */
USE Task;
GO

-- 1. Aylıq satış gəliri və əvvəlki (satış olan) ayla fərq
WITH Monthly AS (
    SELECT DATEFROMPARTS(YEAR(SaleDate), MONTH(SaleDate), 1) AS SaleMonth,
           SUM(Quantity * UnitPrice) AS Revenue
    FROM dbo.Sales
    GROUP BY DATEFROMPARTS(YEAR(SaleDate), MONTH(SaleDate), 1)
)
SELECT SaleMonth, Revenue,
       Revenue - LAG(Revenue) OVER (ORDER BY SaleMonth) AS DiffFromPrevious
FROM Monthly
ORDER BY SaleMonth;

-- 2. Şəhər və satış kanalı üzrə gəlir
SELECT City, Channel, SUM(Quantity * UnitPrice) AS Revenue
FROM dbo.Sales
GROUP BY City, Channel
ORDER BY Revenue DESC;

-- 3. Hər kateqoriyada ən çox gəlir gətirən 3 məhsul
WITH Ranked AS (
    SELECT Category, Product,
           SUM(Quantity * UnitPrice) AS Revenue,
           DENSE_RANK() OVER (PARTITION BY Category
                              ORDER BY SUM(Quantity * UnitPrice) DESC) AS Rnk
    FROM dbo.Sales
    GROUP BY Category, Product
)
SELECT Category, Product, Revenue, Rnk
FROM Ranked
WHERE Rnk <= 3
ORDER BY Category, Rnk;

-- 4. Müştərilərin sifariş dəyəri (cari qiymətlə, bütün statuslar)
SELECT c.CustomerID, c.FullName,
       COUNT(o.OrderID) AS OrderCount,
       COALESCE(SUM(o.Quantity * p.Price), 0) AS OrderValue
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
LEFT JOIN dbo.Products AS p ON p.ProductID = o.ProductID
GROUP BY c.CustomerID, c.FullName
ORDER BY OrderValue DESC;

-- 5. Sifarişlərin statuslar üzrə bölgüsü
SELECT Status, COUNT(*) AS OrderCount
FROM dbo.Orders
GROUP BY Status
ORDER BY OrderCount DESC;

-- 6. Heç sifariş edilməyən məhsullar
SELECT p.ProductID, p.ProductName, p.Stock
FROM dbo.Products AS p
WHERE NOT EXISTS (SELECT 1 FROM dbo.Orders AS o WHERE o.ProductID = p.ProductID);

-- 7. İşçilər və onların rəhbərləri
SELECT e.FullName AS Employee, m.FullName AS Manager
FROM dbo.Employees AS e
LEFT JOIN dbo.Employees AS m ON m.EmployeeID = e.ManagerID;

-- 8. Öz şöbəsinin orta maaşından çox alan işçilər
WITH DeptSalary AS (
    SELECT FullName, DepartmentID, Salary,
           AVG(Salary) OVER (PARTITION BY DepartmentID) AS DeptAvg
    FROM dbo.Employees
)
SELECT FullName, DepartmentID, Salary, DeptAvg
FROM DeptSalary
WHERE Salary > DeptAvg;

-- 9. 2026-da yeni gələn müştərilər (ClientID üzrə)
SELECT n.ClientID, n.FullName, n.City
FROM dbo.Clients2026 AS n
WHERE NOT EXISTS (SELECT 1 FROM dbo.Clients2025 AS o WHERE o.ClientID = n.ClientID);

-- 10. 2025-də olub 2026-da olmayan müştərilər
SELECT o.ClientID, o.FullName, o.City
FROM dbo.Clients2025 AS o
WHERE NOT EXISTS (SELECT 1 FROM dbo.Clients2026 AS n WHERE n.ClientID = o.ClientID);
