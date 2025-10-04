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
UPDATE school.Disciplinas_tbl
	SET Formador='Dona Rosa'
	WHERE Disciplina='Matematica'

SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl
ROLLBACK
----------------------------------------------------------------------------------------

----------------------------------------------------------------------------------------
--Criar trigger que cancela update
----------------------------------------------------------------------------------------
IF EXISTS( SELECT * FROM sys.triggers WHERE name = N'Disciplinas_CancelUpdate' AND parent_class_desc = N'OBJECT_OR_COLUMN')
	DROP TRIGGER school.Disciplinas_FormadorNameUpdate
GO

CREATE or ALTER TRIGGER school.Disciplinas_CancelUpdate
ON school.Disciplinas_tbl
 INSTEAD of UPDATE
 AS
	BEGIN
		IF( APP_NAME() LIKE '%Microsoft SQL Server Management Studio%')
		BEGIN
			RAISERROR('Not Allow to use SSMS to UPDATE table Disciplinas', 16, 1)  
			RETURN
		END
		ELSE
		BEGIN
			DELETE FROM school.Disciplinas_tbl
			WHERE ID IN (SELECT ID FROM inserted)

			SET IDENTITY_INSERT school.Disciplinas_tbl ON

			INSERT INTO school.Disciplinas_tbl
			(ID,Disciplina,Formador)
			(Select ID,Disciplina,Formador from inserted)
			
			SET IDENTITY_INSERT school.Disciplinas_tbl OFF
		END
	END

BEGIN TRAN
UPDATE school.Disciplinas_tbl
	SET Formador='Dona Rosa'
	WHERE Disciplina='Matematica'

SELECT * FROM school.Disciplinas_tbl
SELECT * FROM school.Turmas_tbl
ROLLBACK
