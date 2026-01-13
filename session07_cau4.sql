-- =========================
-- FULL CODE (MySQL)

DROP DATABASE IF EXISTS ecommerce_subquery;
CREATE DATABASE ecommerce_subquery;
USE ecommerce_subquery;

CREATE TABLE customers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0),
  CONSTRAINT fk_orders_customers
    FOREIGN KEY (customer_id) REFERENCES customers(id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

INSERT INTO customers (name, email) VALUES
('Nguyen Van An',  'an@gmail.com'),
('Tran Thi Bich',  'bich@gmail.com'),
('Le Quang Huy',   'huy@gmail.com'),
('Pham Minh Khoa', 'khoa@gmail.com'),
('Do Thi Lan',     'lan@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2026-01-01', 1200000.00),
(1, '2026-01-03',  500000.00),
(2, '2026-01-02', 2300000.00),
(3, '2026-01-04',  990000.00),
(3, '2026-01-05', 1500000.00),
(5, '2026-01-06',  300000.00);


SELECT
  c.name AS customer_name,
  (
    SELECT COUNT(*)
    FROM orders o
    WHERE o.customer_id = c.id
  ) AS order_count
FROM customers c
ORDER BY order_count DESC, customer_name ASC;
