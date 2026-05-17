CREATE DATABASE ss08_tsu;
USE ss08_tsu;
CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    category VARCHAR(50) NOT NULL
);
INSERT INTO products (product_id, product_name, price, category) VALUES
('SP001', 'Điện thoại iPhone 15', 22000000.00, 'Điện tử'),
('SP002', 'Laptop Dell XPS', 35000000.00, 'Điện tử'),
('SP003', 'Áo sơ mi nam', 350000.00, 'Thời trang'),
('SP004', 'Tủ lạnh Samsung', 12000000.00, 'Gia dụng'),
('SP005', 'Tai nghe Bluetooth', 1500000.00, 'Điện tử');

DELIMITER //

CREATE PROCEDURE sp_get_products_by_category(IN p_category VARCHAR(50))
BEGIN
    SELECT *
    FROM products
    WHERE category = p_category;
END //

DELIMITER ;
DROP PROCEDURE IF EXISTS sp_get_products_by_category;

CALL sp_get_products_by_category('Điện tử');


SELECT * from products;