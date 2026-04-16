DROP DATABASE IF EXISTS store_management_db;
CREATE DATABASE store_management_db;
USE store_management_db;

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20)
);

CREATE TABLE ORDERS_ARCHIVE (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    ArchivedDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status)
VALUES
('Nguyen Van A', '2023-01-10', 500000, 'Completed'),
('Guest Customer', '2023-02-15', 1200000, 'Canceled'),
('Tran Thi B', '2023-05-20', 300000, 'Canceled'),
('Le Van C', '2024-01-05', 850000, 'Completed');

INSERT INTO ORDERS_ARCHIVE (OrderID, CustomerName, OrderDate, TotalAmount, Status)
SELECT OrderID, CustomerName, OrderDate, TotalAmount, Status
FROM ORDERS
WHERE Status = 'Canceled';

SET SQL_SAFE_UPDATES = 0;

DELETE FROM ORDERS
WHERE Status = 'Canceled';

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM ORDERS;
SELECT * FROM ORDERS_ARCHIVE;