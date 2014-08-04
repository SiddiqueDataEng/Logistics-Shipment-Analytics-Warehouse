/*
 * Logistics Shipment Analytics Warehouse
 * Project #47 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSIS
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'LogisticsDW')
BEGIN
    ALTER DATABASE LogisticsDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE LogisticsDW;
END
GO

CREATE DATABASE LogisticsDW
ON PRIMARY
(
    NAME = 'LogisticsDW_Data',
    FILENAME = 'C:\SQLData\LogisticsDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'LogisticsDW_Log',
    FILENAME = 'C:\SQLData\LogisticsDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE LogisticsDW SET RECOVERY SIMPLE;
ALTER DATABASE LogisticsDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE LogisticsDW;
GO

PRINT 'Database LogisticsDW created successfully';
PRINT 'Project: Logistics Shipment Analytics Warehouse';
PRINT 'Description: Delivery times and exceptions tracking';
GO
