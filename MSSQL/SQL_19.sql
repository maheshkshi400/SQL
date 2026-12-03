use OTHERS
Create Table BalanceTbl(
Balance int,
Dates Date
)

Insert into BalanceTbl Values(26000,'2020-01-01')
Insert into BalanceTbl Values(26000,'2020-01-02')
Insert into BalanceTbl Values(26000,'2020-01-03')
Insert into BalanceTbl Values(30000,'2020-01-04')
Insert into BalanceTbl Values(30000,'2020-01-05')
Insert into BalanceTbl Values(26000,'2020-01-06')
Insert into BalanceTbl Values(26000,'2020-01-07')
Insert into BalanceTbl Values(32000,'2020-01-08')
Insert into BalanceTbl Values(31000,'2020-01-09')


SELECT * FROM BalanceTbl;

--WRITE SQL TO DERIVE START_DATE AND END_DATE COLUMN WHEN THERE 
--IS CONTINIOUS AMOUNT IN BALNCE 

--SOLUTON BY USING LAG FUNCTION

WITH BALANCE_CTE AS 
(
        SELECT Balance,Dates,
        CASE WHEN LAG(Balance) OVER (ORDER BY Dates)=Balance THEN 0 ELSE 1 END AS TempSeq
        FROM BalanceTbl
),
SEQUENCE_CTE AS 
(
        SELECT Balance,Dates,
        SUM(TempSeq) OVER (ORDER BY Dates) AS sEQ --RUNNNG TOTAL
        FROM BALANCE_CTE
)
SELECT Balance,
MIN(Dates) AS START_DATE,
MAX(Dates) AS END_DATE 
FROM SEQUENCE_CTE
GROUP BY sEQ,Balance
ORDER BY sEQ;



--1. Continuous Balance Periods (Gaps & Islands)

WITH CTE AS (
    SELECT 
        Balance,
        Dates,
        ROW_NUMBER() OVER (ORDER BY Dates) 
        - ROW_NUMBER() OVER (PARTITION BY Balance ORDER BY Dates) AS Grp
    FROM BalanceTbl
)
SELECT 
    Balance,
    MIN(Dates) AS Start_Date,
    MAX(Dates) AS End_Date
FROM CTE
GROUP BY Balance, Grp
ORDER BY Start_Date;


--2. Day-over-Day Balance Change

SELECT 
    Dates,
    Balance,
    LAG(Balance) OVER (ORDER BY Dates) AS Prev_Balance,
    Balance - LAG(Balance) OVER (ORDER BY Dates) AS Daily_Change
FROM BalanceTbl
ORDER BY Dates;


--3. Dates When Balance Changed (Increased or Decreased)

WITH CTE AS (
    SELECT 
        Dates,
        Balance,
        LAG(Balance) OVER (ORDER BY Dates) AS Prev_Balance
    FROM BalanceTbl
)
SELECT 
    Dates,
    Balance,
    Balance - Prev_Balance AS Change_Amt,
    CASE 
        WHEN Balance > Prev_Balance THEN 'Increased'
        ELSE 'Decreased'
    END AS Status
FROM CTE
WHERE Balance <> Prev_Balance
ORDER BY Dates;


--4. Longest Consecutive Streak of the Same Balance

WITH CTE AS (
    SELECT 
        Balance,
        Dates,
        ROW_NUMBER() OVER (ORDER BY Dates) 
        - ROW_NUMBER() OVER (PARTITION BY Balance ORDER BY Dates) AS Grp
    FROM BalanceTbl
)
SELECT TOP 1
    Balance,
    MIN(Dates) AS Start_Date,
    MAX(Dates) AS End_Date,
    COUNT(*) AS Streak_Days
FROM CTE
GROUP BY Balance, Grp
ORDER BY Streak_Days DESC;

--5. Overall Summary Statistics

SELECT 
    COUNT(*) AS Total_Days,
    MIN(Balance) AS Min_Balance,
    MAX(Balance) AS Max_Balance,
    CAST(AVG(CAST(Balance AS DECIMAL(10,2))) AS DECIMAL(10,2)) AS Avg_Balance
FROM BalanceTbl;

--6. Frequency and Date Range per Distinct Balance

SELECT 
    Balance,
    COUNT(*) AS Day_Count,
    MIN(Dates) AS First_Seen,
    MAX(Dates) AS Last_Seen
FROM BalanceTbl
GROUP BY Balance
ORDER BY Day_Count DESC, Balance;

--7. 2nd Highest Distinct Balance

WITH CTE AS (
    SELECT 
        Dates,
        Balance,
        DENSE_RANK() OVER (ORDER BY Balance DESC) AS Rnk
    FROM BalanceTbl
)
SELECT Dates, Balance
FROM CTE
WHERE Rnk = 2;

--8. 3-Day Moving Average

SELECT 
    Dates,
    Balance,
    CAST(AVG(CAST(Balance AS DECIMAL(10,2))) OVER (
        ORDER BY Dates 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS DECIMAL(10,2)) AS Moving_Avg_3D
FROM BalanceTbl
ORDER BY Dates;

--9. Running Maximum Balance (Peak-to-Date)

SELECT 
    Dates,
    Balance,
    MAX(Balance) OVER (ORDER BY Dates) AS Running_Max_Balance
FROM BalanceTbl
ORDER BY Dates;

--10. Net Balance Change (First Date vs. Last Date)

WITH CTE AS (
    SELECT DISTINCT
        FIRST_VALUE(Balance) OVER (ORDER BY Dates) AS Opening_Balance,
        FIRST_VALUE(Balance) OVER (ORDER BY Dates DESC) AS Closing_Balance
    FROM BalanceTbl
)
SELECT 
    Opening_Balance,
    Closing_Balance,
    Closing_Balance - Opening_Balance AS Net_Change,
    CAST((Closing_Balance - Opening_Balance) * 100.0 / Opening_Balance AS DECIMAL(10,2)) AS Pct_Change
FROM CTE;