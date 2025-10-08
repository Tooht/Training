/****************************************************************************************************************************************\
| ███████╗ ██████╗ ██╗         ███████╗██╗   ██╗███╗   ██╗██████╗  █████╗ ███╗   ███╗███████╗███╗   ██╗████████╗ █████╗ ██╗     ███████╗ |
| ██╔════╝██╔═══██╗██║         ██╔════╝██║   ██║████╗  ██║██╔══██╗██╔══██╗████╗ ████║██╔════╝████╗  ██║╚══██╔══╝██╔══██╗██║     ██╔════╝ |
| ███████╗██║   ██║██║         █████╗  ██║   ██║██╔██╗ ██║██║  ██║███████║██╔████╔██║█████╗  ██╔██╗ ██║   ██║   ███████║██║     ███████╗ |
| ╚════██║██║▄▄ ██║██║         ██╔══╝  ██║   ██║██║╚██╗██║██║  ██║██╔══██║██║╚██╔╝██║██╔══╝  ██║╚██╗██║   ██║   ██╔══██║██║     ╚════██║ |
| ███████║╚██████╔╝███████╗    ██║     ╚██████╔╝██║ ╚████║██████╔╝██║  ██║██║ ╚═╝ ██║███████╗██║ ╚████║   ██║   ██║  ██║███████╗███████║ |
| ╚══════╝ ╚══▀▀═╝ ╚══════╝    ╚═╝      ╚═════╝ ╚═╝  ╚═══╝╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝ |
|                                                                                                                                        |
|    Título     : DataReset																												 |
|    Formação   : SQL Fundamentals 2025                                              													 |
|    Descrição  : Script destina-se a fazer um reset aos dados																			 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Este script remove todos os registos do schema school e volta a inserir, eliminando assim qualquer alteração feita				 |
|                                                                                        												 |
\****************************************************************************************************************************************/

-----Elimina todos os registos e reiinicia os IDs-----
DELETE FROM school.Notas_tbl
DBCC CHECKIDENT ('school.Notas_tbl', RESEED, 0);
GO

DELETE FROM school.Alunos_tbl
DBCC CHECKIDENT ('school.Alunos_tbl', RESEED, 0);
GO

DELETE FROM school.Alunos_PreInscricoes_tbl
DBCC CHECKIDENT ('school.Alunos_PreInscricoes_tbl', RESEED, 0);
GO

DELETE FROM school.Cidades_tbl
DBCC CHECKIDENT ('school.Cidades_tbl', RESEED, 0);
GO

DELETE FROM school.Disciplinas_tbl
DBCC CHECKIDENT ('school.Disciplinas_tbl', RESEED, 0);
GO


DELETE FROM school.Turmas_tbl
DBCC CHECKIDENT ('school.Turmas_tbl', RESEED, 0);
GO

DELETE FROM school.Log_tbl
DBCC CHECKIDENT ('school.Log_tbl', RESEED, 0);
GO

DELETE FROM school.Alunos_Log_tbl
DBCC CHECKIDENT ('school.Alunos_Log_tbl', RESEED, 0);
GO
---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------
-----Inser novos registos-----
INSERT INTO [school].[Cidades_tbl] ([Cidade])
VALUES
	('Sintra'),
	('Cascais'),
	('Oeiras'),
	('Amadora'),
	('Loures'),
	('Odivelas'),
	('Lisboa');
GO

INSERT INTO [school].[Disciplinas_tbl] ([Disciplina],[Formador])
VALUES
	('Portugues', 'Maria Albertina'),
	('Matematica','Cuca Mole'),
	('Fisica','Alberto Cabelos'),
	('Ed.Visual','Luis de Camoes'),
	('Geografia','Vasco da Gama'),
	('Ingles','Dona Dolores'),
	('Desporto','Anibal Silva')
GO
	
INSERT INTO [school].[Turmas_tbl] ([Turma],[FormadorResponsavel])
     VALUES
           ('2024_A','Alberto Cabelos'),
		   ('2024_B','Luis de Camoes'),
		   ('2024_C','Luis de Camoes'),
		   ('2024_D','Dona Dolores'),
		   ('2025_A','Cuca Mole'),
		   ('2025_B','Dona Dolores'),
		   ('2025_C','Dona Dolores'),
		   ('2025_D','Anibal Silva'),
		   ('2025_E','Dona Dolores')
GO

