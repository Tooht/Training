create table school.Teste_Triggers
(Quant int)
GO

select * from school.Teste_Triggers
select * from school.Alunos_tbl
GO

create trigger school.test_T
on school.Alunos_tbl
AFTER UPDATE
AS 
BEGIN

	DECLARE @I int
	SELECT @I=COUNT(*) FROM inserted
	Insert into school.Teste_Triggers (Quant)VALUES(@i)

END
GO

UPDATE school.Alunos_tbl
Set Nome=nome
GO

select * from school.Teste_Triggers
select * from school.Alunos_tbl
GO

DROP TABLE school.Teste_Triggers
GO
DROP TRIGGER school.test_T
GO