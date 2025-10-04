USE SQLFundamentals_db
Go

----------------------------------------------------------------------------------------
-- Visualisar dados
----------------------------------------------------------------------------------------

SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl

----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------
-- Alterar nome formador
----------------------------------------------------------------------------------------
BEGIN TRAN
SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl

UPDATE school.Disciplinas_tbl
	SET Formador='D. Rosa'
	WHERE Disciplina='Ingles'

SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl
ROLLBACK
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------
--Criar trigger em Tabela disciplinas
----------------------------------------------------------------------------------------
IF EXISTS( SELECT * FROM sys.triggers WHERE name = N'Disciplinas_FormadorNameUpdate' AND parent_class_desc = N'OBJECT_OR_COLUMN')
	DROP TRIGGER school.Disciplinas_FormadorNameUpdate
GO

CREATE TRIGGER school.Disciplinas_FormadorNameUpdate 
   ON  school.Disciplinas_tbl 
   AFTER UPDATE
AS 
BEGIN
	DECLARE @OldName NVARCHAR(200)
	DECLARE @NewName NVARCHAR(200)

	SELECT @OldName=Formador FROM deleted
	SELECT @NewName=Formador FROM inserted

	IF (@OldName <> @NewName)
	BEGIN

		UPDATE school.Turmas_tbl
			SET FormadorResponsavel=@NewName
			WHERE FormadorResponsavel=@OldName
	END
END
GO

BEGIN TRAN
SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl

UPDATE school.Disciplinas_tbl
	SET Formador='D. Rosa'
	WHERE Disciplina='Ingles'

SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl
ROLLBACK

----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------
--Criar trigger em Tabela Turmas
----------------------------------------------------------------------------------------
IF EXISTS( SELECT * FROM sys.triggers WHERE name = N'Turmas_FormadorNameUpdate' AND parent_class_desc = N'OBJECT_OR_COLUMN')
	DROP TRIGGER school.Turmas_FormadorNameUpdate
GO

CREATE TRIGGER school.Turmas_FormadorNameUpdate 
   ON  school.Turmas_tbl
   AFTER UPDATE
AS 
BEGIN
	DECLARE @OldName NVARCHAR(200)
	DECLARE @NewName NVARCHAR(200)

	SELECT @OldName=FormadorResponsavel FROM deleted
	SELECT @NewName=FormadorResponsavel FROM inserted

	IF (@OldName <> @NewName)
	BEGIN

		UPDATE school.Disciplinas_tbl
			SET Formador=@NewName
			WHERE Formador=@OldName
	END
END
GO

BEGIN TRAN
UPDATE school.Disciplinas_tbl
	SET Formador='D.. Rosa'
	WHERE Disciplina='Ingles' 

SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl
ROLLBACK




--DROP ALL OBJECTS
DROP TRIGGER school.Disciplinas_FormadorNameUpdate
DROP TRIGGER school.Disciplinas_CancelUpdate
DROP TRIGGER school.Turmas_FormadorNameUpdate

