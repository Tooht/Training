/********************************************/
/* HEADER */
/********************************************/


SELECT *
	FROM school.Alunos_tbl


/****************\
|DELETE 1 Registo|
\****************/

BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl

	DELETE [school].[Alunos_tbl]
		WHERE ID=4

	SELECT *
		FROM school.Alunos_tbl
ROLLBACK










/**********************\
|DELETE All Cidade ID 3|
\**********************/

BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl
		WHERE Cidade_ID in(3,6)

	DELETE [school].[Alunos_tbl]
		WHERE Cidade_ID=3

	SELECT *
		FROM school.Alunos_tbl
		WHERE Cidade_ID in(3,6)
ROLLBACK










/****************\
|DELETE SUB QUERY|
\****************/

SELECT *
	FROM school.Alunos_tbl

SELECT *
	FROM school.Alunos_PreInscricoes_tbl

--Apagar que nao pagou :) 
BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl
		WHERE Nome in (SELECT Nome
							FROM school.Alunos_PreInscricoes_tbl
							WHERE DataPagamento is null)

	DELETE FROM school.Alunos_tbl		
		WHERE Nome in (SELECT Nome
					FROM school.Alunos_PreInscricoes_tbl
					WHERE DataPagamento is null)

	SELECT *
		FROM school.Alunos_tbl
		WHERE Nome in (SELECT Nome
							FROM school.Alunos_PreInscricoes_tbl
							WHERE DataPagamento is null)
ROLLBACK








/***********\
|DELETE JOIN|
\***********/

SELECT *
	FROM school.Alunos_tbl

SELECT *
	FROM school.Alunos_PreInscricoes_tbl

--Apagar que nao pagou :) 
BEGIN TRAN
	SELECT *
		FROM school.Alunos_tbl A
		INNER JOIN school.Alunos_PreInscricoes_tbl I
			ON A.Nome = I.Nome
		WHERE I.DataPagamento is NULL

	DELETE A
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










