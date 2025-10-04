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
|    Descrição  : Gerar funcoes scalar																									 |
|    Versao SQL : Azure Database																										 |
|    Autor      : Fernando Almeida                                                               										 |
|    Formação   : SQL Fundamentals 2025                                              													 |
|    Data       : Outubro 2025                                                             												 |
|    Versão     : 1.0                                                                    												 |
|                                                                                        												 |
|    Observações:																														 |
|      - Este script cria um simples SP que deve devolver uma lista de alunos com avaliacao positiva em Matematica						 |
|                                                                                        												 |
\****************************************************************************************************************************************/
                                                                                                                                      

/**************************************\
|                                      |
|  ░░ SQL - CREATE Scalar Funtion  ░░  |
|                                      |
\**************************************/

/********************************************\
|  ░░ UFN calcula preço com iva incluido ░░  |
\********************************************/
CREATE OR ALTER FUNCTION test.PrecoComIVA_ufn
(
    @PrecoSemIVA DECIMAL(9,2),
    @TaxaIVA DECIMAL(5,2)
)
RETURNS DECIMAL(9,2)
AS
BEGIN
    DECLARE @PrecoComIVA DECIMAL(9,2)

    SET @PrecoComIVA = (@TaxaIVA/100.0*@PrecoSemIVA )+@PrecoSemIVA 
    
    RETURN @PrecoComIVA
END
GO
-----------------------------------------------------------------------------

Select test.PrecoComIVA_ufn(150, 21.5)
GO

SELECT P.Produto, P.Preco, test.PrecoComIVA_ufn(P.Preco, T.IVA_Tax)
FROM test.Produtos P
INNER JOIN test.IVA_Tax_tbl T
ON P.IVATaxID=T.ID
GO

/**********************************************************\
|  ░░ UFN calcula preço com iva incluido de um produto ░░  |
\**********************************************************/
CREATE OR ALTER FUNCTION test.PrecoComIVA_V2_ufn
(
    @ProdID Int
)
RETURNS DECIMAL(9,2)
AS
BEGIN
    DECLARE @PrecoComIVA DECIMAL(9,2)

	
	SELECT  @PrecoComIVA = (P.Preco * 1.00 * I.IVA_Tax /100)+P.Preco
	FROM test.Produtos P
	INNER JOIN test.IVA_Tax_tbl I
	On P.IVATaxID=i.ID
	WHERE P.ID=@ProdID

	RETURN @PrecoComIVA
END
GO
---------------------------------------------------------------------------------------------------------------------


SELECT P.Produto, P.Preco, test.PrecoComIVA_V2_ufn(P.ID)
FROM test.Produtos P

