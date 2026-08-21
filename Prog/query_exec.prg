&& Get all data
FUNCTION GetAllData
LPARAMETERS nCommand, oCursor
LOCAL lSuccess
lSuccess = .T.
	TRY
		DO PROG\condb.prg
		STORE SQLEXEC(con,nCommand,oCursor) TO nCon
		
		IF nCon > 0 
			lSuccess = .T.
		ELSE
			WAIT WIND "Gagal mengambil data...." TIMEOUT 1
			=SQLROLLBACK(con)
			lSuccess = .F.
		ENDIF
			=SQLDISCONNECT(Con)
	CATCH	
	ENDTRY	
ENDFUNC

&& Get data by Id
FUNCTION GetById

&& Get data by Id
FUNCTION GetById
LPARAMETERS nCommand, oCursor
	TRY
		DO PROG\condb.prg
		STORE SQLEXEC(con,nCommand,oCursor) TO nCon
		
		IF nCon > 0 
			RETURN .F.
		ELSE
			WAIT WIND "Data tidak ditemukan..." NOWAIT
			=SQLROLLBACK(con)
		ENDIF
			=SQLDISCONNECT(Con)
	CATCH
	ENDTRY			
ENDFUNC

&& Get data by Search variable
FUNCTION SearchByValue
LPARAMETERS nCommand, oCursor
	TRY
		DO PROG\condb.prg
		STORE SQLEXEC(con,nCommand,oCursor) TO nCon
		
		IF nCon > 0
			 vCn = 0	
			 vCn = IIF(nCon<1,0,nCon)
			RETURN .F.
			=SQLDISCONNECT(con)
		ELSE
			WAIT WIND "Data tidak ditemukan..." NOWAIT
			=SQLROLLBACK(con)
			 
			 vCn = 0	
			 vCn = IIF(nCon<1,0,nCon)
			 =SQLDISCONNECT(con)
		ENDIF
	CATCH
	ENDTRY	
ENDFUNC

&& Saving data
FUNCTION SaveOrChange
LPARAMETERS nCommand, oCursor
	TRY
		DO PROG\condb.prg
		STORE SQLEXEC(con,nCommand,oCursor) TO nCon
			
		IF nCon > 0 
			IF xKode <> 'EXIM' OR xKode <> 'RKP'
				WAIT WIND "Data telah berhasil disimpan..." NOWAIT
			ENDIF
			=SQLDISCONNECT(con)	
		ELSE
			WAIT WIND "Data gagal disimpan...." TIMEOUT 1
			=SQLROLLBACK(con)
			=SQLDISCONNECT(con)	
		ENDIF
	CATCH
	ENDTRY	
ENDFUNC

&& Deleting data
FUNCTION DeleteData
LPARAMETERS nCommand, oCursor
	TRY
		DO PROG\condb.prg
		STORE SQLEXEC(con,nCommand,oCursor) TO nCon
			
		IF nCon > 0 
			IF xKode <> 'EXIM' OR xKode = 'RKP'
				WAIT WIND "Data telah dihapus...." TIMEOUT 1
			ENDIF	
			=SQLDISCONNECT(con)	
		ELSE
			=SQLROLLBACK(con)
			=SQLDISCONNECT(Con)
		ENDIF
	CATCH
	ENDTRY	
ENDFUNC