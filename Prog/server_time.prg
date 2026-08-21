FUNCTION Get_Server_Time
	PUBLIC Server_Date
	LOCAL sDate
	
	xSQL = "EXEC sp_getServerTime" 
	GetAllData(xSQL,'_cServer')
	
	sDate = _cServer.ServerDate
	Server_Date = CTOD(sDate )

	RETURN Server_Date
ENDFUNC