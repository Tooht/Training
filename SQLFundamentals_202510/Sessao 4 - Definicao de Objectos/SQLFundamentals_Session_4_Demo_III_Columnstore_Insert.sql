USE [Test]
GO

INSERT INTO [test].[Store_Columnstore_tbl]
    ([TXT] ,[DT_Year] ,[DT_Month] ,[DT_DAY])
SELECT TXT,DATEPART(YEAR,dt),DATEPART(MONTH,dt),DATEPART(DAY,dt)
FROM test.Store_Rowstore_Pre_tbl

INSERT INTO [test].[Store_Rowstore_tbl]
    ([TXT] ,[DT_Year] ,[DT_Month] ,[DT_DAY])
SELECT TXT,DATEPART(YEAR,dt),DATEPART(MONTH,dt),DATEPART(DAY,dt)
FROM test.Store_Rowstore_Pre_tbl

INSERT INTO [test].[Store_Columnstore_SHORT_tbl]
    ([DT_Year] ,[DT_Month] ,[DT_DAY])
SELECT DATEPART(YEAR,dt),DATEPART(MONTH,dt),DATEPART(DAY,dt)
FROM test.Store_Rowstore_Pre_tbl

INSERT INTO [test].[Store_Rowstore_SHORT_tbl]
    ([DT_Year] ,[DT_Month] ,[DT_DAY])
SELECT DATEPART(YEAR,dt),DATEPART(MONTH,dt),DATEPART(DAY,dt)
FROM test.Store_Rowstore_Pre_tbl

Go 5