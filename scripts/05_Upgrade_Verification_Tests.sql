USE AdventureWorks2019;
GO

-- TEST 1: Yeni tablo var mı?
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'CustomerSegment';

-- TEST 2: Yeni kolon var mı?
SELECT COLUMN_NAME, DATA_TYPE FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Customer' AND COLUMN_NAME = 'CustomerTier';

-- TEST 3: Index var mı?
SELECT name, type_desc FROM sys.indexes
WHERE name = 'IX_SalesOrderHeader_OrderDate_CustomerID';

-- TEST 4: View çalışıyor mu?
SELECT TOP 10 * FROM Sales.vw_CustomerSalesSummary
ORDER BY TotalSpent DESC;

-- TEST 5: Versiyon geçmişi doğru mu?
SELECT * FROM dbo.DB_VersionHistory;

-- TEST 6: Segment tablosu dolu mu?
SELECT * FROM Sales.CustomerSegment;