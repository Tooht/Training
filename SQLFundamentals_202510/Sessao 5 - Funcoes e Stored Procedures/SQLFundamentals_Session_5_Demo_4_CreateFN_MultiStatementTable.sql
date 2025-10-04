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
|    DemoFile   : 4																														 |
|    Descrição  : Gerar funcoes Multi Statment Table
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
                                                                                                                                      

/*****************************************************\
|                                                     |
|  ░░ SQL - CREATE Multi Statement table Funtion  ░░  |
|                                                     |
\*****************************************************/

/********************************************\
|  ░░ UFN Lista alunos filtrado por nome ░░  |
\********************************************/
CREATE OR ALTER FUNCTION school.ListaAlunos_FiltradoPorNome_uft
(	
	@Nome varchar(200)
)
RETURNS @tabela TABLE 
(
	[ID] [int]  NOT NULL,
	[Nome] [varchar](20) NULL,
	[DataNascimento] [date] NULL,
	[Cidade_ID] [int] NULL,
	[DataMatricula] [datetime] NULL
)
AS
BEGIN
	SET @Nome= CONCAT('%',@Nome,'%')


	INSERT INTO @tabela
		(ID, Nome, DataNascimento, Cidade_ID, DataMatricula)
		(SELECT ID, Nome, DataNascimento, Cidade_ID, DataMatricula
			FROM school.Alunos_tbl
			WHERE Nome LIKE @Nome)




	RETURN 
END
GO
-----------------------------------------------------------------------------

SELECT * FROM school.ListaAlunos_FiltradoPorNome_uft('ANA')
GO

