create database finance;
use finance;

 CREATE TABLE Departments (
 Dept_ID INT PRIMARY KEY, 
 Dept_Name VARCHAR( 100)
 );
 
 CREATE TABLE Invoices ( 
 Invoice_ID INT PRIMARY KEY, 
 Pantient_ID INT, 
 Dept_ID INT, 
 Amount DECIMAL(10, 2)
 );
 
INSERT INTO Departments 
VALUES
 (1, 'Nội' ),
 (2, 'Ngoại' );
 
 INSERT INTO Invoices 
 VALUES 
 (101, 1, 1, 500.00),
 (102, 2, 1, 300.00), 
 (103, 3, 2, 1000.00);
 
 create view Department_Revenue_view 
 as
 select d. Dept_Name, count(pantient_ID) count_pantient , sum(Amount) total_amount from Departments d
 join Invoices i on i. Dept_ID = d. Dept_ID 
 group by d. Dept_ID , d. Dept_Name;
 
 explain select * from Department_Revenue_view ;
 
 select * from  Department_Revenue_view ;
 