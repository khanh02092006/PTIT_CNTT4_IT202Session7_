
DROP DATABASE IF EXISTS cau2;
CREATE DATABASE cau2;
USE cau2;

CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(150) NOT NULL,
  price DECIMAL(12,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE order_items (
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (order_id, product_id),
  CONSTRAINT fk_order_items_products
    FOREIGN KEY (product_id) REFERENCES products(id)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

INSERT INTO products (name, price) VALUES
('Chuột không dây', 250000.00),
('Bàn phím cơ', 1200000.00),
('Tai nghe Bluetooth', 800000.00),
('Màn hình 24 inch', 2500000.00),
('USB 64GB', 180000.00),
('SSD 512GB', 1500000.00),
('Webcam Full HD', 650000.00);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 2),
(101, 2, 1),
(102, 3, 1),
(102, 5, 3),
(103, 2, 1),
(104, 4, 1),
(105, 1, 1);

SELECT id, name, price
FROM products
WHERE id IN (
  SELECT DISTINCT product_id
  FROM order_items
);
