CREATE DATABASE DataTransformer;
USE DataTransformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate date
);    

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);    

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'Vishwa', 'Makwana', 'vm@gmail.com', '2023-01-10'),
(2, 'Brijesh', 'Sheth', 'brij.sheth@gmail.com', '2023-01-10');

SELECT * FROM Customers;


INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

SELECT * FROM Orders;


INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Dharmik', 'Berani', 'Sales', '2020-05-10', 60000),
(2, 'Mrunali', 'Sakriya', 'HR', '2021-08-15', 40000);

SELECT * FROM Employees;

-- 	QUERY 
-- 1. INNER JOIN: Retrieve all oreders and customer details where orders exist.
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.TotalAmount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders(if any).
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any).
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


-- 4. FULL OUTER JOIN: Retrieve all customers and all oreders, regardless of matching.
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION ALL

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Customers.CustomerID IS NULL;


-- 5. Subquery to find customers who have placed orders worth more than the average amount.
SELECT *
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount >
    (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);


-- 6. Subquery to find employees with salaries above the average salary.
SELECT *
FROM Employees
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
);


-- 7. Extract the year and month from the orderdate.
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth
FROM Orders;


-- 8. Calculate the difference in days between two dates
SELECT
    OrderID,
    OrderDate,
    CURDATE() AS CurrentDate,
    DATEDIFF(CURDATE(), OrderDate) AS DifferenceInDays
FROM Orders;


-- 9. Formate the orderdate to a more readable formate
SELECT
    OrderID,
    OrderDate,
    DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders;


-- 10. Concatenate firstname and lastname to from a full name
SELECT
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;


-- 11. Replace part of a string
SELECT
    CustomerID,
    FirstName,
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;


-- 12. Convert firstname to uppercase and lastname to lowercase
SELECT
    CustomerID,
    UPPER(FirstName) AS UpperName,
    LOWER(LastName) AS LowerName
FROM Customers;


-- 13. Trim exta spaces from the email field
SELECT
    CustomerID,
    TRIM(Email) AS CleanEmail
FROM Customers;


-- 14. Calculate the running total of totalamount for each order
SELECT
    OrderID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER
    (
        ORDER BY OrderDate, OrderID
    ) AS RunningTotal
FROM Orders;


-- 15. Rank orders based on totalamount using the rank function
SELECT
    OrderID,
    TotalAmount,
    RANK() OVER
    (
        ORDER BY TotalAmount DESC
    ) AS OrderRank
FROM Orders;


-- 16. Assign a disount based on totalamount in oredrs
SELECT
    OrderID,
    TotalAmount,

    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount

FROM Orders;


-- 17. Categorize employees salaries as high, medium, or low
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,

    CASE
        WHEN Salary > 50000 THEN 'High'
        WHEN Salary >= 30000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory

FROM Employees;




    