create database patient_system;
use patient_system;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

CREATE PROCEDURE InsertPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients (full_name, age, gender)
        VALUES (
            CONCAT('Patient_', i),
            FLOOR(RAND() * 100), -- tuổi từ 0 - 99
            IF(RAND() > 0.5, 'Male', 'Female')
        );

        SET i = i + 1;
    END WHILE;
END $$

DELIMITER ;

CALL InsertPatients();

alter table patients 
add phone int ;

UPDATE Patients
SET phone = CONCAT('09', LPAD(FLOOR(RAND()*100000000), 8, '0'));

explain select * from patients
where phone = 0912345678;

-- trước khi tạo index hệ thống thực hiện full table scan
-- thời gian truy vấn chậm khi dữ liệu lớn
-- sau khi tạo index truy vấn sử dụng chỉ mục
-- giảm số dòng cần đọc, cải thiện hiệu năng đáng kể