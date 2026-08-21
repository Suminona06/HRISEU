&& Setup koneksi ke database server
FUNCTION Condb
	PUBLIC con
	&&Local 
*!*		vServer = "NUNU-PC\MSSQLSERVER2008"
*!*		vUser = "sa"
*!*		vPwd = ""
*!*		vDBName = "PAYROLLDB"
	
	&&Server
	TRY 	
		vServer = "EUODOOSVR\EUODOO"
		vUser = "sa"
		vPwd = "iso"
		vDBName = "PAYROLLDB"
		
		nDriver = "Driver=SQL Server;Server=&vServer;UID=&vUser;PWD=&vPwd;Database=&vDBName"
		
		STORE SQLSTRINGCONNECT(nDriver) TO con
		IF con<1
			MESSAGEBOX("KONEKSI KE DATABASE SERVER GAGAL..")
			RETURN .F.
		ENDIF
	CATCH
		MESSAGEBOX("KONEKSI KE DATABASE SERVER GAGAL..")
		RETURN .F.
	ENDTRY	
ENDFUNC
	