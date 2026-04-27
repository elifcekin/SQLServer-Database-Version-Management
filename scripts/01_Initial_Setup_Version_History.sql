USE AdventureWorks2019;
GO

-- Versiyon takip tablosu
CREATE TABLE dbo.DB_VersionHistory (
    VersionID       INT IDENTITY(1,1) PRIMARY KEY,
    VersionNumber   VARCHAR(20)  NOT NULL,
    Description     NVARCHAR(500),
    AppliedBy       VARCHAR(100) DEFAULT SUSER_NAME(),
    AppliedDate     DATETIME     DEFAULT GETDATE(),
    ScriptName      VARCHAR(200),
    Status          VARCHAR(50)  DEFAULT 'Applied'
);
GO

-- İlk versiyon kaydını ekle (mevcut durum = v1.0)
INSERT INTO dbo.DB_VersionHistory (VersionNumber, Description, ScriptName)
VALUES ('1.0.0', 'AdventureWorks2019 - Başlangıç sürümü', 'Initial_Baseline');
GO

SELECT * FROM dbo.DB_VersionHistory;