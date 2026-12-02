show databases;
create database DataDigger;
use DataDigger;

create table Customers (
    customerID int primary key,
    name varchar(100) not null,
    email varchar(100),
    address varchar(200)
);  

use DataDigger;
show tables;  

USE DataDigger;

INSERT INTO Customers (CustomerID, Name, Email, Address)VALUES
(1, 'Isha Sheth', 'isha@gmail.com', 'Bhavnagar'),
(2, 'Vaidehi Berani', 'vaidehi@gmail.com', 'Surat'),
(3, 'Kushangi Shah', 'kushangi@gmail.com', 'Ahmedabad'),
(4, 'Mansi Panchal', 'mansi@gmail.com', 'Vadodara'),
(5, 'Lalit Makwana', 'lalit@gmail.com', 'Rajkot');

select * from Customers;

update Customers set address = 'Mumbai' where CustomerID = 1;

select * from Customers where name like 'Isha%';

select * from Customers;

/*==================================================================================================*/
USE DataDigger;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

show tables;

INSERT INTO Orders(OrderID, CustomerID, OrderDate, TotalAmount)VALUES
(101, 1, '2026-11-28', 2500.00),
(102, 2, '2026-11-25', 1800.00),
(103, 3, '2026-11-20', 3200.00),
(104, 4, '2026-11-15', 950.00),
(105, 1, '2026-11-05', 4200.00);

select * from Orders;

select * from Orders where CustomerID = 1;

update Orders set TotalAmount = 2800.00 where OrderID = 101;

delete from Orders where OrderID = 105;

select * from Orders where OrderDate >= curdate() - interval 30 day;

select max(TotalAmount) as highest_Order,
	   min(TotalAmount) as lowest_Order,
       avg(TotalAmount) as average_Order from Orders;
       
/*===============================================================================================*/

create table Products (
       ProductID INT PRIMARY KEY,
       ProdcutName VARCHAR(100) NOT NULL,
       Price DECIMAL(10, 2),
       Stock INT
);

INSERT INTO Products (ProductID, ProdcutName, Price, Stock) VALUES
(201, 'Laptop', 55000.00, 10),
(202, 'Smartphone', 25000.00, 15),
(203, 'Headphones', 1500.00, 20),
(204, 'Keyboard', 800.00, 25),
(205, 'Mouse', 500.00, 0);

select * from Products;

select * from Products ORDER BY Price DESC;

update Products set Price = 1700 where ProductID = 203;

delete from Products where Stock = 0;

select * from Products where Price BETWEEN 500 And 2000;

select * from Products where Price = (select max(Price) from Products);

select * from Products where Price = (select min(Price) from Products);

/*==============================================================================================*/

CREATE TABLE OrderDetails1 (
    OrderDetailsID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails1 (OrderDetailsID, OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 101, 201, 1, 55000.00),
(2, 101, 202, 2, 3000.00),
(3, 102, 202, 1, 25000.00),
(4, 102, 203, 3, 4500.00),
(5, 103, 204, 2, 1600.00),
(6, 103, 203, 4, 6000.00),
(7, 104, 204, 3, 2400.00),
(8, 104, 202, 1, 25000.00);

select * from Orderdetails1;

select 8 from OrderDetails1 where OrderID = 101;

select SUM(SubTotal) AS Total_Revenue FROM Orderdetails1;

select ProductID,
SUM(Quantity) AS Total_Quantity FROM OrderDetails1 
GROUP BY ProductID
ORDER BY Total_Quantity DESC LIMIT 3;

select p.ProductID,
       p.ProdcutName,
       SUM(od.Quantity) AS Total_Quantity 
       FROM OrderDetails1 od
       JOIN Products p
       ON od.ProductID = p.ProductID
       GROUP BY p.ProductID, p.ProdcutName
       ORDER BY Total_Quantity DESC LIMIT 3;
       
select ProductID,
       COUNT(*) AS Times_Sold
       FROM OrderDetails
       where ProductID = 203
       GROUP BY ProductID;
       
USE DataDigger;
SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails1;       


