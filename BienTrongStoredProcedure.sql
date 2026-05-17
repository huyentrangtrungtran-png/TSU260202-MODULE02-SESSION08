CREATE DATABASE ss08_tsu;
USE ss08_tsu;
CREATE TABLE employees (
    employee_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL
);

-- Nhập dữ liệu mẫu
INSERT INTO employees (employee_id, full_name, salary) VALUES
('NV001', 'Nguyễn Văn An', 12000000.00),
('NV002', 'Trần Thị Bình', 15500000.00),
('NV003', 'Lê Hoàng Cường', 18000000.00);

DELIMITER //

CREATE PROCEDURE sp_get_avg_salary()
BEGIN
    DECLARE v_avg_salary DECIMAL(15, 2);
    
    SELECT AVG(salary) INTO v_avg_salary FROM employees;
    
    SELECT v_avg_salary AS `Lương trung bình`;
END //

DELIMITER ;

CALL sp_get_avg_salary(); 


SELECT * from employees;