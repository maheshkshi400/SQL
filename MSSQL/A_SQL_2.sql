use MK;

CREATE TABLE dbo.Employee1
(
 EmployeeID INT , 
 FirstName  varchar(50) ,
 LastName varchar(50) ,
 Phone varchar(20) ,
 Email varchar(50),
 Department VARCHAR(50),
 Salary money 
);

INSERT INTO dbo.Employee1 VALUES 
(1, 'Adam', 'Owens', '444345999' , 'adam@demo.com','IT',4500),
(2, 'Mark', 'Wilis', '245666921' , 'mark@demo.com','HR',6500),
(3, 'Valentina', 'Bruce', '321888909' , 'valentina@demo.com','FINANCE',8000),
(4, 'shreya', 'Owens', '444345989' , 'shreya@demo.com','IT',4500),
(5, 'Riley', 'Jones', '123345959' , 'riley@demo.com','HR',6700),
(6, 'Natasha', 'Lee', '321888909' , 'natasha@demo.com','FINANCE',5000);

select * from dbo.Employee1;


select * from dbo.Employee1 where salary =(select max(salary) from dbo.Employee1);

select top 1 * from dbo.Employee1 order by salary desc;

select top 1 * from
(select top 3 * from dbo.Employee1 order by salary desc) sal_order 
order by salary;

with high_cte as(
select *,DENSE_RANK() OVER (ORDER BY salary DESC) AS RNK from dbo.Employee1 )

select * from high_cte where RNK=3;



with high_cte as(
select *,DENSE_RANK() OVER (partition by Department order by salary DESC) AS RNK from dbo.Employee1 )

select * from high_cte where RNK=2;
 