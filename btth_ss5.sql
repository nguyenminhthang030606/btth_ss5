CREATE DATABASE shop_db;
USE shop_db;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    total_amount DECIMAL(18,2),
    status VARCHAR(50),
    note TEXT,
    user_id INT
);

INSERT INTO orders (total_amount, status, note, user_id) VALUES
(2500000, 'COMPLETED', 'giao hàng gấp', 1),
(4500000, 'COMPLETED', 'bình thường', 2),
(4800000, 'PENDING', 'gấp cần xử lý', NULL),
(5100000, 'COMPLETED', 'gấp', 3),
(3000000, 'CANCELLED', 'gấp', 4),
(3500000, 'COMPLETED', 'ok', NULL),
(4200000, 'COMPLETED', 'gấp giao ngay', 5),
(2700000, 'PENDING', 'urgent gấp', NULL),
(3900000, 'COMPLETED', 'bình thường', 6),
(4600000, 'COMPLETED', 'gấp', NULL);

SELECT 
    order_id,
    total_amount,
    status,
    note,
    user_id,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM orders
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    AND status != 'CANCELLED'
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;