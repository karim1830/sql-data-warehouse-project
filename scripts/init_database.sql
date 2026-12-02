
/*
===============================================================================
Database Setup: DataWarehouse
===============================================================================
Description:
    Initializes the DataWarehouse database and creates the required schemas
    for the data warehouse architecture.

    The database is recreated if it already exists to ensure a clean setup.

Schemas Created:
    - bronze: Stores raw data loaded from source systems.
    - silver: Stores cleaned and transformed data.
    - gold: Stores business-ready data for analytics and reporting.

Important:
    This script permanently deletes the existing DataWarehouse database
    and all its contents before creating a new one.
    Make sure to back up any important data before execution.
===============================================================================
*/

USE master;
GO

-- Check whether the database already exists and recreate it
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Initialize the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

-- Switch to the newly created database
USE DataWarehouse;
GO

-- Create the Bronze layer schema for raw data
CREATE SCHEMA bronze;
GO

-- Create the Silver layer schema for cleaned and transformed data
CREATE SCHEMA silver;
GO

-- Create the Gold layer schema for analytical data
CREATE SCHEMA gold;
GO
