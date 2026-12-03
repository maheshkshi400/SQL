USE JOINS

Create Table Sales_Table(
Sales_Date Date,
Sales_Amount Bigint,
Currency Varchar(10)
)

INSERT INTO Sales_Table Values ('2020-01-01',500,'INR');
INSERT INTO Sales_Table Values ('2020-01-01',100,'GBP');
INSERT INTO Sales_Table Values ('2020-01-02',1000,'INR');
INSERT INTO Sales_Table Values ('2020-01-02',500,'GBP');
INSERT INTO Sales_Table Values ('2020-01-03',500,'INR');
INSERT INTO Sales_Table Values ('2020-01-17',200,'GBP');

CREATE TABLE [dbo].[ExchangeRate_Table](
 [Source_Currency] [varchar](10) ,
 [Target_Currency] [varchar](10),
 [Exchange_Rate] [float] ,
 [Effective_Start_Date] [date] 
) 

INSERT [dbo].[ExchangeRate_Table] VALUES ('INR','USD', 0.014,'2019-12-31')
INSERT [dbo].[ExchangeRate_Table] VALUES ('INR','USD', 0.015,'2020-01-02')
INSERT [dbo].[ExchangeRate_Table] VALUES ('GBP','USD', 1.32, '2019-12-20')
INSERT [dbo].[ExchangeRate_Table] VALUES ('GBP','USD', 1.3, '2020-01-01' )
INSERT [dbo].[ExchangeRate_Table] VALUES ('GBP','USD', 1.35, '2020-01-16')


SELECT * FROM Sales_Table;
SELECT * FROM ExchangeRate_Table;


--WRITE SQL TO GET TOTAL SALES AMOUNT  IN USD FOR EACH SALES DATE.

SELECT Sales_Date,SUM(Sales_Amount * Exchange_Rate) AS [TOTAL_SALES_AMTIN_USD]
FROM
(
(SELECT * FROM Sales_Table) A
INNER JOIN
(SELECT Source_Currency,Exchange_Rate,Effective_Start_Date,

ISNULL(LEAD(DATEADD(DAY,-1,Effective_Start_Date)) OVER 
(PARTITION BY Source_Currency ORDER BY Source_Currency),'9999-12-31') AS EFFECTIVE_END_DATE
FROM ExchangeRate_Table) B
ON A.Currency = B.Source_Currency AND A.Sales_Date BETWEEN B.Effective_Start_Date AND B.EFFECTIVE_END_DATE
) GROUP BY Sales_Date;



--1. Convert Each Sale to USD Using the Effective Exchange Rate (Using LEAD)

WITH Rate_Ranges AS (
    SELECT 
        Source_Currency,
        Target_Currency,
        Exchange_Rate,
        Effective_Start_Date,
        ISNULL(
            DATEADD(DAY, -1, LEAD(Effective_Start_Date) OVER (
                PARTITION BY Source_Currency ORDER BY Effective_Start_Date
            )),
            '9999-12-31'
        ) AS Effective_End_Date
    FROM ExchangeRate_Table
)
SELECT 
    s.Sales_Date,
    s.Currency,
    s.Sales_Amount,
    r.Exchange_Rate,
    CAST(s.Sales_Amount * r.Exchange_Rate AS DECIMAL(10,2)) AS Sales_USD
FROM Sales_Table s
JOIN Rate_Ranges r
    ON s.Currency = r.Source_Currency
   AND s.Sales_Date BETWEEN r.Effective_Start_Date AND r.Effective_End_Date
ORDER BY s.Sales_Date, s.Currency;

--2. Total Daily Sales in USD (Using OUTER APPLY)

SELECT 
    s.Sales_Date,
    CAST(SUM(s.Sales_Amount * r.Exchange_Rate) AS DECIMAL(10,2)) AS Total_Sales_USD
FROM Sales_Table s
OUTER APPLY (
    SELECT TOP 1 Exchange_Rate
    FROM ExchangeRate_Table e
    WHERE e.Source_Currency = s.Currency
      AND e.Effective_Start_Date <= s.Sales_Date
    ORDER BY e.Effective_Start_Date DESC
) r
GROUP BY s.Sales_Date
ORDER BY s.Sales_Date;

--3. Total Sales and Share (%) by Currency in USD

WITH Converted AS (
    SELECT 
        s.Currency,
        s.Sales_Amount,
        s.Sales_Amount * r.Exchange_Rate AS Sales_USD
    FROM Sales_Table s
    CROSS APPLY (
        SELECT TOP 1 Exchange_Rate
        FROM ExchangeRate_Table e
        WHERE e.Source_Currency = s.Currency
          AND e.Effective_Start_Date <= s.Sales_Date
        ORDER BY e.Effective_Start_Date DESC
    ) r
)
SELECT 
    Currency,
    SUM(Sales_Amount) AS Total_Local_Amount,
    CAST(SUM(Sales_USD) AS DECIMAL(10,2)) AS Total_USD,
    CAST(SUM(Sales_USD) * 100.0 / SUM(SUM(Sales_USD)) OVER () AS DECIMAL(5,2)) AS Pct_Share_USD
FROM Converted
GROUP BY Currency
ORDER BY Total_USD DESC;

