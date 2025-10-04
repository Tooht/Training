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
|    Descrição  : Scripts para demosntrar a utilizacao de funcoes de agregaçao															 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Script para demonstrar como utilizar as funções de agregacao nas instruções select												 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      

/*********************************************\
|  ░░ SELECT - quantidade total de Alunos ░░  |
\*********************************************/
SELECT  COUNT(*)
FROM [school].[Alunos_tbl]


/*************************************************************\
|  ░░ SELECT - Quantidade de Alunos agrupados por Cidades ░░  |
\*************************************************************/
SELECT  [Cidade_ID] as 'Cidade',
		COUNT(*)
FROM [school].[Alunos_tbl]
GROUP BY [Cidade_ID]


/*********************************************************************\
|  ░░ SELECT - quantidade de Alunos da cidade OEIRAS, CIdade_ID=3 ░░  |
\*********************************************************************/
SELECT  [Cidade_ID] as 'Cidade',
		COUNT(*)
FROM [school].[Alunos_tbl]
WHERE [Cidade_ID]=3
GROUP BY [Cidade_ID]

SELECT  [Cidade_ID] as 'Cidade',
		COUNT(*)
FROM [school].[Alunos_tbl] A
INNER JOIN [school].[Cidades_tbl] C
	ON [A].[Cidade_ID]=[C].[ID]
WHERE [C].[Cidade]='Oeiras'
GROUP BY [Cidade_ID]

/******************************************************************************************\
|  ░░ SELECT - quantidade de alunos por cidade das cidades que tenham 5 ou mais alunos ░░  |
\******************************************************************************************/
SELECT  [Cidade_ID] as 'Cidade',
		COUNT(*)
FROM [school].[Alunos_tbl]
GROUP BY [Cidade_ID]
HAVING COUNT(*)>=5