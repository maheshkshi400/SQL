use Mk;

create table sales(Month_name VARCHAR(20),sales int);

insert into sales (Month_name,sales) values('April','11000')
insert into sales (Month_name,sales) values('May','12000')
insert into sales (Month_name,sales) values('June','13000') 
insert into sales (Month_name,sales) values('July','14000')
insert into sales (Month_name,sales) values('August','15000')
insert into sales (Month_name,sales) values('September','16000')
insert into sales (Month_name,sales) values('October','17000')
insert into sales (Month_name,sales) values('November','18000')
insert into sales (Month_name,sales) values('December','19000')
insert into sales (Month_name,sales) values('January','20000')
insert into sales (Month_name,sales) values('February','21000')
insert into sales (Month_name,sales) values('March','22000')

select * from dbo.sales;


select * from dbo.sales ORDER BY  
CASE  when Month_name = 'january' then 1
when Month_name = 'february' then 2
when Month_name = 'march' then 3
when Month_name = 'april' then 4
when Month_name = 'may' then 5
when Month_name = 'june' then 6
when Month_name = 'july' then 7
when Month_name = 'august' then 8
when Month_name = 'september' then 9
when Month_name = 'october' then 10
when Month_name = 'november' then 11
when Month_name = 'december' then 12
else NULL end;


use Mk;

create table Sales1(date date,sales int);

insert into Sales1 (date,sales) values('2023-12-05','11000')
insert into Sales1 (date,sales) values('2023-02-02','12000')
insert into Sales1 (date,sales) values('2023-07-11','13000') 
insert into Sales1 (date,sales) values('2023-03-15','14000')
insert into Sales1 (date,sales) values('2023-05-05','15000')
insert into Sales1 (date,sales) values('2023-11-06','16000')
insert into Sales1 (date,sales) values('2023-07-09','17000')


select * from Sales1;

SELECT DATENAME(month, date) AS MonthName,MONTH(date)as Month,Sales
FROM dbo.Sales1 ORDER BY Month;

