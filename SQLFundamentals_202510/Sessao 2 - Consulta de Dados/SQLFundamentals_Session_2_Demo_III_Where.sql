/****************************************************************************************************************************************\
| ███████╗ ██████╗ ██╗         ███████╗██╗   ██╗███╗   ██╗██████╗  █████╗ ███╗   ███╗███████╗███╗   ██╗████████╗ █████╗ ██╗     ███████╗ |
| ██╔════╝██╔═══██╗██║         ██╔════╝██║   ██║████╗  ██║██╔══██╗██╔══██╗████╗ ████║██╔════╝████╗  ██║╚══██╔══╝██╔══██╗██║     ██╔════╝ |
| ███████╗██║   ██║██║         █████╗  ██║   ██║██╔██╗ ██║██║  ██║███████║██╔████╔██║█████╗  ██╔██╗ ██║   ██║   ███████║██║     ███████╗ |
| ╚════██║██║▄▄ ██║██║         ██╔══╝  ██║   ██║██║╚██╗██║██║  ██║██╔══██║██║╚██╔╝██║██╔══╝  ██║╚██╗██║   ██║   ██╔══██║██║     ╚════██║ |
| ███████║╚██████╔╝███████╗    ██║     ╚██████╔╝██║ ╚████║██████╔╝██║  ██║██║ ╚═╝ ██║███████╗██║ ╚████║   ██║   ██║  ██║███████╗███████║ |
| ╚══════╝ ╚══▀▀═╝ ╚══════╝    ╚═╝      ╚═════╝ ╚═╝  ╚═══╝╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝ |
|                                                                                                                                        |
|    Formação   : SQL Fundamentals 2025                                              													 |
|    Sessão     : 2																														 |
|    Título     : Consulta de Dados																										 |
|    DemoFile   : 3																														 |
|    Descrição  : Scripts para demosntrar a utilizacao de instrução SELECT em conjunto de clausula WHERE 								 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Script para demonstrar como filtrar dados com a utilização de instruções select												 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      

/*************************************************************\
|  ░░ SELECT - Lista de produtos com preço inferior a 100 ░░  |
\*************************************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento'
FROM [school].[Alunos_tbl]
WHERE [DataNascimento]<'2005-01-01'


/*******************************************************\
|  ░░ SELECT - Lista de Alunos que nasceram em 2006 ░░  |
\*******************************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
          [DataNascimento] 'Data Nascimento'
FROM [school].[Alunos_tbl]
WHERE [DataNascimento] BETWEEN '2006-01-01' AND '2006-12-31'


/*******************************************************************************\
|  ░░ SELECT - Lista de Alunos que o nome contenha “ana” ordenados por nome ░░  |
\*******************************************************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
          [DataNascimento] 'Data Nascimento'
FROM [school].[Alunos_tbl]
WHERE [Nome] like '%ana%'
ORDER BY 1


/*****************************************************\
|  ░░ SELECT - Lista de todos os Alunos de Oeiras ░░  |
\*****************************************************/
SELECT *
FROM [school].[Alunos_tbl]

SELECT * 
FROM [school].[Cidades_tbl]


SELECT * 
FROM [school].[Cidades_tbl]
WHERE [Cidade]='Oeiras'

SELECT [Nome] AS 'Nome Aluno', 
       [DataNascimento] AS 'Data Nascimento'
FROM [school].[Alunos_tbl]
WHERE [Cidade_ID]=3


/****************************************************************************************\
|  ░░ SELECT - Lista de todos os produtos da categoria “Bike” utilizando Sub Queries ░░  |
\****************************************************************************************/
SELECT [Nome] AS 'Nome Aluno', 
       [DataNascimento] AS 'Data Nascimento'
FROM [school].[Alunos_tbl]
WHERE [Cidade_ID] IN ( SELECT [ID] 
						FROM [school].[Cidades_tbl]
						WHERE [Cidade]='Oeiras')


/*********************************************************************\
|  ░░ SELECT - Lista de todos os Alunos de Oeiras utilizando JOIN ░░  |
\*********************************************************************/
--Lista de todos alunos e suas Cidades
SELECT [A].[Nome] AS 'Aluno', 
       [C].[CIdade] AS 'Cidade'
FROM [school].[Alunos_tbl] A
LEFT JOIN [school].[Cidades_tbl] C
ON [A].[Cidade_ID]= [C].[ID]
ORDER BY 1


--Lista de Todas as cidades e seus alunos categorias e seus produtos
SELECT [C].[CIdade] AS 'Cidade',
	   [A].[Nome] AS 'Aluno' 
FROM [school].[Alunos_tbl] A
RIGHT JOIN [school].[Cidades_tbl] C
ON [A].[Cidade_ID]= [C].[ID]
ORDER BY 1


--Lista de todas as Cidades e todos os alunoes
SELECT [C].[CIdade] AS 'Cidade',
	   [A].[Nome] AS 'Aluno' 
FROM [school].[Alunos_tbl] A
FULL JOIN [school].[Cidades_tbl] C
ON [A].[Cidade_ID]= [C].[ID]
ORDER BY 1


--Lista de cidades e seus Alunos
SELECT [C].[CIdade] AS 'Cidade',
	   [A].[Nome] AS 'Aluno' 
FROM [school].[Alunos_tbl] A
INNER JOIN [school].[Cidades_tbl] C
ON [A].[Cidade_ID]= [C].[ID]
ORDER BY 1



