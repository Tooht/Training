USE [Test]
GO



declare @c int =1
DECLARE @DT date='1900-01-01'

while (@c<2000001)
BEGIN
	
	INSERT INTO [test].[Store_Rowstore_Pre_tbl] 
			   ([TXT],[DT])
		 VALUES
			   (NEWID(),@DT)

	Set @c=@c+1
	Set @DT=DATEADD(day,1,@DT)
End


