create database patient_information;
use patient_information;

CREATE TABLE Patients (
 Patient_ID INT PRIMARY KEY,
 Full_Name VARCHAR(100) , 
 Age INT, 
 Room_Number INT, 
 HIV_Status VARCHAR(50) , 
 Mental_Health_History VARCHAR(255)
 );
 
 INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History) VALUES
(1, 'Minh Thu', 30, 101, 'Negative' , 'None' ), 
(2, 'Hồng Vân' , 40, 102, 'Positive', 'Anxiety' ), 
(3, 'Cao Cường' , 25, 103, 'Negative' , 'None' ) ;

create view patient_view 
as
select * from patients
where age > 0
with check option;