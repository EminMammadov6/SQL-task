    Create Database Shop
    Use Shop

    CREATE TABLE Categories
    (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Name NVARCHAR(100) NOT NULL UNIQUE CHECK (LEN(TRIM(Name)) > 0)
    );

    CREATE TABLE Products

    ( Id INT IDENTITY(1,1) PRIMARY KEY,
      Name NVARCHAR(100) NOT NULL CHECK (LEN(TRIM(Name)) > 0),
      Price Decimal (10,2) NOT NULL CHECK (Price > 0),
      StockCount INT NOT NULL CHECK (StockCount >=0),
      CategoryId INT NOT NULL REFERENCES Categories(Id)
      )

      INSERT INTO Categories (Name)
      VALUES (N'Elektronika'),
       (N'Geyim'),
       (N'Kitab');
      
      SElECT * FROM Categories

      INSERT INTO Products (Name, Price, StockCount, CategoryId)
VALUES
    (N'Telefon',      1200.00, 10, 4),
    (N'Qulaqlıq',       80.00, 15, 4),
    (N'Klaviatura',     65.00,  8, 4),
    (N'Köynək',         35.00, 20, 5),
    (N'Şalvar',         60.00, 12, 5),
    (N'Gödəkçə',        95.00,  6, 5),
    (N'SQL əsasları',   25.00,  9, 6),
    (N'C# əsasları',    30.00,  7, 6);

SELECT Id, Name, Price, StockCount FROM Products;


-- 
UPDATE Products
SET Price = 1100.00
WHERE Id = 1;


UPDATE Products
SET StockCount = StockCount + 5
WHERE Id = 2;


DELETE FROM Products
WHERE Id = 3;

SELECT * FROM Products;

SELECT *
FROM Products
ORDER BY Price DESC;


SELECT *
FROM Products
WHERE Price < 100;


SELECT p.Name AS MehsulAdi,
       p.Price AS Qiymet,
       c.Name AS KateqoriyaAdi
FROM Products AS p
JOIN Categories AS c ON p.CategoryId = c.Id;


            

