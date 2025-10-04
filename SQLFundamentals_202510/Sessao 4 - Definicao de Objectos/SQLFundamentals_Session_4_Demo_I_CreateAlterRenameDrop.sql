/********************************************/
/* HEADER */
/********************************************/
/*
*/

/********************\
|CREATE TABLE Simples|
\********************/

SELECT * FROM sys.tables WHERE [name] ='Tabela1'

CREATE TABLE Tabela1
	(ID int,
	Campo1 varchar(200),
	Campo2 Datetime)

SELECT * FROM sys.tables WHERE [name] ='Tabela1'

INSERT INTO Tabela1
(ID, Campo1,Campo2)
Values
(1, 'Texto 1', '2025.01.01'),
(2, 'Texto 2', '2025.01.02'),
(3, 'Texto 3', '2025.01.03'),
(4, 'Texto 4', '2025.01.04'),
(6, 'Texto 5', '2025.01.05')

SELECT * FROM Tabela1

ALTER TABLE Tabela1
ALTER COLUMN Campo2 Date

SELECT * FROM Tabela1

ALTER TABLE Tabela1
ALTER COLUMN Campo2 INT

SELECT * FROM Tabela1

ALTER TABLE Tabela1
ADD DIA  AS DATEPART(DAY,Campo2),
	MES  AS DATEPART(MONTH,Campo2),
	ANO  AS DATEPART(YEAR,Campo2)

SELECT * FROM Tabela1

BEGIN TRAN
DROP TABLE Tabela1
ROLLBACK

SELECT * FROM Tabela1


