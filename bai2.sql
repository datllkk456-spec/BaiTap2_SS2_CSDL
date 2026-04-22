-- 1. Tạo database
-- CREATE DATABASE shop_db; 
USE shop_db;

-- 2. Tạo bảng ban đầu (bị lỗi như đề bài)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);

-- Email có thể NULL -> khách hàng không có email -> dữ liệu rỗng
-- Age không có ràng buộc kiểm soát -> age âm  

INSERT INTO CUSTOMERS VALUES
(1, 'Nguyen Van A', NULL, 25),
(2, 'Tran Thi B', 'b@example.com', -5),
(3, 'Le Van C', 'c@example.com', 30);

SELECT * FROM CUSTOMERS;

ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
ADD CONSTRAINT chk_age CHECK (Age >= 0);

SELECT * FROM CUSTOMERS;