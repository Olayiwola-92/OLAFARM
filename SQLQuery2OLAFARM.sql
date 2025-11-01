-- CREATE A DATABASE FOR AN IMAGINARY AGRIC FARM AND GIVE IT A NAME

DROP  TABLE IF EXISTS Olafarm;
CREATE TABLE Olafarm (
farmID INT PRIMARY KEY,
CropType VARCHAR (100) NOT NULL,
Quantity DECIMAL(10,3) NOT NULL,
UnitPrice DECIMAL(10,3) NOT NULL,
TotalValue DECIMAL(15,3) NOT NULL,
HarvestSeason VARCHAR(20),
LivestockType VARCHAR(100),
ProductionStatus VARCHAR(100),
);


                                 -- QUESTION 2  ----CREATE A TABLE FOR IT's PRODUCTS.

DROP TABLE IF EXISTS OlafarmProducts;
CREATE TABLE OlafarmProducts (
ProductID  INT PRIMARY KEY,
ProductName VARCHAR (100) NOT NULL,
ProductType VARCHAR(50) NOT NULL,
UnitPrice DECIMAL (10,3) NOT NULL,
QuantityAvailable INT NOT NULL,
ProductionFrequency VARCHAR(25) NOT NULL,
Shelvelife VARCHAR(15) NOT NULL,
SalesStatus VARCHAR(20)
);
SELECT*
FROM OlafarmProducts

DROP TABLE IF EXISTS OlafarmOrders;
CREATE TABLE OlafarmOrders (
OrderID INT PRIMARY KEY,
ProductID INT NOT NULL,
CustomerName VARCHAR(100) NOT NULL,
QuantityOrdered INT NOT NULL,
Unitprice DECIMAL (10,3) NOT NULL,
TotalCost DECIMAL (16,3) NOT NULL,
OrderStatus VARCHAR(30),
Paymentmethod VARCHAR(50)
PaymentStatus VARCHAR(30) FOREIGN KEY (OrderID) REFERENCES OlafarmOrders(OrderID)
);

CREATE TABLE OlafarmOrders (
OrderID INT PRIMARY KEY,
ProductID INT NOT NULL,
CustomerName VARCHAR(100) NOT NULL,
QuantityOrdered INT NOT NULL,
Unitprice DECIMAL  (10,3) NOT NULL,
TotalCost DECIMAL  (16,3) NOT NULL,
OrderStatus VARCHAR(30),
Paymentmethod VARCHAR(50),
PaymentStatus VARCHAR(30),
);

SELECT *
FROM Olafarm
SELECT *
FROM OlafarmProducts
SELECT *
FROM OlafarmOrders

                       --ASSIGNMENT 2             -- POPULATE THE OLAFARMORDER WITH AT LEAST 7 ITEMS.

INSERT INTO OlafarmOrders(OrderID,ProductID,CustomerName,QuantityOrdered,Unitprice,TotalCost,OrderStatus,Paymentmethod,PaymentStatus)
VALUES
(3,1, 'Femi Kuti',65,2.30,164.40, 'Pending','Online payment','Pending'),
(4,1, 'Kate fit', 142,0.70,120.00, 'shipped','Credit Card', 'Paid'),
(5,4, 'Dave' 'Ben',60,1.30,70.00,  'Delivered','Cash','paid'),
(6,5, 'Fatai''Adio',50,2.00,80.00, 'Pending', 'Online payment','paid'),
(7,4, 'Sola' 'Yomi',100,3.00,100.00,'Shipped' 'Credit Card','paid'),
(8,2),'Kunle' 'kola',76,2.50,200.00,'Delivered', 'Cash','Paid'),
(9,2),'layo'  'Raji',186,1.56,300.00,'Pending','Online payment','Pending');

SELECT *
FROM OlafarmOrders


                                    ---ASSIGNMENT2     -- POPULATE THE OLAFARMPRODUCT WITH AT LEAST 7 

INSERT INTO OlafarmProducts(ProductID,ProductName,ProductType,UnitPrice,QuantityAvailable,ProductionFrequency,Shelvelife,SalesStatus)
VALUES
    (3,'Bellpeppers','Crop', 2.0,'500','25-07-2025','Available'),
    (4,'Cow-Tail','Livestock',5.00,200,'25-07-2025','27-07-2025,'Available'),
    (5,'Cow-Milk','Livestock',6.00, 500,'29-09-2025', '28-09-2025','Available'),
    (6,'Yoghout','Diary','3.00','300','30-08-2025''10-09-2025','Available'),
    (7,'Pig Breast', 'LiveStock',7.00,600,'23-07-2025','27-09-2025','Available'),
    (8,'Goat leg','Livestock',200,20,'30-08-2025,'30-09-2025', 'Available'),
    (9 'Goat Tongue', 'Livertock', 150,30, '30-08-2025','28-08-2025', 'Available');


        ----ASSIGNMENT 2            ----POPULATE THE OLAFARM WITH AT LEAST 7 ITEMS.


INSERT INTO Olafarm(FarmID, CropType, UnitPrice, TotalValue, HarvestSeason, LiveStockType, ProductionStatus)
VALUES
(3, 'Corn',3000, 2.1, 6012, 'Summer' 'Goat', 'Finish'),
(4, 'Melon', 70, 4.5, 6000, 'Rainnyseason', 'Cow', 'Available'),
(5, 'Cassava', 7003, 5.7, 25000, 'Chicken', 'Started'),
(6, 'Beans', 18, 20.7, 80000, 'Summer', 'Dogs', 'Available'),
(7, 'Rice', 31, 40.1,81000, 'Summer' 'Dogs', 'Available'),
(8, 'Groundnut', 60000, 2.0, 50000, 3.0, 5000, 'Rainyseason', 'Turkey', 'In progress'),
(9, 'Pawpaw', 300,3.4, 45, 'Rainyseason', 'Bull', 'Available');

SELECT *
FROM Olafarm
SELECT *
FROM OlafarmProducts
SELECT *
FROM OlafarmOrders


                                 ---WRITE A CASE STATEMENT REFERENCING ANY TABLE


  SELECT
       ProductID,
       UnitPrice,
       CASE
            WHEN UnitPrice > 10 THEN 'High priced'
            WHEN UnitPrice BETWEEN 5 AND 8 THEN 'Moderately priced'
            ELSE 'Low priced'
         END AS Price_Category
    FROM Olafarmproducts





                                                                        --- JOIN ANY TABLES
 SELECT *
 FROM OlafarmProducts AS OFP
 INNER JOIN OlaFarmOrders AS OFO
 ON OFO.ProductID = OFO.ProductID

 SELECT *
 FROM Olafarm
 SELECT *
 FROM OlaFarmProducts
 SELECT *
 FROM OlafarmOrders
