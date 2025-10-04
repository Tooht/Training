/********************************************/
/* HEADER */
/********************************************/
/*
DELETE FROM school.Alunos_tbl
DBCC CHECKIDENT ('school.Alunos_tbl', RESEED, 0);
*/


SELECT *
	FROM school.Alunos_tbl
SELECT *
	FROM school.Alunos_PreInscricoes_tbl

SELECT *
	FROM school.Cidades_tbl


SELECT COLUMN_NAME,*
   FROM INFORMATION_SCHEMA.COLUMNS
   WHERE TABLE_NAME IN ( N'Alunos_tbl',N'Alunos_PreInscricoes_tbl')





/**************\
|Insert Simples|
\**************/
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2000-02-10', 2, '2025-09-25 09:33:00.000')

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK







/**********************************\
|Insert Simples Conversao Implicita|
\**********************************/
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Carlos Convertido', '2000-02-10 03:25:00', '2', '2025-09-25')

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK

----------------EXEMPLO------------------------------
SELECT GETDATE() as Step1
GO

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2000-02-10', 2, '2025-09-25 09:33:00.000')
ROLLBACK
GO 200

SELECT GETDATE() as Step2
GO

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2000-02-10 03:25:00', '2', '2025-09-25')
ROLLBACK
GO 200
	
SELECT GETDATE() as Step3
GO








/**************************\
|Insert Simples com Formula|
\**************************/
SELECT DATEADD(DAY,-1,GETDATE()) AS ONTEM

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2000-02-10', 2, DATEADD(DAY,-1,GETDATE()))

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK










/******************************\
|Insert Simples Valores default|
\******************************/
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID)
	VALUES
		('Ricardo Sarafim', '2000-07-23', 1)

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK







/**********************\
|Insert Varios registos|
\**********************/
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID)
	VALUES
		('Matilde Patot', '2001-01-03', 1),
		('Tiago Silva', '2000-03-12', 1),
		('carolina Saraiva', '2002-07-09', 1),
		('Joao Pedrosa', '2000-08-02', 1)

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK







/****************\
|Insert SUB Query|
\****************/
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID)
		(Select Nome, DataNascimento, Cidade_ID
			FROM school.Alunos_PreInscricoes_tbl
			WHERE DataPagamento is not null)

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK







/********************\
|Insert GET ROW COUNT|
\********************/
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID)
		(Select Nome, DataNascimento, Cidade_ID
			FROM school.Alunos_PreInscricoes_tbl
			WHERE DataPagamento is null)

	SELECT @@ROWCOUNT as RegistosInseridos

	SELECT *
		FROM school.Alunos_tbl

	SELECT @@ROWCOUNT as RegistosListados
ROLLBACK










-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
---------------------------    ISSUES    ------------------------------------------
-----------------------------------------------------------------------------------


/*********\
|Insert ID|
\*********/
--ERROR--
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(ID,Nome, DataNascimento, Cidade_ID)
	VALUES
		(101,'Pedro Alves', '2000-02-10', 2, '2025-09-25 09:33:00.000')

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK

-------------------------------------------------------------
--FIX--
BEGIN TRAN
	SET IDENTITY_INSERT [school].[Alunos_tbl] ON

	INSERT INTO [school].[Alunos_tbl]
		(ID,Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		(101,'Rui Rodrigues', '2000-01-10', 2, '2025-09-25 09:33:00.000')

	SET IDENTITY_INSERT [school].[Alunos_tbl] OFF

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK

-------------------------------------------------------------
--Check IDENTITY_Insert--
CREATE TABLE #test (Id INT NOT NULL IDENTITY(1,1));
DECLARE @TableName nvarchar(4000);
BEGIN TRY
    SET IDENTITY_INSERT #test ON;
    PRINT 'Identity_Insert is not turned on.';
END TRY
BEGIN CATCH
    SET @TableName = SUBSTRING(ERROR_MESSAGE(),42,9999);
    SET @TableName = SUBSTRING(@TableName,1,CHARINDEX('''',@TableName)-1);
    PRINT @TableName;
END CATCH
DROP TABLE #test;





/****************\
|Insert Long Name|
\****************/
--ERROR--
INSERT INTO [school].[Alunos_tbl]
	(Nome, DataNascimento, Cidade_ID, DataMatricula)
VALUES
	('Joao Sabugo da Silva Reis Passados de Almeida e Silva de Sao Kajo de Tinoco', '2000-02-10', 2, '2025-09-25 09:33:00.000')

SELECT *
	FROM school.Alunos_tbl








/****************\
|Insert Wrong Type|
\****************/
--ERROR--
INSERT INTO [school].[Alunos_tbl]
	(Nome, DataNascimento, Cidade_ID, DataMatricula)
VALUES
	('Silva Reis Passados', '2000-23-22', 2, '2025-09-25 09:33:00.000')

SELECT *
	FROM school.Alunos_tbl

------------------------
--ERROR--
INSERT INTO [school].[Alunos_tbl]
	(Nome, DataNascimento, Cidade_ID, DataMatricula)
VALUES
	('Silva Reis Passados', '2000-23-10', 'A', '2025-09-25 09:33:00.000')

SELECT *
	FROM school.Alunos_tbl

--------------------------------
--OK--
INSERT INTO [school].[Alunos_tbl]
	(Nome, DataNascimento, Cidade_ID, DataMatricula)
VALUES
	('Silva Reis Passados', '2000-23-10', '2', '2025-09-25 09:33:00.000')

SELECT *
	FROM school.Alunos_tbl








/***************\
|List all fields|
\***************/

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
	VALUES
		('Duarte Alemao', '2000-11-22', 3, GETDATE())

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK

--ADD new field

ALTER TABLE [school].[Alunos_tbl]
ADD ColunaInutil BIT 

SELECT *
	FROM school.Alunos_tbl

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
	VALUES
		('Duarte Alemao', '2000-11-22', 3, GETDATE())

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK


ALTER TABLE [school].[Alunos_tbl]
DROP COLUMN ColunaInutil 








/**********\
|Constrains|
\**********/

--Data Nascimento < NOW - 10anos
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2025-02-10', 2, '2025-09-25 09:33:00.000')

	SELECT *
		 FROM [school].[Alunos_tbl]
ROLLBACK

--Nomes duplicados
BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2000-02-10', 2, '2025-09-25 09:33:00.000')
	
	INSERT INTO [school].[Alunos_tbl]
		(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
		('Pedro Alves', '2000-02-10', 3, '2025-09-25 09:33:00.000')
	
	SELECT *
		 FROM [school].[Alunos_tbl]
ROLLBACK