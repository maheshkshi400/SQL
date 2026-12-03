use MK;

CREATE TABLE dbo.Sales2 (
    OrderNumber     VARCHAR(20) NOT NULL PRIMARY KEY,
    OrderDate       DATE NOT NULL,
    ShipDate        DATE NULL,
    CustomerStateID INT NOT NULL,
    ProductID       INT NOT NULL,
    Quantity        INT NOT NULL,
    UnitPrice       DECIMAL(10, 2) NOT NULL,
    DiscountAmount  DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    PromotionCode   VARCHAR(30) NULL
);

INSERT INTO dbo.Sales2 (
    OrderNumber, 
    OrderDate, 
    ShipDate, 
    CustomerStateID, 
    ProductID, 
    Quantity, 
    UnitPrice, 
    DiscountAmount, 
    PromotionCode
)
VALUES 
('TT00017434', '2015-01-01', '2015-01-09', 14, 3,  1, 69.95,  0.00, NULL),
('TT00017445', '2015-01-02', '2015-01-04', 13, 3,  1, 69.95,  0.00, NULL),
('TT00017456', '2015-01-06', '2015-01-09', 35, 3,  1, 69.95,  0.00, NULL),
('TT00017467', '2015-01-08', '2015-01-11', 3,  3,  1, 69.95,  0.00, NULL),
('TT00017478', '2015-01-08', '2015-01-10', 5,  3,  1, 69.95,  0.00, NULL),
('TT00017489', '2015-01-09', '2015-01-12', 40, 3,  1, 69.95,  7.00, 'SALE2013-01'),
('TT00017490', '2015-01-09', '2015-01-11', 33, 3,  1, 69.95,  0.00, NULL),
('TT00017501', '2015-01-11', '2015-01-24', 23, 13, 1, 308.95, 0.00, NULL),
('TT00017512', '2015-01-11', '2015-01-13', 14, 3,  1, 69.95,  0.00, NULL),
('TT00017523', '2015-01-11', '2015-01-13', 9,  3,  1, 69.95,  0.00, NULL),
('TT00017534', '2015-01-12', '2015-01-15', 5,  3,  1, 69.95,  0.00, NULL);

SELECT * FROM dbo.Sales2

Select DATENAME(dw,OrderDate) as Day,orderdate FROM dbo.Sales2;

select OrderDate,ShipDate,DATEDIFF(dd,OrderDate,ShipDate)+1 FROM dbo.Sales2;

select OrderDate,ShipDate,
(DATEDIFF(dd,OrderDate,ShipDate)+1)
-DATEDIFF(ww,OrderDate,ShipDate)*2
-CASE WHEN DATENAME(dw,OrderDate)='Sunday' THEN 1 ELSE 0 END
-CASE WHEN DATENAME(dw,OrderDate)='Saturday' THEN 1 ELSE 0 END
FROM dbo.Sales2;
