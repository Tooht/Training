/****************************************************************************************************************************************\
| ███████╗ ██████╗ ██╗         ███████╗██╗   ██╗███╗   ██╗██████╗  █████╗ ███╗   ███╗███████╗███╗   ██╗████████╗ █████╗ ██╗     ███████╗ |
| ██╔════╝██╔═══██╗██║         ██╔════╝██║   ██║████╗  ██║██╔══██╗██╔══██╗████╗ ████║██╔════╝████╗  ██║╚══██╔══╝██╔══██╗██║     ██╔════╝ |
| ███████╗██║   ██║██║         █████╗  ██║   ██║██╔██╗ ██║██║  ██║███████║██╔████╔██║█████╗  ██╔██╗ ██║   ██║   ███████║██║     ███████╗ |
| ╚════██║██║▄▄ ██║██║         ██╔══╝  ██║   ██║██║╚██╗██║██║  ██║██╔══██║██║╚██╔╝██║██╔══╝  ██║╚██╗██║   ██║   ██╔══██║██║     ╚════██║ |
| ███████║╚██████╔╝███████╗    ██║     ╚██████╔╝██║ ╚████║██████╔╝██║  ██║██║ ╚═╝ ██║███████╗██║ ╚████║   ██║   ██║  ██║███████╗███████║ |
| ╚══════╝ ╚══▀▀═╝ ╚══════╝    ╚═╝      ╚═════╝ ╚═╝  ╚═══╝╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝╚═╝  ╚═══╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝ |
|                                                                                                                                        |
|    Título     : Funções & Stored Procedures																							 |
|    Sessão     : 5																														 |
|    DemoFile   : 2																														 |
|    Descrição  : Gerar funcoes Inline Table
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Formação   : SQL Fundamentals 2025                                              													 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Este script cria 2 funcoes inline table						 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      

/********************************************\
|                                            |
|  ░░ SQL - CREATE Inline table Funtion  ░░  |
|                                            |
\********************************************/

/******************************************************\
|  ░░ UFN Lista produtos com preço entre 2 valores ░░  |
\******************************************************/
CREATE OR ALTER FUNCTION test.ListaProdutos_PorPrecos_uft
(	
@Preco_DE DECIMAL (6,2),
@Preco_A DECIMAL (6,2)
)
RETURNS TABLE 
AS
RETURN 
(
	SELECT Produto, Preco, [test].[PrecoComIVA_V2_ufn](ID) as PrecoIVA
	FROM test.Produtos
	WHERE Preco between @Preco_DE and @Preco_A
)
GO
-----------------------------------------------------------------------------

SELECT * FROM test.ListaProdutos_PorPrecos_uft(100, 200)
GO

SELECT * FROM test.ListaProdutos_PorPrecos_uft(100, 200)
WHERE Produto like '%1%'
GO


/*****************************************************************\
|  ░░ UFN Lista produtos, completa, com preço entre 2 valores ░░  |
\*****************************************************************/
CREATE OR ALTER FUNCTION test.ListaProdutos_PorPrecos_V2_uft
(	
@Preco_DE DECIMAL (6,2),
@Preco_A DECIMAL (6,2)
)
RETURNS TABLE 
AS
RETURN 
(
	SELECT P.Produto, C.Cor, CAST(P.Preco as decimal(6,2)) as Preco, T.IVA_Label as Taxa_IVA, [test].[PrecoComIVA_V2_ufn](P.ID) as PrecoIVA
	FROM test.Produtos P
	INNER JOIN test.Cores C 
	On P.IDCor=C.ID
	INNER JOIN test.IVA_Tax_tbl T
	on P.IVATaxID=T.ID
	WHERE Preco between @Preco_DE and @Preco_A
)
GO
-----------------------------------------------------------------------------

SELECT * FROM test.ListaProdutos_PorPrecos_V2_uft(100, 200)
GO

SELECT * FROM test.ListaProdutos_PorPrecos_V2_uft(100, 200)
WHERE Produto like '%1%'
GO
