&& Setup koneksi ke database server
FUNCTION Condb
	PUBLIC con
	TRY 	
		&&Local 
*!*			vServer = "JUVENESIA"
*!*			vUserDB = "sa"
*!*			vPwd = "iso"
*!*			vDBName = "PAYROLLDB"
		
		&&Server		
		
*!*		vServer = "SONY-PC\EUODOO"
*!*		VUSERDB = "sa"
*!*		vPwd = "iso"
*!*		vDBName = "PAYROLLDB"
		
		
		    VSERVER = ".\SQLENGINE"
* 			VSERVER = "PKSVR\PELITA"
*		     VSERVER = "MARKETING\EUODOO"
*!*			*VSERVER = "SONY-PC"
		VUSERDB = "sa"
		VPWD 	= "iso"
		VDBNAME = "PAYROLL"
*!*			*VDBNAME = "HRIS"
		
		nDriver = "Driver=SQL Server;Server=&vServer;UID=&vUserDB;PWD=&vPwd;Database=&vDBName"
		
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
	