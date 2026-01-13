
DROP DATABASE IF EXISTS ecommerce_max_sum2;
CREATE DATABASE ecommerce_max_sum2;
USE ecommerce_max_sum2;

-- 1) Tạo bảng (cấu trúc như bài trước)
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
('Do Thi Lan',     'lan@gmail.com'),
('Hoang Gia Bao',  'bao@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2026-01-01', 1200000.00),
(1, '2026-01-03',  500000.00),
(2, '2026-01-02', 2300000.00),
(2, '2026-01-05', 1500000.00),
(3, '2026-01-04',  990000.00),
(4, '2026-01-06', 6000000.00),
(5, '2026-01-06',  300000.00),
(6, '2026-01-06', 5800000.00);

SELECT id, name, email
FROM customers
WHERE id IN (

  SELECT s.customer_id
  FROM (
    SELECT customer_id, SUM(total_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
  ) s
  WHERE s.total_spent = (
    SELECT MAX(m.total_spent)
    FROM (
      SELECT customer_id, SUM(total_amount) AS total_spent
      FROM orders
      GROUP BY customer_id
    ) m
  )
);
