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
|    DemoFile   : 2																														 |
|    Descrição  : Scripts para demosntrar a utilizacao de instrução SELECT com ORDER BY													 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - script para demonstração do uso de "ORDER BY" na instrução SELECT																 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      
/*********************************************\
|  ░░ SELECT - Listar primeiros 10 Alunos ░░  |
\*********************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento', 
		'Data Matricula'=[DataMatricula] 
FROM [school].[Alunos_tbl]


/**************************************************************\
|  ░░ SELECT - Listar resumida de Alunos Ordenada por nome ░░  |
\**************************************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento', 
		'Data Matricula'=[DataMatricula] 
FROM [school].[Alunos_tbl]
ORDER BY [Nome Aluno]



/*********************************************************************\
|  ░░ SELECT - Listar resumida de Alunos Ordenada por ID de Cidade░░  |
\*********************************************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento', 
		'Data Matricula'=[DataMatricula] ,
		[Cidade_ID]
FROM [school].[Alunos_tbl]
ORDER BY [Cidade_ID]

SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento'
FROM [school].[Alunos_tbl]
ORDER BY [Cidade_ID]


/***********************************************************\
|  ░░ SELECT - Listar resumida dos 10 Alunos mais velhos░░  |
\***********************************************************/
SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento',
		CAST((DATEDIFF(Day,'2024-09-25',GETDATE()) /365.25) as int) as Idade
FROM [school].[Alunos_tbl]
ORDER BY [DataNascimento]

SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento',
		CAST((DATEDIFF(Day,'2024-09-25',GETDATE()) /365.25) as int) as Idade
FROM [school].[Alunos_tbl]
ORDER BY CAST((DATEDIFF(Day,'2024-09-25',GETDATE()) /365.25) as int)  Desc

SELECT TOP (10) [Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento',
		CAST((DATEDIFF(Day,'2024-09-25',GETDATE()) /365.25) as int) as Idade
FROM [school].[Alunos_tbl]
ORDER BY [Idade] Desc
