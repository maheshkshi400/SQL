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

select ID,[name],[Gende],[Salar] from
(select ID,Name as Ename,Value 
from dbo.Employee3 ) as source_table
PIVOT
(MAX(Value) 
FOR Ename IN ([name],[Gende],[Salar])
)as pivot_table;



