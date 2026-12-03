use MK;

Drop Table dbo.Employee2;


CREATE TABLE dbo.Employee2
(
 EmployeeID INT , 
 FirstName  varchar(50) ,
 LastName varchar(50) ,
 Phone varchar(20) ,
 Email varchar(50),
 Department VARCHAR(50),
 Salary money, 
 Mgrid INT
);

INSERT INTO dbo.Employee2 VALUES 
(1, 'Adam', 'Owens', '444345999' , 'adam@demo.com','IT',4500,3),
(2, 'Mark', 'Wilis', '245666921' , 'mark@demo.com','HR',6500,1),
(3, 'Valentina', 'Bruce', '321888909' , 'valentina@demo.com','FINANCE',8000,NULL),
(4, 'shreya', 'Owens', '444345989' , 'shreya@demo.com','IT',4500,6),
(5, 'Riley', 'Jones', '123345959' , 'riley@demo.com','HR',6700,3),
(6, 'Natasha', 'Lee', '321888909' , 'natasha@demo.com','FINANCE',5000,1);

select * from dbo.Employee2;

select emp.FirstName+' '+emp.LastName as Employee,
mgr.FirstName+' '+mgr.LastName as Manager
from dbo.Employee2 emp  INNER JOIN dbo.employee2 mgr ON emp.mgrid=mgr.employeeid;