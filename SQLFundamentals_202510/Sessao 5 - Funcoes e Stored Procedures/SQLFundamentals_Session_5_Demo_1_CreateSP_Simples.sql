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
|    DemoFile   : 1																														 |
|    Descrição  : Gerar um simple store procedure																						 |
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
|  ░░ SQL - CREATE Store Procedure ░░  |
|                                      |
\**************************************/

-- =============================================
-- Author:      Fernando Almeida
-- Create Date: 2025.09.09
-- Description: devolve uma lista com o nome e nota dos alunos com nota positiva em matematica
-- =============================================
CREATE PROCEDURE usp_Alunos_Positiva_Matematica
(
	@MinimoPositiva tinyint
)
AS
BEGIN
    -- SET NOCOUNT ON added to prevent extra result sets from
    -- interfering with SELECT statements.
    SET NOCOUNT ON

    -- Insert statements for procedure here
    Select * 
	FROM school.Alunos_tbl

	SELECT *
	FROM school.turmas_tbl
END
GO



