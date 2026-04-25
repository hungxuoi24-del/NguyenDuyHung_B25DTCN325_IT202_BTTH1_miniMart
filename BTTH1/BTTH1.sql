CREATE DATABASE BTTH1;
USE BTTH1;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) 
VALUES
('Nguyen Van A', '0900000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '0900000002', 'Hai Phong', 'Normal'),
('Le Van C', '0900000003', 'Da Nang', 'VIP'),
('Pham Thi D', '0900000004', 'HCM', 'Normal'),
('Hoang Van E', '0900000005', 'Hue', 'Normal'),
('Do Thi F', '0900000006', 'Can Tho', 'Normal'), -- chưa mua
('Vu Van G', '0900000007', 'Hai Phong', 'Normal'); -- chưa mua

INSERT INTO products (product_name, category, price, stock) 
VALUES
('Laptop Dell', 'Electronics', 1500, 10),
('iPhone 13', 'Electronics', 1200, 5),
('Samsung TV', 'Electronics', 800, 0), -- hết hàng
('Ban Phim', 'Accessories', 50, 20),
('Chuot', 'Accessories', 30, 25),
('Tai nghe', 'Accessories', 70, 15),
('Ao thun', 'Clothing', 20, 50),
('Quan jean', 'Clothing', 40, 30),
('Ao khoac', 'Clothing', 60, 10),
('Giay sneaker', 'Clothing', 100, 8);

INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES
(1, 1, 1, 1500),
(1, 4, 2, 100),
(2, 2, 1, 1200),
(2, 5, 1, 30),
(2, 6, 1, 70),
(3, 3, 1, 800),
(3, 4, 1, 50),
(4, 7, 2, 40),
(4, 8, 1, 40),
(4, 9, 1, 60),
(5, 10, 1, 100),
(5, 1, 1, 1500);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

