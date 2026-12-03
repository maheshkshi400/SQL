use MK;

CREATE TABLE dbo.Employee3
(
 Name varchar(5) , 
 Value  varchar(50) ,
 ID INT 
)

INSERT INTO dbo.Employee3 (Name, Value, ID) 
VALUES
('name', 'Adam', 1),
('Gende', 'Male', 1),
('Salar', '4000', 1);

select * from dbo.Employee3


select ID,
max (CASE WHEN Name='name' THEN Value END) AS Name,
max(CASE WHEN Name='Gende' THEN Value END )AS Gender,
max (CASE WHEN Name='Salar' THEN Value END ) AS Salary
from dbo.Employee3 GROUP BY ID;



