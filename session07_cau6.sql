
DROP DATABASE IF EXISTS ecommerce_having_avg;
CREATE DATABASE ecommerce_having_avg;
USE ecommerce_having_avg;
CREATE TABLE orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  total_amount DECIMAL(12,2) NOT NULL CHECK (total_amount >= 0)
);

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2026-01-01', 1200000.00),
(1, '2026-01-03',  500000.00),
(2, '2026-01-02', 2300000.00),
(2, '2026-01-05', 1500000.00),
(3, '2026-01-04',  990000.00),
(4, '2026-01-06', 6000000.00),
(5, '2026-01-06',  300000.00);

SELECT
  customer_id,
  SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > (
  SELECT AVG(t.total_spent)
  FROM (
    SELECT customer_id, SUM(total_amount) AS total_spent
    FROM orders
    GROUP BY customer_id
  ) t
)
ORDER BY total_spent DESC;
