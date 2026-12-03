use MK;

-- 1. Create the table
CREATE TABLE BikeProducts (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    ModelName VARCHAR(100) NOT NULL
);

-- 2. Insert the extracted data
INSERT INTO BikeProducts (ModelName) VALUES 
('All-Purpose Bike Stand'),
('Bike Wash'),
('Cable Lock'),
('Chain'),
('Classic Vest'),
('Cycling Cap'),
('Fender Set - Mountain'),
('Front Brakes'),
('Front Derailleur'),
('Full-Finger Gloves'),
('Half-Finger Gloves');

-- 3. Verify the data
SELECT * FROM BikeProducts;

SELECT DISTINCT ModelName 
FROM BikeProducts 
WHERE ModelName IS NOT NULL 
  AND ModelName LIKE '%[^a-z0-9()/-]%';