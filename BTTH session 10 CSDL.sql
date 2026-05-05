create database emergency ;
use emergency ;

create table patients(
patient_id varchar(5) primary key,
full_name varchar (100) not null,
admission_time datetime default current_timestamp
);

create table vitals_logs (
log_id int auto_increment primary key,
patient_id varchar(5),
heart_rate int check (heart_rate > 0),
blood_pressure varchar(10),
record_time datetime default current_timestamp
);

INSERT INTO Patients (Patient_ID, Full_Name)
VALUES 
('BN001', 'Nguyen Van A'),
('BN002', 'Tran Thi B'),
('BN003', 'Le Van C'),
('BN004', 'Pham Thi D'),
('BN005', 'Hoang Van E');

INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time)
VALUES
-- BN001
('BN001', 82, '122/80', '2026-05-05 08:00:00'),
('BN001', 88, '130/85', '2026-05-05 10:00:00'),
('BN001', 76, '118/78', '2026-05-05 12:00:00'),

-- BN002
('BN002', 95, '135/88', '2026-05-05 08:30:00'),
('BN002', 102, '140/90', '2026-05-05 10:30:00'),
('BN002', 98, '138/87', '2026-05-05 12:30:00'),

-- BN003
('BN003', 70, '110/70', '2026-05-05 07:45:00'),
('BN003', 75, '115/72', '2026-05-05 09:45:00'),
('BN003', 72, '112/71', '2026-05-05 11:45:00'),

-- BN004
('BN004', 85, '125/82', '2026-05-05 08:15:00'),
('BN004', 90, '130/85', '2026-05-05 10:15:00'),
('BN004', 87, '128/83', '2026-05-05 12:15:00'),

-- BN005
('BN005', 60, '105/65', '2026-05-05 07:30:00'),
('BN005', 65, '108/68', '2026-05-05 09:30:00'),
('BN005', 63, '106/66', '2026-05-05 11:30:00');


create index idx_PatientRecord on vitals_logs(Patient_id, record_time);

create view ER_Dashboard_View 
as
select p.*,  COALESCE( heart_rate, 'Pending') as HeartRate ,
case
	when heart_rate > 120 or  heart_rate < 50 then  'CRITICAL'
    else 'STABLE'
    end as Urgency_Level
from patients p 
left join vitals_logs v on v. patient_id = p. patient_id;


INSERT INTO ER_Dashboard_View (patient_id, full_name)
VALUES ('P999', 'Test User');

UPDATE ER_Dashboard_View
SET heart_rate = 100
WHERE patient_id = 'P001';

-- việc thêm UPDATE hoặc INSERT trực tiếp vào ER_Dashboard_View sẽ bị chặn 
-- nhằm bảo vệ dữ liệu gốc và ngăn chỉnh sửa trực tiếp trên Dashboard 