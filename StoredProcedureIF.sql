CREATE DATABASE ss08_tsu;
USE ss08_tsu;
CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    total_amount DECIMAL(15, 2) NOT NULL
);
INSERT INTO orders (order_id, total_amount) VALUES
('DH001', 6500000.00),  -- Đơn hàng giá trị cao
('DH002', 1200000.00),  -- Đơn hàng bình thường
('DH003', 5000000.00),  -- Đơn hàng giá trị cao (bằng mốc 5 triệu)
('DH004', 3500000.00),  -- Đơn hàng bình thường
('DH005', 15000000.00); -- Đơn hàng giá trị cao

OPTIMIZE TABLE mysql.user;

DELIMITER //
CREATE PROCEDURE sp_check_order_value(IN p_total_amount DECIMAL(15, 2))
BEGIN
    IF p_total_amount >= 5000000.00 THEN
        SELECT 'Đơn hàng giá trị cao' AS `Thông báo`;
    ELSE
        SELECT 'Đơn hàng bình thường' AS `Thông báo`;
    END IF;
END //

DELIMITER ;


CALL sp_check_order_value(); 

SELECT * from orders;