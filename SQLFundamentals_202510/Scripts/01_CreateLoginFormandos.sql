-- =============================================================================================================================
-- Create SQL Login template for Azure SQL Database, Azure Synapse Analytics Database, and Azure Synapse SQL Analytics on-demand
-- =============================================================================================================================
/*ToohtPa55w0rd.00*/
Use master
GO

CREATE LOGIN formando
	WITH PASSWORD = 'sql.2025'
GO

CREATE USER formando FROM LOGIN formando;
GO


USE SQLFundamentals_db
GO

CREATE USER formando FROM LOGIN formando;


ALTER ROLE db_owner ADD MEMBER formando;

-- =========================================================================================================================================
-- Create Microsoft Entra Login template for Azure SQL Database, Azure Synapse Analytics Database, and Azure Synapse SQL Analytics on-demand
-- =========================================================================================================================================

-- CREATE LOGIN <Microsoft Entra Principal, sysname, login_name> FROM EXTERNAL PROVIDER