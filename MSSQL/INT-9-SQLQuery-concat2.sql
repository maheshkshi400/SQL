
create table EMPLOYEE2(employeeId int,Name varchar(30));

TRUNCATE TABLE EMPLOYEE2;

DROP TABLE IF EXISTS EMPLOYEE2;

insert into EMPLOYEE2 values(1,'adnan salim shaikh')
insert into EMPLOYEE2 values(2,'sangita bijave')
insert into EMPLOYEE2 values(3,'anand prakut sagar')
insert into EMPLOYEE2 values(4,'kritika')
insert into EMPLOYEE2 values(5,'prachi madhav inamdar')
insert into EMPLOYEE2 values(6,'kalpana barmukh')
insert into EMPLOYEE2 values(7,'sitara')

SELECT * FROM EMPLOYEE2;


WITH CTE_CLEAN AS
(
    SELECT
        employeeId,
        LTRIM(RTRIM(Name)) AS Name
    FROM EMPLOYEE2
),
CTE_SPACE AS
(
    SELECT
        employeeId,
        Name,
        LEN(Name) - LEN(REPLACE(Name, ' ', '')) AS no_of_spaces,
        CHARINDEX(' ', Name) AS first_space,
        CHARINDEX(' ', Name, CHARINDEX(' ', Name) + 1) AS second_space
    FROM CTE_CLEAN
)

SELECT
    employeeId,
    Name AS Full_Name,

    -- First Name
    CASE
        WHEN no_of_spaces = 0 THEN Name
        ELSE SUBSTRING(Name, 1, first_space - 1)
    END AS First_Name,

    -- Middle Name
    CASE
        WHEN no_of_spaces <= 1 THEN NULL
        ELSE SUBSTRING(
            Name,
            first_space + 1,
            second_space - first_space - 1
        )
    END AS Middle_Name,

    -- Last Name
    CASE
        WHEN no_of_spaces = 0 THEN NULL
        WHEN no_of_spaces = 1 THEN
            SUBSTRING(Name, first_space + 1, LEN(Name))
        ELSE
            SUBSTRING(Name, second_space + 1, LEN(Name))
    END AS Last_Name

FROM CTE_SPACE;