INSERT INTO [school].[Alunos_tbl] ([Nome], [DataNascimento], [Cidade_ID], [DataMatricula])
VALUES 
	('Joana Silva', '2005-03-15', 1, '2025-01-14 16:34'),
	('Miguel Ferreira', '2008-11-22', 2, '2025-02-12 11:25'),
	('Rita Costa', '2003-06-10', 3, '2025-03-16 09:10'),
	('Tiago Martins', '2007-01-05', 4, '2025-01-14 16:34'),
	('Beatriz Lopes', '2006-09-30', 5, '2025-02-12 11:25'),
	('Carlos Pinto', '2002-07-18', 6, '2025-03-16 09:10'),
	('Ana Moura', '2004-02-25', NULL, '2025-01-14 16:34'),
	('Diogo Almeida', '2009-12-12', 4, '2025-02-12 11:25'),
	('Sofia Ribeiro', '2001-05-09', 1, '2025-03-16 09:10'),
	('Bruno Teixeira', '2003-08-03', 3, '2025-01-14 16:34'),
	('Inês Carvalho', '2006-10-21', 5, '2025-02-12 11:25'),
	('Pedro Santos', '2000-06-14', 6, '2025-03-16 09:10'),
	('Mariana Rocha', '2009-01-30', 1, '2025-01-14 16:34'),
	('André Neves', '2002-04-11', 2, '2025-02-12 11:25'),
	('Cláudia Figueiredo', '2005-08-27', 3, '2025-03-16 09:10'),
	('João Correia', '2007-03-19', 4, '2025-01-14 16:34'),
	('Filipa Duarte', '2008-12-08', NULL, '2025-02-12 11:25'),
	('Ricardo Lima', '2001-05-05', 6, '2025-03-16 09:10'),
	('Patrícia Gomes', '2004-07-22', 1, '2025-01-14 16:34'),
	('Hugo Barros', '2006-09-13', 2, '2025-02-12 11:25'),
	('Daniela Marques', '2003-10-06', 3, '2025-03-16 09:10'),
	('Luís Tavares', '2009-04-17', 4, '2025-01-14 16:34'),
	('Carla Nunes', '2002-06-29', 5, '2025-02-12 11:25'),
	('Fábio Monteiro', '2000-03-03', 6, '2025-03-16 09:10'),
	('Vera Antunes', '2008-11-11', 1, '2025-01-14 16:34'),
	('Nelson Pires', '2005-02-07', 2, '2025-02-12 11:25'),
	('Tatiana Leite', '2007-07-16', 3, '2025-03-16 09:10'),
	('Gonçalo Mendes', '2004-09-25', 4, '2025-01-14 16:34'),
	('Helena Batista', '2006-11-04', 5, '2025-02-12 11:25'),
	('Rafael Cruz', '2000-01-20', 6, '2025-03-16 09:10');
GO

INSERT INTO [school].[Alunos_PreInscricoes_tbl] ([Nome], [DataNascimento], [Cidade_ID], [DataPagamento])
VALUES 
	('Miguel Ferreira', '2008-11-22', 2, NULL),
	('Rita Costa', '2003-06-10', 3, NULL),
	('Tiago Martins', '2007-01-05', 4, '2025-02-12 11:25'),
	('Beatriz Lopes', '2006-09-30', 5,NULL),
	('Carlos Pinto', '2002-07-18', 6, NULL),
	('Ana Moura', '2004-02-25', NULL, '2025-02-12 11:25'),
	('Diogo Almeida', '2009-12-12', 4,NULL),
	('Sofia Ribeiro', '2001-05-09', 1,'2025-02-12 11:25'),
	('Bruno Teixeira', '2003-08-03', 3, '2025-02-12 11:25'),
	('Inês Carvalho', '2006-10-21', 5, NULL),
	('Pedro Santos', '2000-06-14', 6, NULL),
	('Carla Nogueira', '2005-03-15', 1, NULL),
	('Fábio Mendes', '2008-11-22', 2, NULL),
	('Helena Tavares', '2003-06-10', 3, '2025-02-12 11:25'),
	('Rúben Monteiro', '2007-01-05', 4, NULL),
	('Tatiana Pires', '2006-09-30', 5, NULL),
	('Vítor Cunha', '2002-07-18', 6, NULL),
	('Daniela Leite', '2004-02-25', 2, '2025-01-14 16:34'),
	('Gonçalo Batista', '2009-12-12', 4, NULL),
	('Liliana Duarte', '2001-05-09', 1, NULL),
	('Samuel Correia', '2003-08-03', 3, NULL),
	('Raquel Antunes', '2006-10-21', 5, '2025-03-16 09:10'),
	('Nuno Moreira', '2000-06-14', 6, NULL),
	('Isabel Fonseca', '2009-01-30', 1, NULL),
	('Eduardo Barata', '2002-04-11', 2, NULL),
	('Sónia Matos', '2005-08-27', 3, '2025-01-14 16:34'),
	('Artur Loureiro', '2007-03-19', 4, NULL),
	('Cátia Figueira', '2008-12-08', 5, NULL),
	('Jorge Peixoto', '2001-05-05', 6, '2025-03-16 09:10'),
	('Mónica Henriques', '2004-07-22', 1, '2025-02-12 11:25'),
	('Renato Salgado', '2006-09-13', 2, NULL);


GO


INSERT INTO [school].[Notas_tbl]
           ([ID_Aluno]
           ,[ID_Turma]
           ,[ID_Disciplina]
           ,[Nota]
           ,[AnoLetivo])
(select A.ID as AlunoID  , 4, D.ID Disciplina_ID, (ABS(CHECKSUM(NewId())) % 5) +9, 2025
from school.Alunos_tbl  A
cross join school.Disciplinas_tbl D
where DataMatricula='2025-01-14 16:34:00.000'
UNION select A.ID as AlunoID  , 5, D.ID Disciplina_ID, (ABS(CHECKSUM(NewId())) % 5) +9, 2025
from school.Alunos_tbl  A
cross join school.Disciplinas_tbl D
where DataMatricula='2025-02-12 11:25:00.000'
UNION select A.ID as AlunoID  , 6, D.ID Disciplina_ID, (ABS(CHECKSUM(NewId())) % 5) +9, 2025
from school.Alunos_tbl  A
cross join school.Disciplinas_tbl D
where DataMatricula='2025-03-16 09:10:00.000')
GO
---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------

-----Seleciona todos os registos-----
SELECT * FROM school.Alunos_tbl
SELECT * FROM school.Alunos_PreInscricoes_tbl
SELECT * FROM school.Cidades_tbl
SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Notas_tbl
SELECT * FROM school.Turmas_tbl

SELECT * FROM school.Log_tbl
SELECT * FROM school.Alunos_Log_tbl


