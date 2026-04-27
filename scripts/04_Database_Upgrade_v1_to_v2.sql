USE AdventureWorks2019;
GO

-- === YÜKSELTME v1.0 → v2.0 ===

-- 1. Yeni bir müşteri segmentasyon tablosu ekle
CREATE TABLE Sales.CustomerSegment (
    SegmentID       INT IDENTITY(1,1) PRIMARY KEY,
    SegmentName     NVARCHAR(100) NOT NULL,
    MinPurchase     DECIMAL(18,2),
    MaxPurchase     DECIMAL(18,2),
    DiscountRate    DECIMAL(5,2),
    CreatedDate     DATETIME DEFAULT GETDATE()
);
GO

-- 2. Segment verilerini doldur
INSERT INTO Sales.CustomerSegment (SegmentName, MinPurchase, MaxPurchase, DiscountRate)
VALUES
    ('Bronze',  0,      1000,  0),
    ('Silver',  1000,   5000,  5),
    ('Gold',    5000,   20000, 10),
    ('Platinum',20000,  NULL,  15);
GO

-- 3. Mevcut tabloya yeni kolon ekle
ALTER TABLE Sales.Customer
ADD CustomerTier NVARCHAR(50) NULL;
GO

-- 4. Performance için index ekle
CREATE INDEX IX_SalesOrderHeader_OrderDate_CustomerID
ON Sales.SalesOrderHeader (OrderDate, CustomerID)
INCLUDE (TotalDue, Status);
GO

-- 5. Raporlama view'ı oluştur
CREATE VIEW Sales.vw_CustomerSalesSummary AS
SELECT
    c.CustomerID,
    p.FirstName + ' ' + p.LastName AS FullName,
    COUNT(soh.SalesOrderID)        AS TotalOrders,
    SUM(soh.TotalDue)              AS TotalSpent,
    MAX(soh.OrderDate)             AS LastOrderDate,
    CASE
        WHEN SUM(soh.TotalDue) >= 20000 THEN 'Platinum'
        WHEN SUM(soh.TotalDue) >= 5000  THEN 'Gold'
        WHEN SUM(soh.TotalDue) >= 1000  THEN 'Silver'
        ELSE 'Bronze'
    END AS CustomerTier
FROM Sales.Customer c
JOIN Person.Person p          ON c.PersonID = p.BusinessEntityID
JOIN Sales.SalesOrderHeader soh ON c.CustomerID = soh.CustomerID
GROUP BY c.CustomerID, p.FirstName, p.LastName;
GO

-- 6. Versiyon kaydını güncelle
INSERT INTO dbo.DB_VersionHistory (VersionNumber, Description, ScriptName)
VALUES ('2.0.0', 'Müşteri segmentasyon sistemi, yeni index ve view eklendi', 'Upgrade_v1_to_v2');
GO

PRINT 'v2.0 yükseltmesi tamamlandı.';