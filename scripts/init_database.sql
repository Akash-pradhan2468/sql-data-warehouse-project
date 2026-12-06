/*
================================================================================
                    DATA WAREHOUSE DATABASE INITIALIZATION
================================================================================

PURPOSE:
    Initialize the DataWarehouse database and create the Bronze, Silver,
    and Gold schemas based on the Medallion Architecture.

WARNING:
    ⚠️  DESTRUCTIVE OPERATION – EXECUTE WITH CAUTION!

    - This script DROPS the existing DataWarehouse database before
      creating a fresh one.
    - Running this script multiple times will DELETE THE ENTIRE
      EXISTING DATASET, including all databases objects and stored data.
    - All previously loaded data, tables, views, and other objects
      will be permanently lost unless backed up.
    - Always ensure that a backup is available before execution.

================================================================================
*/

USE master;
GO
--Drop and re create the DataWarehouse
IF EXISTS (SELECT 1 FROM sys.databases WHERE name= 'DataWarehouse')
BEGIN
	ALERT DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

--Create the database

CREATE DATABASE DataWarehouse;
GO
USE DataWarehouse;
GO

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
