/****************************************************************************************************************************************\
| ███████╗ ██████╗ ██╗         ███████╗██╗   ██╗███╗   ██╗██████╗  █████╗ ███╗   ███╗███████╗███╗   ██╗████████╗ █████╗ ██╗     ███████╗ |
| ██╔════╝██╔═══██╗██║         ██╔════╝██║   ██║████╗  ██║██╔══██╗██╔══██╗████╗ ████║██╔════╝████╗  ██║╚══██╔══╝██╔══██╗██║     ██╔════╝ |
| ███████╗██║   ██║██║         █████╗  ██║   ██║██╔██╗ ██║██║  ██║███████║██╔████╔██║█████╗  ██╔██╗ ██║   ██║   ███████║██║     ███████╗ |
| ╚════██║██║▄▄ ██║██║         ██╔══╝  ██║   ██║██║╚██╗██║██║  ██║██╔══██║██║╚██╔╝██║██╔══╝  ██║╚██╗██║   ██║   ██╔══██║██║     ╚════██║ |
| ███████║╚██████╔╝███████╗    ██║     ╚██████╔╝██║ ╚████║██████╔╝██║  ██║██║ ╚═╝ ██║███████╗██║ ╚████║   ██║   ██║  ██║███████╗███████║ |
| ╚══════╝ ╚══▀▀═╝ ╚══════╝    ╚═╝      ╚═════╝ ╚═╝  ╚═══╝╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝ |
|                                                                                                                                        |
|    Formação   : SQL Fundamentals 2025                                              													 |
|    Sessão     : 1																														 |
|    Título     : Historia e Conceitos																									 |
|    DemoFile   : 1																														 |
|    Descrição  : Scripts para demosntrar Diferenças de tamanhaos de tipos de dados														 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Este script cobre a utilizacao de 5 tipos de dados para armazenar numeros, 													 |
|			desta forma podemos demosntrar o seu impacto na performance																	 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      


SET STATISTICS IO ON

/******************************\
|  ░░ Detalhes das Tabelas ░░  |
\******************************/
SELECT
s.Name AS SchemaName,
t.Name AS TableName,
p.rows AS RowCounts,
CAST(ROUND((SUM(a.used_pages) / 128.00), 2) AS NUMERIC(36, 2)) AS Used_MB,
CAST(ROUND((SUM(a.total_pages) - SUM(a.used_pages)) / 128.00, 2) AS NUMERIC(36, 2)) AS Unused_MB,
CAST(ROUND((SUM(a.total_pages) / 128.00), 2) AS NUMERIC(36, 2)) AS Total_MB
FROM sys.tables t
INNER JOIN sys.indexes i ON t.OBJECT_ID = i.object_id
INNER JOIN sys.partitions p ON i.object_id = p.OBJECT_ID AND i.index_id = p.index_id
INNER JOIN sys.allocation_units a ON p.partition_id = a.container_id
INNER JOIN sys.schemas s ON t.schema_id = s.schema_id
WHERE s.name='test'
And  t.name like 'Number%'
GROUP BY t.Name, s.Name, p.Rows
ORDER BY s.Name, t.Name




/*************************************\
|  ░░ Selectionar 10.000 registos ░░  |
\*************************************/
SELECT TOP (10000) * FROM test.NumberSmallInt
SELECT TOP (10000) * FROM test.NumberInt
SELECT TOP (10000) * FROM test.NumberBigInt
SELECT TOP (10000) * FROM test.NumberVarchar10
SELECT TOP (10000) * FROM test.NumberVarcharMax

/*****************************************\
|  ░░ Selectionar 10.000.000 registos ░░  |
\*****************************************/
--00:02:00 -- 00:05:40 --SELECT TOP (10000000) * FROM test.NumberSmallInt   
SELECT TOP (10000000) * FROM test.NumberInt		   
SELECT TOP (10000000) * FROM test.NumberBigInt	   
SELECT TOP (10000000) * FROM test.NumberVarchar10  
SELECT TOP (10000000) * FROM test.NumberVarcharMax 



/***********************************************\
|  ░░ Selectionar 10.000 registos filtrados ░░  |
\***********************************************/
--00:00:30 --
SELECT TOP (10000) * FROM test.NumberSmallInt   WHERE Number Between 10 and 100
SELECT TOP (10000) * FROM test.NumberInt		WHERE Number Between 10 and 100   
SELECT TOP (10000) * FROM test.NumberBigInt	   	WHERE Number Between 10 and 100
SELECT TOP (10000) * FROM test.NumberVarchar10  WHERE Number Between 10 and 100
SELECT TOP (10000) * FROM test.NumberVarcharMax WHERE Number Between 10 and 100