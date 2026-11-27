CREATE DATABASE Retail_Store;
USE Retail_Store;
SHOW DATABASES;
CREATE TABLE Categories (category_id INT PRIMARY KEY AUTO_INCREMENT,category_name VARCHAR(50) NOT NULL UNIQUE);
INSERT INTO Categories (category_name)VALUES
('Electronics'),
('Clothing'),
('Grocery'),
('Furniture');
SELECT*FROM Categories;
CREATE TABLE Sales (sale_id INT PRIMARY KEY AUTO_INCREMENT,invoice_no VARCHAR(20) UNIQUE NOT NULL,
sale_date DATE NOT NULL,customer_name VARCHAR(50) NOT NULL,city VARCHAR(50),
product_name VARCHAR(50) NOT NULL,category_id INT,quantity INT UNSIGNED NOT NULL,
unit_price DECIMAL(10,2) UNSIGNED NOT NULL,discount_percent DECIMAL(5,2) DEFAULT 0,
payment_method VARCHAR(30),order_status VARCHAR(20) DEFAULT 'Completed',
CHECK (quantity > 0),CHECK (discount_percent BETWEEN 0 AND 100),FOREIGN KEY (category_id)
REFERENCES Categories(category_id));
ALTER TABLE Sales
MODIFY unit_price DECIMAL(10,2) NOT NULL;
ALTER TABLE Sales
MODIFY discount_percent DECIMAL(5,2) DEFAULT 0;
SELECT*FROM Sales ;
INSERT INTO Sales
(invoice_no, sale_date, customer_name, city,
product_name, category_id, quantity,
unit_price, discount_percent, payment_method,
order_status)
VALUES

('INV101','2026-01-01','Arun','Kochi',
'Laptop',1,2,50000,5,'UPI','Completed'),

('INV102','2026-01-02','Priya','Kollam',
'T-Shirt',2,3,500,10,'Cash','Completed'),

('INV103','2026-01-03','Rahul','Trivandrum',
'Rice',3,5,60,0,'UPI','Completed'),

('INV104','2026-01-04','Anu','Kochi',
'Chair',4,2,2500,5,'Card','Completed'),

('INV105','2026-01-05','Akhil','Kollam',
'Mobile',1,1,20000,10,'UPI','Pending'),

('INV106','2026-01-06','Meera','Trivandrum',
'Jeans',2,2,1200,5,'Cash','Completed'),

('INV107','2026-01-07','Nikhil','Kochi',
'Sugar',3,10,45,0,'Card','Completed'),

('INV108','2026-01-08','Diya','Kollam',
'Table',4,1,5000,10,'UPI','Cancelled'),

('INV109','2026-01-09','Vishnu','Trivandrum',
'Headphones',1,4,1500,5,'Cash','Completed'),

('INV110','2026-01-10','Sneha','Kochi',
'Kurti',2,2,900,0,'UPI','Completed'),

('INV111','2026-01-11','Amal','Kollam',
'Milk',3,6,30,0,'Cash','Pending'),

('INV112','2026-01-12','Riya','Trivandrum',
'Sofa',4,1,15000,10,'Card','Completed');
SELECT*FROM Sales ;
SELECT customer_name FROM Sales;
SELECT product_name,unit_price from Sales;
SELECT DISTINCT city FROM Sales;
SELECT  DISTINCT payment_method FROM Sales;
SELECT DISTINCT order_status FROM Sales;
SELECT customer_name  AS customer, city AS location FROM Sales;
