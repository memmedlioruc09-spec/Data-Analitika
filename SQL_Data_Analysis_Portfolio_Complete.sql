

IF DB_ID(N'DataAnalyticsPortfolio') IS NULL
BEGIN
    CREATE DATABASE DataAnalyticsPortfolio;
END;
GO

USE DataAnalyticsPortfolio;
GO

/*
===============================================================================
SECTION 2 - TABLE CREATION
===============================================================================
*/

-- 2.1 Customers
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Customers
    (
        CustomerID INT NOT NULL PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        City NVARCHAR(50),
        Phone NVARCHAR(30),
        Email NVARCHAR(100),
        RegisterDate DATE
    );
END;
GO

-- 2.2 Products
IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products
    (
        ProductID INT NOT NULL PRIMARY KEY,
        ProductName NVARCHAR(100) NOT NULL,
        Category NVARCHAR(50),
        Price DECIMAL(10,2) NOT NULL,
        Stock INT
    );
END;
GO

-- 2.3 Orders
IF OBJECT_ID(N'dbo.Orders', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Orders
    (
        OrderID INT NOT NULL PRIMARY KEY,
        CustomerID INT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL,
        OrderDate DATE NOT NULL,
        Status NVARCHAR(30),
        CONSTRAINT FK_Orders_Customers
            FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
        CONSTRAINT FK_Orders_Products
            FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
    );
END;
GO

-- 2.4 Employees
IF OBJECT_ID(N'dbo.Employees', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Employees
    (
        EmployeeID INT NOT NULL PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        DepartmentID INT,
        Salary DECIMAL(10,2),
        Bonus DECIMAL(10,2),
        HireDate DATE,
        ManagerID INT NULL,
        CONSTRAINT FK_Employees_Manager
            FOREIGN KEY (ManagerID) REFERENCES dbo.Employees(EmployeeID)
    );
END;
GO

-- 2.5 Highpaid
IF OBJECT_ID(N'dbo.Highpaid', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Highpaid
    (
        FullName NVARCHAR(100),
        Salary DECIMAL(10,2),
        DepartmentID INT
    );
END;
GO

-- 2.6 Sales
IF OBJECT_ID(N'dbo.Sales', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Sales
    (
        SaleID INT NOT NULL PRIMARY KEY,
        SaleDate DATE NOT NULL,
        City NVARCHAR(50),
        Channel NVARCHAR(30),
        Category NVARCHAR(50),
        Product NVARCHAR(100),
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL
    );
END;
GO

-- 2.7 Students
IF OBJECT_ID(N'dbo.Students', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Students
    (
        StudentID INT NOT NULL PRIMARY KEY,
        FullName NVARCHAR(100) NOT NULL,
        BirthDate DATE,
        Phone VARCHAR(30)
    );
END;
GO

-- 2.8 Clients2025
IF OBJECT_ID(N'dbo.Clients2025', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Clients2025
    (
        ClientID INT NOT NULL PRIMARY KEY,
        FullName NVARCHAR(100),
        City NVARCHAR(50)
    );
END;
GO

-- 2.9 Clients2026
IF OBJECT_ID(N'dbo.Clients2026', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Clients2026
    (
        ClientID INT NOT NULL PRIMARY KEY,
        FullName NVARCHAR(100),
        City NVARCHAR(50)
    );
END;
GO

/*
===============================================================================
SECTION 3 - SAMPLE DATA INSERTION
===============================================================================
*/

-- 3.1 Customers
IF NOT EXISTS (SELECT 1 FROM dbo.Customers)
BEGIN
    INSERT INTO dbo.Customers
        (CustomerID, FullName, City, Phone, Email, RegisterDate)
    VALUES
        (1, N'Elvin Məmmədov', N'Bakı',      N'0500000001', N'elvin@example.com',  '2025-01-15'),
        (2, N'Aysel Əliyeva',  N'Gəncə',     N'0500000002', N'aysel@example.com',  '2025-02-10'),
        (3, N'Rəşad Həsənov',  N'Bərdə',     N'0500000003', N'rashad@example.com', '2025-03-05'),
        (4, N'Nigar Quliyeva', N'Bakı',      N'0500000004', N'nigar@example.com',  '2025-04-20'),
        (5, N'Orxan İsmayılov',N'Sumqayıt',  N'0500000005', N'orxan@example.com',  '2025-05-12'),
        (6, N'Fidan Rzayeva',  N'Gəncə',     N'0500000006', N'fidan@example.com',  '2025-06-18'),
        (7, N'Anar Məmmədli',  N'Bakı',      N'0500000007', N'anar@example.com',   '2025-07-22'),
        (8, N'Vüsal Əliyev',   N'Şəki',      N'0500000008', N'vus al@example.com', '2025-08-09'),
        (9, N'Səbinə İbrahimova',N'Bərdə',   N'0500000009', NULL,                  '2025-09-14'),
        (10,N'Murad Qasımov',  N'Bakı',      N'0500000010', N'murad@example.com',  '2025-10-03');
END;
GO

-- 3.2 Products
IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products
        (ProductID, ProductName, Category, Price, Stock)
    VALUES
        (1, N'Laptop',        N'Elektronika', 1800.00, 15),
        (2, N'Mouse',         N'Elektronika',   35.00, 100),
        (3, N'Keyboard',      N'Elektronika',   75.00, 60),
        (4, N'Office Chair',  N'Mebel',        250.00, 20),
        (5, N'Desk',          N'Mebel',        400.00, 10),
        (6, N'Monitor',       N'Elektronika',  550.00, 25),
        (7, N'Notebook',      N'Ofis ləvazimatları', 5.00, 200);
END;
GO


-- 3.3 Orders
IF NOT EXISTS (SELECT 1 FROM dbo.Orders)
BEGIN
    INSERT INTO dbo.Orders
        (OrderID, CustomerID, ProductID, Quantity, OrderDate, Status)
    VALUES
        (1001, 1, 1, 1, '2025-01-20', N'Completed'),
        (1002, 2, 2, 3, '2025-02-15', N'Completed'),
        (1003, 3, 3, 2, '2025-03-10', N'Pending'),
        (1004, 1, 4, 1, '2025-04-05', N'Cancelled'),
        (1005, 4, 5, 2, '2025-05-18', N'Completed'),
        (1006, 5, 6, 2, '2025-06-11', N'Completed'),
        (1007, 6, 2, 5, '2025-07-09', N'Pending'),
        (1008, 7, 3, 1, '2025-08-17', N'Completed'),
        (1009, 8, 7, 20,'2025-09-21', N'Completed'),
        (1010,10, 1, 1, '2025-10-12', N'Cancelled'),
        (1011, 4, 6, 1, '2025-11-03', N'Completed'),
        (1012, 2, 5, 1, '2025-12-14', N'Pending');
END;
GO

-- 3.4 Employees
IF NOT EXISTS (SELECT 1 FROM dbo.Employees)
BEGIN
    INSERT INTO dbo.Employees
        (EmployeeID, FullName, DepartmentID, Salary, Bonus, HireDate, ManagerID)
    VALUES
        (1, N'Kamran Əliyev',    10, 5000.00, 500.00, '2020-01-10', NULL),
        (2, N'Leyla Məmmədova',  10, 3500.00, 300.00, '2021-03-15', 1),
        (3, N'Tural Həsənov',    20, 2800.00, 200.00, '2022-06-20', 1),
        (4, N'Sevinc Quliyeva',  20, 2200.00, 150.00, '2023-02-12', 3),
        (5, N'Ramin İsmayılov',  30, 1800.00, 100.00, '2024-05-01', 1),
        (6, N'Günay Rzayeva',    30, 1500.00, NULL,  '2024-09-16', 5),
        (7, N'Emin Abbasov',     40, 3200.00, 250.00, '2019-11-25', 1),
        (8, N'Lalə Hüseynova',   40, 2600.00, 200.00, '2022-04-08', 7);
END;
GO

-- 3.5 Highpaid: employees earning at least 3000
IF NOT EXISTS (SELECT 1 FROM dbo.Highpaid)
BEGIN
    INSERT INTO dbo.Highpaid (FullName, Salary, DepartmentID)
    SELECT FullName, Salary, DepartmentID
    FROM dbo.Employees
    WHERE Salary >= 3000;
END;
GO

-- 3.6 Sales
IF NOT EXISTS (SELECT 1 FROM dbo.Sales)
BEGIN
    INSERT INTO dbo.Sales
        (SaleID, SaleDate, City, Channel, Category, Product, Quantity, UnitPrice)
    VALUES
        (1,  '2025-01-05', N'Bakı',     N'Online', N'Elektronika', N'Laptop',       2, 1800.00),
        (2,  '2025-01-15', N'Gəncə',    N'Store',  N'Elektronika', N'Mouse',       10,   35.00),
        (3,  '2025-02-10', N'Bərdə',    N'Online', N'Mebel',       N'Office Chair', 3,  250.00),
        (4,  '2025-02-20', N'Bakı',     N'Store',  N'Mebel',       N'Desk',         2,  400.00),
        (5,  '2025-03-12', N'Sumqayıt', N'Online', N'Elektronika', N'Keyboard',     5,   75.00),
        (6,  '2025-03-25', N'Bakı',     N'Store',  N'Elektronika', N'Monitor',      2,  550.00),
        (7,  '2025-04-08', N'Gəncə',    N'Online', N'Mebel',       N'Desk',         1,  400.00),
        (8,  '2025-04-19', N'Bərdə',    N'Store',  N'Elektronika', N'Mouse',        8,   35.00),
        (9,  '2025-05-03', N'Bakı',     N'Online', N'Elektronika', N'Laptop',       1, 1800.00),
        (10, '2025-05-21', N'Sumqayıt', N'Store',  N'Mebel',       N'Office Chair', 2,  250.00),
        (11, '2025-06-11', N'Gəncə',    N'Online', N'Elektronika', N'Monitor',      3,  550.00),
        (12, '2025-06-27', N'Bakı',     N'Store',  N'Elektronika', N'Keyboard',     6,   75.00),
        (13, '2025-07-06', N'Bərdə',    N'Online', N'Mebel',       N'Desk',         2,  400.00),
        (14, '2025-07-22', N'Bakı',     N'Online', N'Elektronika', N'Mouse',       15,   35.00),
        (15, '2025-08-09', N'Sumqayıt', N'Store',  N'Elektronika', N'Laptop',       1, 1800.00),
        (16, '2025-08-24', N'Gəncə',    N'Store',  N'Mebel',       N'Office Chair', 4,  250.00),
        (17, '2025-09-02', N'Bakı',     N'Online', N'Elektronika', N'Monitor',      2,  550.00),
        (18, '2025-09-18', N'Bərdə',    N'Store',  N'Elektronika', N'Keyboard',     4,   75.00),
        (19, '2025-10-07', N'Gəncə',    N'Online', N'Mebel',       N'Desk',         1,  400.00),
        (20, '2025-10-29', N'Bakı',     N'Store',  N'Elektronika', N'Laptop',       1, 1800.00),
        (21, '2025-11-13', N'Sumqayıt', N'Online', N'Elektronika', N'Mouse',       20,   35.00),
        (22, '2025-11-26', N'Bakı',     N'Store',  N'Mebel',       N'Office Chair', 2,  250.00),
        (23, '2025-12-05', N'Bərdə',    N'Online', N'Elektronika', N'Monitor',      1,  550.00),
        (24, '2025-12-19', N'Gəncə',    N'Store',  N'Elektronika', N'Laptop',       1, 1800.00);
END;
GO

-- 3.7 Students
IF NOT EXISTS (SELECT 1 FROM dbo.Students)
BEGIN
    INSERT INTO dbo.Students (StudentID, FullName, BirthDate, Phone)
    VALUES
        (1, N'Əli Məmmədov',     '2003-05-10', '0501111111'),
        (2, N'Günel Əliyeva',    '2002-08-15', '0502222222'),
        (3, N'Murad Həsənov',    '2004-01-20', '0503333333'),
        (4, N'Səbinə Quliyeva',  '2003-11-05', '0504444444'),
        (5, N'Fuad İsmayılov',   '2001-07-25', '0505555555');
END;
GO

-- 3.8 Clients2025
IF NOT EXISTS (SELECT 1 FROM dbo.Clients2025)
BEGIN
    INSERT INTO dbo.Clients2025 (ClientID, FullName, City)
    VALUES
        (1, N'Elvin Məmmədov', N'Bakı'),
        (2, N'Aysel Əliyeva',  N'Gəncə'),
        (3, N'Rəşad Həsənov',  N'Bərdə'),
        (4, N'Nigar Quliyeva', N'Bakı'),
        (5, N'Orxan İsmayılov',N'Sumqayıt');
END;
GO

-- 3.9 Clients2026
IF NOT EXISTS (SELECT 1 FROM dbo.Clients2026)
BEGIN
    INSERT INTO dbo.Clients2026 (ClientID, FullName, City)
    VALUES
        (1, N'Elvin Məmmədov', N'Bakı'),
        (2, N'Fidan Rzayeva',  N'Gəncə'),
        (3, N'Anar Məmmədli',  N'Bərdə'),
        (4, N'Nigar Quliyeva', N'Bakı'),
        (5, N'Vüsal Əliyev',   N'Şəki');
END;
GO

/*
===============================================================================
SECTION 4 - BASIC DATA CHECKS
===============================================================================
*/

SELECT * FROM dbo.Customers;
SELECT * FROM dbo.Products;
SELECT * FROM dbo.Orders;
SELECT * FROM dbo.Employees;
SELECT * FROM dbo.Highpaid;
SELECT * FROM dbo.Sales;
SELECT * FROM dbo.Students;
SELECT * FROM dbo.Clients2025;
SELECT * FROM dbo.Clients2026;

-- Count records in each table
SELECT N'Customers' AS TableName, COUNT(*) AS TotalRows FROM dbo.Customers
UNION ALL SELECT N'Products', COUNT(*) FROM dbo.Products
UNION ALL SELECT N'Orders', COUNT(*) FROM dbo.Orders
UNION ALL SELECT N'Employees', COUNT(*) FROM dbo.Employees
UNION ALL SELECT N'Highpaid', COUNT(*) FROM dbo.Highpaid
UNION ALL SELECT N'Sales', COUNT(*) FROM dbo.Sales
UNION ALL SELECT N'Students', COUNT(*) FROM dbo.Students
UNION ALL SELECT N'Clients2025', COUNT(*) FROM dbo.Clients2025
UNION ALL SELECT N'Clients2026', COUNT(*) FROM dbo.Clients2026;
GO

/*
===============================================================================
SECTION 5 - TABLE ALTERATION AND DATA MODIFICATION PRACTICE
===============================================================================
*/

-- Add a column (run once; skip if it already exists)
IF COL_LENGTH(N'dbo.Products', N'Color') IS NULL
BEGIN
    ALTER TABLE dbo.Products
    ADD Color NVARCHAR(30) NULL;
END;
GO

-- Update a product color
UPDATE dbo.Products
SET Color = N'Black'
WHERE ProductID = 1 AND Color IS NULL;

-- UPDATE demonstration is wrapped in a transaction.
-- ROLLBACK keeps the sample data unchanged.
BEGIN TRANSACTION;

UPDATE dbo.Employees
SET Salary = Salary + 100
WHERE EmployeeID = 5;

ROLLBACK TRANSACTION;

-- DELETE demonstration is also rolled back.
BEGIN TRANSACTION;

DELETE FROM dbo.Students
WHERE StudentID = 5;

ROLLBACK TRANSACTION;
GO

/*
===============================================================================
SECTION 6 - 20 SQL DATA ANALYSIS TASKS AND SOLUTIONS
===============================================================================
*/

-- TASK 01: Show all customers.
SELECT
    CustomerID, FullName, City, Phone, Email, RegisterDate
FROM dbo.Customers
ORDER BY FullName;


-- TASK 02: Find customers who live in Baku.
SELECT
    CustomerID, FullName, City
FROM dbo.Customers
WHERE City = N'Bakı'
ORDER BY FullName;


-- TASK 03: Display unique customer cities.
SELECT DISTINCT City
FROM dbo.Customers
ORDER BY City;


-- TASK 04: Find employees whose salary is greater than 2500.
-- Show total income as salary plus bonus; handle NULL bonus.
SELECT
    EmployeeID,
    FullName,
    Salary,
    Bonus,
    Salary + ISNULL(Bonus, 0) AS TotalIncome
FROM dbo.Employees
WHERE Salary > 2500
ORDER BY TotalIncome DESC;


-- TASK 05: Calculate total sales revenue.
SELECT
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM dbo.Sales;


-- TASK 06: Calculate revenue, quantity and transaction count by city.
SELECT
    City,
    SUM(Quantity * UnitPrice) AS TotalRevenue,
    SUM(Quantity) AS TotalQuantity,
    COUNT(*) AS TransactionCount
FROM dbo.Sales
GROUP BY City
ORDER BY TotalRevenue DESC;


-- TASK 07: Show product categories with revenue greater than 1000.
SELECT
    Category,
    SUM(Quantity * UnitPrice) AS TotalRevenue,
    SUM(Quantity) AS TotalQuantity
FROM dbo.Sales
GROUP BY Category
HAVING SUM(Quantity * UnitPrice) > 1000
ORDER BY TotalRevenue DESC;


-- TASK 08: Show customers and their orders (INNER JOIN).
SELECT
    C.CustomerID,
    C.FullName,
    O.OrderID,
    O.OrderDate,
    O.Status
FROM dbo.Customers AS C
INNER JOIN dbo.Orders AS O
    ON C.CustomerID = O.CustomerID
ORDER BY O.OrderDate DESC;


-- TASK 09: Show order details with product names and calculated value.
SELECT
    O.OrderID,
    P.ProductName,
    P.Category,
    O.Quantity,
    P.Price,
    O.Quantity * P.Price AS OrderValue
FROM dbo.Orders AS O
INNER JOIN dbo.Products AS P
    ON O.ProductID = P.ProductID
ORDER BY OrderValue DESC;


-- TASK 10: Find customers who have never placed an order.
SELECT
    C.CustomerID,
    C.FullName,
    C.City
FROM dbo.Customers AS C
LEFT JOIN dbo.Orders AS O
    ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;


-- TASK 11: Find employees whose salary is above the company average.
SELECT
    EmployeeID,
    FullName,
    DepartmentID,
    Salary
FROM dbo.Employees
WHERE Salary > (SELECT AVG(Salary) FROM dbo.Employees)
ORDER BY Salary DESC;


-- TASK 12: Find products that have at least one order (EXISTS).
SELECT
    P.ProductID,
    P.ProductName,
    P.Price
FROM dbo.Products AS P
WHERE EXISTS
(
    SELECT 1
    FROM dbo.Orders AS O
    WHERE O.ProductID = P.ProductID
);


-- TASK 13: Summarize employee count and salary by department using a CTE.
WITH DepartmentStats AS
(
    SELECT
        DepartmentID,
        COUNT(*) AS EmployeeCount,
        AVG(Salary) AS AverageSalary,
        MAX(Salary) AS HighestSalary,
        MIN(Salary) AS LowestSalary
    FROM dbo.Employees
    GROUP BY DepartmentID
)
SELECT *
FROM DepartmentStats
ORDER BY AverageSalary DESC;


-- TASK 14: Rank employees by salary within each department.
SELECT
    FullName,
    DepartmentID,
    Salary,
    RANK() OVER
    (
        PARTITION BY DepartmentID
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM dbo.Employees
ORDER BY DepartmentID, SalaryRank;


-- TASK 15: Find the top three paid employees in each department.
WITH EmployeeRanking AS
(
    SELECT
        FullName,
        DepartmentID,
        Salary,
        ROW_NUMBER() OVER
        (
            PARTITION BY DepartmentID
            ORDER BY Salary DESC, EmployeeID
        ) AS RowNum
    FROM dbo.Employees
)
SELECT
    FullName,
    DepartmentID,
    Salary,
    RowNum
FROM EmployeeRanking
WHERE RowNum <= 3
ORDER BY DepartmentID, RowNum;


-- TASK 16: Combine client lists from 2025 and 2026.
-- UNION ALL keeps duplicates if the same client is in both lists.
SELECT ClientID, FullName, City, 2025 AS RegistrationYear
FROM dbo.Clients2025
UNION ALL
SELECT ClientID, FullName, City, 2026 AS RegistrationYear
FROM dbo.Clients2026
ORDER BY RegistrationYear, FullName;


-- TASK 17: Convert order status values into readable labels with CASE.
SELECT
    OrderID,
    CustomerID,
    Status,
    CASE
        WHEN Status = N'Completed' THEN N'Tamamlandı'
        WHEN Status = N'Cancelled' THEN N'Ləğv edildi'
        WHEN Status = N'Pending' THEN N'Gözləmədə'
        ELSE N'Digər'
    END AS StatusDescription
FROM dbo.Orders;


-- TASK 18: Calculate monthly sales revenue.
SELECT
    YEAR(SaleDate) AS SalesYear,
    MONTH(SaleDate) AS SalesMonth,
    SUM(Quantity * UnitPrice) AS MonthlyRevenue
FROM dbo.Sales
GROUP BY YEAR(SaleDate), MONTH(SaleDate)
ORDER BY SalesYear, SalesMonth;


-- TASK 19: Compare monthly revenue with the previous month using LAG.
WITH MonthlySales AS
(
    SELECT
        DATEFROMPARTS(YEAR(SaleDate), MONTH(SaleDate), 1) AS SalesMonth,
        SUM(Quantity * UnitPrice) AS Revenue
    FROM dbo.Sales
    GROUP BY YEAR(SaleDate), MONTH(SaleDate)
),
SalesComparison AS
(
    SELECT
        SalesMonth,
        Revenue,
        LAG(Revenue) OVER (ORDER BY SalesMonth) AS PreviousMonthRevenue
    FROM MonthlySales
)
SELECT
    SalesMonth,
    Revenue,
    PreviousMonthRevenue,
    Revenue - PreviousMonthRevenue AS RevenueChange,
    CAST
    (
        (Revenue - PreviousMonthRevenue) * 100.0
        / NULLIF(PreviousMonthRevenue, 0)
        AS DECIMAL(10,2)
    ) AS GrowthPercentage
FROM SalesComparison
ORDER BY SalesMonth;


-- TASK 20: Calculate order count and total order value per customer.
-- LEFT JOIN keeps customers with no orders in the result.
SELECT
    C.CustomerID,
    C.FullName,
    COUNT(O.OrderID) AS TotalOrders,
    SUM(O.Quantity * P.Price) AS TotalOrderValue
FROM dbo.Customers AS C
LEFT JOIN dbo.Orders AS O
    ON C.CustomerID = O.CustomerID
LEFT JOIN dbo.Products AS P
    ON O.ProductID = P.ProductID
GROUP BY C.CustomerID, C.FullName
ORDER BY TotalOrderValue DESC;


/*
===============================================================================
SECTION 7 - ADDITIONAL SQL PRACTICE SNIPPETS
===============================================================================
*/

-- COUNT(*) counts rows; COUNT(Email) counts non-NULL email values.
SELECT
    COUNT(*) AS TotalCustomers,
    COUNT(Email) AS CustomersWithEmail
FROM dbo.Customers;

-- ISNULL and COALESCE
SELECT
    FullName,
    ISNULL(Email, N'Email yoxdur') AS EmailAddress,
    COALESCE(Email, Phone, N'Əlaqə məlumatı yoxdur') AS ContactInfo
FROM dbo.Customers;

-- BETWEEN
SELECT *
FROM dbo.Employees
WHERE Salary BETWEEN 2000 AND 4000;

-- IN
SELECT *
FROM dbo.Sales
WHERE City IN (N'Bakı', N'Gəncə');

-- LIKE
SELECT *
FROM dbo.Customers
WHERE FullName LIKE N'A%';

-- Date functions
SELECT
    SaleDate,
    YEAR(SaleDate) AS SalesYear,
    MONTH(SaleDate) AS SalesMonth,
    DAY(SaleDate) AS SalesDay,
    DATEPART(QUARTER, SaleDate) AS SalesQuarter
FROM dbo.Sales;

SELECT GETDATE() AS CurrentDateTime;

SELECT DATEDIFF(DAY, '2025-01-01', '2025-01-31') AS DaysBetween;

SELECT DATEADD(DAY, 7, CAST('2025-01-01' AS DATE)) AS DateAfterSevenDays;

-- UNION removes duplicates; UNION ALL keeps duplicates.
SELECT City FROM dbo.Customers
UNION
SELECT City FROM dbo.Sales;

SELECT City FROM dbo.Customers
UNION ALL
SELECT City FROM dbo.Sales;

-- NOT EXISTS: products without any order
SELECT
    P.ProductID,
    P.ProductName
FROM dbo.Products AS P
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Orders AS O
    WHERE O.ProductID = P.ProductID
);

-- LEAD: compare each monthly revenue with the next month.
WITH MonthlySales AS
(
    SELECT
        DATEFROMPARTS(YEAR(SaleDate), MONTH(SaleDate), 1) AS SalesMonth,
        SUM(Quantity * UnitPrice) AS Revenue
    FROM dbo.Sales
    GROUP BY YEAR(SaleDate), MONTH(SaleDate)
)
SELECT
    SalesMonth,
    Revenue,
    LEAD(Revenue) OVER (ORDER BY SalesMonth) AS NextMonthRevenue
FROM MonthlySales
ORDER BY SalesMonth;

-- Self JOIN: show employees and their managers.
SELECT
    E.FullName AS EmployeeName,
    M.FullName AS ManagerName
FROM dbo.Employees AS E
LEFT JOIN dbo.Employees AS M
    ON E.ManagerID = M.EmployeeID;
