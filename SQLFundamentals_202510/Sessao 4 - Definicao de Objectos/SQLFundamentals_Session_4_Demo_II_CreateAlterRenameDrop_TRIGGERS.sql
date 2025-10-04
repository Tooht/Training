-------------------------------------------------------------------------------------------------------------------------------------
--- Cria trigger
-------------------------------------------------------------------------------------------------------------------------------------
IF EXISTS(SELECT * FROM sys.triggers WHERE name = N'New_Aluno_trg')
	DROP TRIGGER school.New_Aluno_trg
GO

CREATE TRIGGER school.New_Aluno_trg 
   ON  school.Alunos_tbl 
   AFTER INSERT
AS 
	BEGIN
		INSERT INTO school.Log_tbl(TXT)VALUES('Inserido Novo Aluno')
	END
GO

--VISUALIZAR TABELAS 
SELECT * FROM school.Alunos_tbl
SELECT * FROM school.Log_tbl

--TESTE um aluno
BEGIN TRAN
	INSERT INTO school.Alunos_tbl 
		(Nome)
	VALUES
		('Aluno1')

	SELECT * FROM school.Alunos_tbl
	SELECT * FROM school.Log_tbl
ROLLBACK



--TESTE VARIOS ALUNOS
BEGIN TRAN
	INSERT INTO school.Alunos_tbl 
		(Nome)
	VALUES
		('Aluno1'),
		('Aluno2'),
		('Aluno3'),
		('Aluno4'),
		('Aluno5')

	SELECT * FROM school.Alunos_tbl
	SELECT * FROM school.Log_tbl
ROLLBACK
GO

--CORRIGIR TRIGGER part 1
ALTER TRIGGER [school].[New_Aluno_trg] 
   ON  [school].[Alunos_tbl] 
   AFTER INSERT
AS 
	BEGIN
		SELECT * FROM inserted
	END
GO

--TESTE VARIOS ALUNOS
BEGIN TRAN
	INSERT INTO school.Alunos_tbl 
		(Nome)
	VALUES
		('Aluno1'),
		('Aluno2'),
		('Aluno3'),
		('Aluno4'),
		('Aluno5')

	SELECT * FROM school.Alunos_tbl
	SELECT * FROM school.Log_tbl
ROLLBACK
GO

--CORRIGIR TRIGGER part 2
ALTER TRIGGER [school].[New_Aluno_trg] 
   ON  [school].[Alunos_tbl] 
   AFTER INSERT
AS 
	BEGIN
		INSERT INTO school.Log_tbl
			(TXT)
			(SELECT CONCAT('Aluno "',Nome,'" inserido com sucesso') FROM inserted)
	END
GO


--TESTE VARIOS ALUNOS
BEGIN TRAN
	INSERT INTO school.Alunos_tbl 
		(Nome)
	VALUES
		('Aluno1'),
		('Aluno2'),
		('Aluno3'),
		('Aluno4'),
		('Aluno5')

	SELECT * FROM school.Alunos_tbl
	SELECT * FROM school.Log_tbl
ROLLBACK
GO

--CRIAR TABELA LOG
If (EXISTS (SELECT 1 FROM sys.tables WHERE name ='Alunos_Log_tbl'))
	DROP TABLE school.Alunos_Log_tbl
GO

CREATE TABLE [school].[Alunos_Log_tbl](
	[Log_ID] [int] IDENTITY(1,1) NOT NULL,
	[Log_Type] VARCHAR(10),
	[Log_DT] DATETIME DEFAULT GETDATE(),
	[ID] int,
	[Nome] [varchar](20) NULL,
	[DataNascimento] [date] NULL,
	[Cidade_ID] [int] NULL,
	[DataMatricula] [datetime] NULL,
 CONSTRAINT [PK_Aluos_Log_tbl] PRIMARY KEY CLUSTERED 
(
	[Log_ID] ASC
)WITH (STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

--CRIA TRIGGER PARA GUARDAR LOG
IF EXISTS(SELECT * FROM sys.triggers WHERE name = N'Alunos_Log')
	DROP TRIGGER school.Alunos_Log
GO

CREATE TRIGGER school.Alunos_Log 
   ON  school.Alunos_tbl 
   AFTER INSERT,DELETE,UPDATE
AS 
BEGIN
	INSERT INTO school.Alunos_Log_tbl
		(Log_Type, Log_DT, ID, Nome, DataNascimento, Cidade_ID, DataMatricula)
		(SELECT 'DELETED', GETDATE(), ID, Nome, DataNascimento, Cidade_ID, DataMatricula FROM deleted)

	INSERT INTO school.Alunos_Log_tbl
		(Log_Type, Log_DT, ID, Nome, DataNascimento, Cidade_ID, DataMatricula)
		(SELECT 'INSERTED', GETDATE(), ID, Nome, DataNascimento, Cidade_ID, DataMatricula FROM inserted)

END
GO

--TESTE LOG VARIOS ALUNOS
BEGIN TRAN
	INSERT INTO school.Alunos_tbl 
		(Nome)
	VALUES
		('Aluno1'),
		('Aluno2'),
		('Aluno3'),
		('Aluno4'),
		('Aluno5')

	SELECT * FROM school.Alunos_Log_tbl ORDER BY Log_DT, ID,Log_Type
	SELECT * FROM school.Log_tbl
ROLLBACK
GO


BEGIN TRAN
	Update school.Alunos_tbl 
		SET Nome=Nome + '_V2'

	SELECT * FROM school.Alunos_Log_tbl ORDER BY Log_DT, ID,Log_Type
	SELECT * FROM school.Log_tbl
ROLLBACK
GO


--DESABILITA TRIGGER
DISABLE TRIGGER school.New_Aluno_trg on school.Alunos_tbl


--ABILITA TRIGGER
ENABLE TRIGGER school.New_Aluno_trg on school.Alunos_tbl

--APAGA TRIGGER
DROP TRIGGER school.New_Aluno_trg 