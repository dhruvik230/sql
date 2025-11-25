CREATE DATABASE DataDigger;
USE DataDigger;

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255)
);

INSERT INTO Customers (Name, Email, Address) VALUES
('punit', 'punit@gmail.com', 'New York'),
('jay', 'jay@gmail.com', 'London'),
('sumit', 'sumit@gmail.com', 'Paris'),
('deep', 'deep@gmail.com', 'dubai'),
('vivek', 'vivek@gmail.com', 'india');

SELECT * FROM Customers;

USE DataDigger;

SELECT * FROM Customers;

INSERT INTO Customers (Name, Email, Address)
VALUES ('jay','jay@gmail.com', 'London');

UPDATE Customers
SET Address = 'Toronto'
WHERE CustomerID = 2;

SELECT * FROM Customers WHERE Name = 'jay';

DELETE FROM Customers WHERE CustomerID = 5;

SELECT * FROM Customers WHERE Name = 'punit';


-- -----------------------------------------------------
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, '2025-10-05', 1500.00),
(2, '2025-09-28', 2500.00),
(3, '2025-10-15', 1800.00),
(1, '2025-11-01', 3200.00),
(4, '2025-10-30', 2100.00);

SELECT * FROM Orders WHERE CustomerID = 1;

UPDATE Orders SET TotalAmount = 3500.00 WHERE OrderID = 4;

DELETE FROM Orders WHERE OrderID = 2;

select * from orders
WHERE OrderDate >= (CURDATE() - INTERVAL 30 DAY);

SELECT 
    MAX(TotalAmount) AS HighestOrder,
    MIN(TotalAmount) AS LowestOrder,
    AVG(TotalAmount) AS AverageOrder
FROM Orders;

-------------------------------------------
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT
);

INSERT INTO Products (ProductName, Price, Stock) VALUES
('Laptop', 2200.00, 10),
('Headphones', 500.00, 25),
('Smartphone', 1500.00, 5),
('Keyboard', 700.00, 0),
('airburds', 1800.00, 8);

SELECT * FROM Products ORDER BY Price DESC;

UPDATE Products SET Price = 1600.00 WHERE Productid = '3';

SELECT * FROM Products;

DELETE FROM Products
WHERE Stock = 0;

CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 1, 2200.00),
(1, 2, 2, 1000.00),
(3, 3, 1, 1600.00),
(4, 5, 1, 1800.00),
(4, 2, 3, 1500.00);

SELECT * FROM OrderDetails WHERE OrderID = 4;

SELECT SUM(SubTotal) AS TotalRevenue FROM OrderDetails;

SELECT ProductID, SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC
LIMIT 3;

SELECT ProductID, COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 2
GROUP BY ProductID;












