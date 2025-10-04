/********************************************/
/* HEADER */
/********************************************/


SELECT *
FROM school.Alunos_tbl


/*
DELETE FROM school.Alunos_tbl
GO
DBCC CHECKIDENT ('school.Alunos_tbl', RESEED, 0);
GO
SET IDENTITY_INSERT [school].[Alunos_tbl] ON 
GO
INSERT [school].[Alunos_tbl] 
	([ID], [Nome], [DataNascimento], [Cidade_ID], [DataMatricula]) 
VALUES 
	(1, N'Pedro Alves', CAST(N'2000-02-10' AS Date), 2, CAST(N'2025-09-25T09:33:00.000' AS DateTime)),
	(2, N'Carlos Convertido', CAST(N'2000-02-10' AS Date), 2, CAST(N'2025-09-25T00:00:00.000' AS DateTime)),
	(4, N'Pedro Ribeiro', CAST(N'2000-02-10' AS Date), 2, CAST(N'2025-08-09T21:23:08.837' AS DateTime)),
	(5, N'Ricardo Sarafim', CAST(N'2000-07-23' AS Date), 1, CAST(N'2025-08-10T21:23:21.303' AS DateTime)),
	(6, N'Matilde Patot', CAST(N'2001-01-03' AS Date), 1, CAST(N'2025-08-10T21:23:30.760' AS DateTime)),
	(7, N'Tiago Silva', CAST(N'2000-03-12' AS Date), 6, CAST(N'2025-08-10T21:23:30.760' AS DateTime)),
	(8, N'carolina Saraiva', CAST(N'2002-07-09' AS Date), 1, CAST(N'2025-08-10T21:23:30.760' AS DateTime)),
	(9, N'Joao Pedrosa', CAST(N'2000-08-02' AS Date), 1, CAST(N'2025-08-10T21:23:30.760' AS DateTime)),
	(10, N'Carla Amarante', CAST(N'2001-04-09' AS Date), 3, CAST(N'2025-08-10T21:23:38.060' AS DateTime)),
	(11, N'Rosa Trotinet', CAST(N'2005-08-02' AS Date), 1, CAST(N'2025-08-10T21:23:38.060' AS DateTime)),
	(12, N'Albino Santos', CAST(N'2001-03-05' AS Date), 5, CAST(N'2025-08-10T21:24:17.267' AS DateTime)),
	(13, N'Rogerio Biclas', CAST(N'2000-12-23' AS Date), 3, CAST(N'2025-08-10T21:24:17.267' AS DateTime)),
	(14, N'Samuel Martins', CAST(N'2003-09-01' AS Date), 5, CAST(N'2025-08-10T21:24:17.267' AS DateTime)),
	(15, N'Paula Cardoso', CAST(N'2001-11-11' AS Date), 1, CAST(N'2025-08-10T21:24:17.267' AS DateTime))
GO
SET IDENTITY_INSERT [school].[Alunos_tbl] OFF
GO
*/








/****************\
|UPDATE 1 Registo|
\****************/
BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl

	UPDATE [school].[Alunos_tbl]
		SET Cidade_ID=2
		WHERE ID=4

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK







/*************************\
|UPDATE All Cidade ID 3->6|
\*************************/
BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl
		WHERE Cidade_ID in(3,6)

	UPDATE [school].[Alunos_tbl]
		SET Cidade_ID=6
		WHERE Cidade_ID=3

	SELECT *
		FROM school.Alunos_tbl
		WHERE Cidade_ID in(3,6)
ROLLBACK



/********************\
|Update varios Campos|
\********************/
BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl
		WHERE Cidade_ID=6

	UPDATE school.Alunos_tbl
		SET Cidade_ID=3,
			DataMatricula=GETDATE()
		WHERE Cidade_ID=6

	SELECT *
		FROM school.Alunos_tbl
		WHERE Cidade_ID=3
ROLLBACK








/***********\
|Update JOIN|
\***********/

SELECT *
	FROM school.Alunos_tbl

SELECT *
	FROM school.Alunos_PreInscricoes_tbl

--limpar data matricula alunos que nao pagaram
BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl A
		INNER JOIN school.Alunos_PreInscricoes_tbl I
			ON A.Nome = I.Nome
		WHERE I.DataPagamento is NULL

	UPDATE A
		SET A.DataMatricula=NULL
		FROM school.Alunos_tbl A
		INNER JOIN school.Alunos_PreInscricoes_tbl I
			ON A.Nome = I.Nome
		WHERE I.DataPagamento is NULL

	SELECT *
		FROM school.Alunos_tbl A
		INNER JOIN school.Alunos_PreInscricoes_tbl I
			ON A.Nome = I.Nome
		WHERE I.DataPagamento is NULL
ROLLBACK








/************\
||
\************/



