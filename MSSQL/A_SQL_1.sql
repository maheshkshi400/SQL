use MK;
TRUNCATE table dbo.Employee4;

CREATE TABLE dbo.Employee4
(
 EmployeeID INT , 
 FirstName  varchar(50) ,
 LastName varchar(50) ,
 Phone varchar(20) ,
 Email varchar(50),
 Address varchar(50)
);

INSERT INTO dbo.Employee4 VALUES 
(1, 'Adam', 'Owens', '444345999' , 'adam@demo.com','10880 Malibu Point'),
(2, 'Mark', 'Wilis', '245666921' , 'mark@demo.com','170 Allman Place'),
(3, 'Natasha', 'Lee', '321888909' , 'natasha@demo.com','    15 north street'),
(4, 'Adam', 'Owens', '444345999' , 'adam@demo.com','805 Wissen street'),
(5, 'Riley', 'Jones', '123345959' , 'riley@demo.com','  123,lakeme point'),
(6, 'Natasha', 'Lee', '321888909' , 'natasha@demo.com','32 welligton street');


Delete from dbo.Employee4
WHERE EmployeeID NOT IN 
(Select Max(EmployeeID) from dbo.Employee4 
GROUP BY FirstName, LastName);


With Employee_CTE as 
(Select .*,RANK() OVER (PARTITION BY FirstName, LastName ORDER BY EmployeeID DESC ) as Rank
FROM dbo.Employee4)

Delete from Employee_CTE 
WHERE Rank > 1