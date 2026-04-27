USE AdventureWorks2019;
GO

-- === GERİ DÖNÜŞ SCRIPTI v2.0 → v1.0 ===

-- 1. View'ı kaldır
IF OBJECT_ID('Sales.vw_CustomerSalesSummary', 'V') IS NOT NULL
    DROP VIEW Sales.vw_CustomerSalesSummary;
GO

-- 2. Index'i kaldır
IF EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'IX_SalesOrderHeader_OrderDate_CustomerID')
    DROP INDEX IX_SalesOrderHeader_OrderDate_CustomerID
    ON Sales.SalesOrderHeader;
GO

-- 3. Eklenen kolonu kaldır
IF EXISTS (
    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'Customer' AND COLUMN_NAME = 'CustomerTier'
)
    ALTER TABLE Sales.Customer DROP COLUMN CustomerTier;
GO

-- 4. Yeni tabloyu kaldır
IF OBJECT_ID('Sales.CustomerSegment', 'U') IS NOT NULL
    DROP TABLE Sales.CustomerSegment;
GO

-- 5. Versiyon kaydı ekle
INSERT INTO dbo.DB_VersionHistory (VersionNumber, Description, ScriptName, Status)
VALUES ('1.0.0', 'v2.0 geri alındı, v1.0 a dönüldü', 'Rollback_v2_to_v1', 'Rollback');
GO

PRINT 'Geri dönüş tamamlandı. Sistem v1.0 durumunda.';

-- Geri dönüş doğrulama
SELECT * FROM dbo.DB_VersionHistory ORDER BY AppliedDate DESC;