-- Create the database
CREATE DATABASE RetailDB;

-- Switch to the database
USE RetailDB;

-- Drop tables if they exist (to allow reruns)
IF OBJECT_ID('OrderItems', 'U') IS NOT NULL DROP TABLE OrderItems;
IF OBJECT_ID('Orders', 'U') IS NOT NULL DROP TABLE Orders;
IF OBJECT_ID('Products', 'U') IS NOT NULL DROP TABLE Products;
IF OBJECT_ID('Customers', 'U') IS NOT NULL DROP TABLE Customers;

-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE NOT NULL
);

-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2) NOT NULL
);

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Create OrderItems table
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert Customers
INSERT INTO Customers (FirstName, LastName, Email, JoinDate)
VALUES
('John', 'Smith', 'john.smith@email.com', '2022-01-10'),
('Jane', 'Doe', 'jane.doe@email.com', '2022-03-15'),
('Michael', 'Brown', 'michael.brown@email.com', '2022-06-20'),
('Emily', 'Johnson', 'emily.johnson@email.com', '2021-11-05'),
('David', 'Williams', 'david.williams@email.com', '2023-02-18'),
('Sarah', 'Miller', 'sarah.miller@email.com', '2022-05-30'),
('Robert', 'Davis', 'robert.davis@email.com', '2021-09-25'),
('Laura', 'Wilson', 'laura.wilson@email.com', '2023-01-12'),
('Daniel', 'Taylor', 'daniel.taylor@email.com', '2022-07-08'),
('Olivia', 'Anderson', 'olivia.anderson@email.com', '2021-12-14');

-- Insert Products
INSERT INTO Products (ProductName, Category, Price)
VALUES
('Laptop', 'Electronics', 1200.00),
('Smartphone', 'Electronics', 800.00),
('Headphones', 'Accessories', 150.00),
('Desk Chair', 'Furniture', 250.00),
('Monitor', 'Electronics', 300.00),
('Keyboard', 'Accessories', 45.00),
('Mouse', 'Accessories', 30.00),
('Tablet', 'Electronics', 450.00),
('Coffee Maker', 'Appliances', 90.00),
('Backpack', 'Accessories', 60.00);

-- Insert Orders
INSERT INTO Orders (CustomerID, OrderDate)
VALUES
(1, '2023-01-05'), (2, '2023-02-10'), (1, '2023-03-12'),
(3, '2023-04-22'), (4, '2023-05-18'), (5, '2023-06-03'),
(6, '2023-06-15'), (7, '2023-07-08'), (8, '2023-07-19'),
(9, '2023-08-01'), (10, '2023-08-05'), (2, '2023-08-20'),
(3, '2023-09-10'), (4, '2023-09-15'), (5, '2023-09-25'),
(6, '2023-10-05'), (7, '2023-10-12'), (8, '2023-10-20'),
(9, '2023-11-01'), (10, '2023-11-05');

-- Insert Order Items
INSERT INTO OrderItems (OrderID, ProductID, Quantity)
VALUES
(1, 1, 1), (1, 3, 2),
(2, 2, 1), (2, 6, 1),
(3, 4, 1), (3, 2, 1),
(4, 5, 2), (4, 7, 1),
(5, 8, 1), (5, 10, 1),
(6, 9, 1), (6, 3, 2),
(7, 2, 1), (7, 1, 1),
(8, 5, 1), (8, 6, 1), (8, 7, 2),
(9, 4, 1), (9, 8, 1),
(10, 3, 1), (10, 1, 1),
(11, 10, 1), (11, 9, 1),
(12, 2, 2), (12, 3, 1),
(13, 5, 1), (13, 4, 1),
(14, 6, 3), (14, 2, 1),
(15, 7, 1), (15, 1, 1),
(16, 8, 2), (16, 9, 1),
(17, 3, 1), (17, 10, 1),
(18, 1, 1), (18, 6, 2),
(19, 2, 1), (19, 7, 1),
(20, 5, 1), (20, 8, 1);

-- View sample output
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderItems;
