use dummy;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50)
);

-- Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 3. INSERT SAMPLE DATA
INSERT INTO Customers (CustomerID, Name, Email) VALUES
(1, 'Alice', 'alice@example.com'),
(2, 'Bob', 'bob@example.com'),
(3, 'Charlie', 'charlie@example.com');

INSERT INTO Customers (CustomerID, Name, Email) VALUES
(4, 'David', 'david@example.com');


INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount) VALUES
(101, 1, '2025-01-01', 250.50),
(102, 2, '2025-01-05', 150.00),
(103, 2, '2025-01-10', 300.00),
(104, 4, '2025-01-12', 100.00); 


SELECT Customers.Name, Orders.OrderID, Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.Name, Orders.OrderID, Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;


SELECT Customers.Name, Orders.OrderID, Orders.Amount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;
SELECT Customers.Name, Orders.OrderID, Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION

SELECT Customers.Name, Orders.OrderID, Orders.Amount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

SELECT Customers.Name, Orders.OrderID
FROM Customers
CROSS JOIN Orders;


SELECT a.Name AS Customer1, b.Name AS Customer2
FROM Customers a
INNER JOIN Customers b
ON LEFT(a.Name,1) = LEFT(b.Name,1)
WHERE a.CustomerID < b.CustomerID;


DROP TABLE IF EXISTS CustomerOrders;
CREATE TABLE CustomerOrders AS
SELECT * FROM Customers
NATURAL JOIN Orders;
