CREATE DATABASE shop;
USE shop;

CREATE TABLE Customer(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100),
    gender TINYINT,
    birth_date DATE
);

CREATE TABLE Category(
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100)
);

CREATE TABLE Product(
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE Orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    status VARCHAR(20),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Details(
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Customer(full_name,email,gender,birth_date) VALUES
('Nguyen Van A','a@gmail.com',1,'2000-01-01'),
('Tran Thi B','b@gmail.com',0,'1999-05-10'),
('Le Van C','c@gmail.com',1,'2001-03-15');

INSERT INTO Category(category_name) VALUES
('Do uong'),
('Do an'),
('Gia dung');

INSERT INTO Product(product_name,price,category_id) VALUES
('Nuoc ngot',10000,1),
('Banh mi',15000,2),
('Sua hop',20000,1),
('Noi com',500000,3),
('Mi goi',5000,2);

INSERT INTO Orders(customer_id,status,order_date) VALUES
(1,'completed','2024-04-01'),
(2,'completed','2024-04-02'),
(3,'pending','2024-04-03');

INSERT INTO Order_Details(order_id,product_id,quantity,unit_price) VALUES
(1,1,5,10000),
(1,2,2,15000),
(2,4,1,500000),
(2,3,3,20000),
(3,5,10,5000);

SELECT SUM(od.quantity * od.unit_price) AS total_revenue
FROM Orders o
JOIN Order_Details od ON o.order_id = od.order_id
WHERE o.status = 'completed';

SELECT 
    c.category_name,
    COUNT(p.product_id) AS total_products,
    AVG(p.price) AS avg_price
FROM Category c
JOIN Product p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

SELECT 
    cu.full_name,
    SUM(od.quantity * od.unit_price) AS total_spent
FROM Customer cu
JOIN Orders o ON cu.customer_id = o.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
WHERE o.status = 'completed'
GROUP BY cu.customer_id, cu.full_name
HAVING SUM(od.quantity * od.unit_price) > 500000;

SELECT product_name, price
FROM Product
WHERE price > (
    SELECT AVG(price) FROM Product
);