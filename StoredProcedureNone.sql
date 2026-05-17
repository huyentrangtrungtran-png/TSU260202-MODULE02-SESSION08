CREATE DATABASE ss08_tsu;
USE ss08_tsu;
CREATE TABLE students (
    student_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    class_name VARCHAR(50) NOT NULL
);
INSERT INTO students (student_id, full_name, class_name) VALUES
('SV001', 'Nguyễn Văn An', 'CNTT1'),
('SV002', 'Trần Thị Bình', 'CNTT2'),
('SV003', 'Lê Hoàng Cường', 'KTPM1'),
('SV004', 'Phạm Minh Đức', 'CNTT1'),
('SV005', 'Vũ Thị Em', 'KTPM2');

DELIMITER //

CREATE PROCEDURE sp_get_all_students()
BEGIN
    SELECT student_id, full_name, class_name 
    FROM students;
END //

DELIMITER ;

CALL sp_get_all_students();


SELECT * from students;