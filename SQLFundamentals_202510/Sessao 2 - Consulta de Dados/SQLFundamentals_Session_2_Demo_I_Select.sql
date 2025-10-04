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
|    DemoFile   : 1																														 |
|    Descrição  : Scripts para demosntrar a utilizacao de instrução SELECT																 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Este script cobre conceitos básicos como SELECT, WHERE, JOIN, etc.              												 |
|      - Compatível com: PostgreSQL / MySQL / SQL Server                                 												 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      

/**************************************************\
|  ░░ SELECT - Lista completa tabela de Alunos ░░  |
\**************************************************/

SELECT * FROM [school].[Alunos_tbl]


/**************************************************\
|  ░░ SELECT - Lista Resumida tabela de Alunos ░░  |
\**************************************************/

SELECT [Nome],[DataNascimento],[Cidade_ID] FROM [school].[Alunos_tbl]


/**********************************************************\
|  ░░ SELECT - Listar personalizada de todos os Alunos ░░  |
\**********************************************************/
SELECT [Nome] AS 'Nome Aluno', [DataNascimento] 'Data Nascimento', 'Data Matricula'=[DataMatricula] FROM [school].[Alunos_tbl]

SELECT	[Nome] AS 'Nome Aluno', 
		[DataNascimento] 'Data Nascimento', 
		'Data Matricula'=[DataMatricula] 
FROM [school].[Alunos_tbl]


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

