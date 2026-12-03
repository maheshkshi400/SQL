use Mk;

create table Quaterly_sales(YEAR INT,Quarter_Name VARCHAR(5),sales int);

drop table Quaterly_sales;

insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2023,'Q1',11000);
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2023,'Q2',12000)
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2023,'Q3',13000) 
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2023,'Q4',14000)
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2024,'Q1',15000)
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2024,'Q2',16000)
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2024,'Q3',17000)
insert into Quaterly_sales (YEAR,Quarter_Name,sales) values(2024,'Q4',18000)

SELECT * FROM dbo.Quaterly_sales;

SELECT 
YEAR,
Quarter_Name as Quarter,
sales as current_sales,
LAG(sales) over (PARTITION BY YEAR ORDER BY Quarter_Name) as previous_sales
FROM dbo.Quaterly_sales;




SELECT 
YEAR,
Quarter_Name as Quarter,
sales as current_sales,
LEAD(sales) over (PARTITION BY YEAR ORDER BY Quarter_Name DESC) as previous_sales
FROM dbo.Quaterly_sales;