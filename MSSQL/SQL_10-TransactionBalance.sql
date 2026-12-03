use OTHERS

Create Table Transaction_Table
(
AccountNumber int,
TransactionTime DateTime,
TransactionID int,
Balance int
)


Insert into Transaction_Table Values (550,'2020-05-12 05:29:44.120' ,1001,2000)
Insert into Transaction_Table Values (550,'2020-05-15 10:29:25.630' ,1002,8000)
Insert into Transaction_Table Values (460,'2020-03-15 11:29:23.620' ,1003,9000)
Insert into Transaction_Table Values (460,'2020-04-30 11:29:57.320' ,1004,7000)
Insert into Transaction_Table Values (460,'2020-04-30 12:32:44.233' ,1005,5000)
Insert into Transaction_Table Values (640,'2020-02-18 06:29:34.420' ,1006,5000)
Insert into Transaction_Table Values (640,'2020-02-18 06:29:37.120' ,1007,9000)


SELECT * FROM Transaction_Table



--write an sql query to get most recent/latest balance  and transactionID for each Account number

--USING JOINS

SELECT A.AccountNumber, A.TransactionID, A.Balance, B.TransactionTime 
FROM Transaction_Table A
INNER JOIN (
    SELECT AccountNumber, MAX(TransactionTime) AS TransactionTime 
    FROM Transaction_Table 
    GROUP BY AccountNumber
) B
ON A.AccountNumber = B.AccountNumber AND A.TransactionTime = B.TransactionTime;


--BY USING CTE

WITH
    CTE_Tran
    AS
    (
        SELECT AccountNumber, TransactionID, Balance, TransactionTime
        FROM Transaction_Table
    ),
    CTE_MaxTran
    AS
    (
        SELECT AccountNumber, MAX(TransactionTime) AS MaxTransactionTime
        FROM Transaction_Table
        GROUP BY AccountNumber
    )
SELECT A.AccountNumber, A.TransactionID, A.Balance, B.MaxTransactionTime AS TransactionTime
FROM CTE_Tran A
    INNER JOIN CTE_MaxTran B ON A.AccountNumber = B.AccountNumber AND A.TransactionTime = B.MaxTransactionTime;


--by using subquery and IN operator

SELECT
    A.AccountNumber,
    A.TransactionID,
    A.Balance,
    A.TransactionTime
FROM
    Transaction_Table  A
WHERE 
    TransactionTime IN (
        SELECT
    MAX(TransactionTime) AS MaxTran
FROM
    Transaction_Table B
GROUP BY 
            AccountNumber
    );



--Balance Change Between Consecutive Transactions

SELECT 
    AccountNumber,
    TransactionID,
    TransactionTime,
    Balance,
    Balance - LAG(Balance) OVER (PARTITION BY AccountNumber ORDER BY TransactionTime) AS BalanceChange
FROM Transaction_Table
ORDER BY AccountNumber, TransactionTime;



--Account Summary (Total Transactions, Min, and Max Balance)

SELECT 
    AccountNumber,
    COUNT(TransactionID) AS TotalTransactions,
    MIN(Balance) AS MinBalance,
    MAX(Balance) AS MaxBalance
FROM Transaction_Table
GROUP BY AccountNumber
ORDER BY AccountNumber;


--Accounts with Multiple Transactions on the Same Day

SELECT 
    AccountNumber,
    CAST(TransactionTime AS DATE) AS TransactionDate,
    COUNT(*) AS TransactionCount
FROM Transaction_Table
GROUP BY AccountNumber, CAST(TransactionTime AS DATE)
HAVING COUNT(*) > 1
ORDER BY AccountNumber;


--Net Balance Change (First vs. Last Transaction per Account)

WITH FirstLast AS (
    SELECT 
        AccountNumber,
        FIRST_VALUE(Balance) OVER (PARTITION BY AccountNumber ORDER BY TransactionTime ASC) AS FirstBalance,
        FIRST_VALUE(Balance) OVER (PARTITION BY AccountNumber ORDER BY TransactionTime DESC) AS LastBalance
    FROM Transaction_Table
)
SELECT DISTINCT
    AccountNumber,
    FirstBalance,
    LastBalance,
    LastBalance - FirstBalance AS NetChange
FROM FirstLast
ORDER BY AccountNumber;