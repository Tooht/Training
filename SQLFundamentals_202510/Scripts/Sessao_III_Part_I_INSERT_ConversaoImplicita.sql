SELECT GETDATE() as Step1
GO

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
	(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
	('Pedro Alves', '2000-02-10', 2, '2025-09-25 09:33:00.000')
ROLLBACK
GO 100

SELECT GETDATE() as Step2
GO

BEGIN TRAN
	INSERT INTO [school].[Alunos_tbl]
	(Nome, DataNascimento, Cidade_ID, DataMatricula)
	VALUES
	('Carlos Convertido', '2000-02-10 03:25:00', '2', '2025-09-25')
ROLLBACK
GO 100
	
SELECT GETDATE() as Step3
GO

