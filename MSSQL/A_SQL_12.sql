use MK;


TRUNCATE TABLE  cust_age;


CREATE TABLE cust_age (
    First_Name VARCHAR(25),
    Last_Name VARCHAR(25),
    Birthdate DATE
);


INSERT INTO cust_age (First_Name, Last_Name, Birthdate) VALUES 
('Radhika', 'shegave', '2000-12-19'),
('shrutika', 'Bagave', '1984-02-17'),
('samadhan', 'kenjale', '1997-04-12'),
('shabnam', 'Tyagi', '1992-05-20'), 
('Shivani', 'bagal', '1958-04-12'),
('Tukaram', 'Mundhe', '2005-03-12'),
('MAHESH','KSHIRSAGAR','1984-10-15');

SELECT * FROM cust_age;

select First_Name,Last_name,Birthdate,
CASE 
when DATEADD(year, DATEDIFF(year,Birthdate, GETDATE()),Birthdate) > GETDATE()
then DATEDIFF(yy,Birthdate, GETDATE())-1
else 
DATEDIFF(yy,Birthdate, GETDATE()) end as age
from dbo.cust_age ;




SELECT 
    First_Name, 
    Last_Name, 
    Birthdate,
    CONCAT(
        DATEDIFF(year, Birthdate, GETDATE()) - CASE WHEN RIGHT(CONVERT(VARCHAR(8), GETDATE(), 112), 4) < RIGHT(CONVERT(VARCHAR(8), Birthdate, 112), 4) THEN 1 ELSE 0 END, ' years ',
        (DATEDIFF(month, Birthdate, GETDATE()) - CASE WHEN DAY(GETDATE()) < DAY(Birthdate) THEN 1 ELSE 0 END) % 12, ' months ',
        DATEDIFF(day, DATEADD(month, DATEDIFF(month, Birthdate, GETDATE()) - CASE WHEN DAY(GETDATE()) < DAY(Birthdate) THEN 1 ELSE 0 END, Birthdate), GETDATE()), ' days'
    ) AS age
FROM cust_age;