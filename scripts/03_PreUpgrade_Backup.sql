BACKUP DATABASE AdventureWorks2019
TO DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\Backup\AdventureWorks2019.bak'
WITH FORMAT,
     NAME = 'AdventureWorks2019 - v1.0 Yükseltme Öncesi Yedek',
     STATS = 10;
GO

PRINT 'Yedek başarıyla alındı.';