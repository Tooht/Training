SELECT * FROM test.Produtos
SELECT * FROM test.Cores

SELECT COUNT(*) as Produtos, COUNT(IDCor) as Cores FROM test.Produtos
SELECT COUNT (*)  FROM test.Cores

SELECT *
FROM test.Produtos P
LEFT JOIN test.Cores C
ON P.IDCor = C.ID

SELECT *
FROM test.Produtos P
RIGHT JOIN test.Cores C
ON P.IDCor = C.ID

SELECT *
FROM test.Produtos P
FULL JOIN test.Cores C
ON P.IDCor = C.ID

SELECT *
FROM test.Produtos P
INNER JOIN test.Cores C
ON P.IDCor = C.ID