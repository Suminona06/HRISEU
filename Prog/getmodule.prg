FUNCTION GetDay && Mendapatkan lama hari dari tanggal toleransi input data
	PARAMETERS tgl, modul_name
	Local sTgl,tTgl,vDay,vDate,ntDay
	
	xSQL = "SELECT Range_Day "+;
		   "FROM m_tDay "+;
		   "WHERE Is_Active=1 AND modul_name=?modul_name" 
	GetAllData(xSQL,'_cDay')

	tTgl = CTOD(Tgl)
	sTgl = Get_Server_Time()
	vDate = sTgl-tTgl
	
	IF RECCOUNT("_cDay")>0
		vDay = _cDay.Range_Day
	ELSE
		vDay = 1000
	ENDIF
		
	IF vDate > vDay
		ntDay=1
	ELSE
		ntDay=0
	ENDIF
	
	RETURN ntDay
ENDFUNC

FUNCTION GetApprove && Cek apakah permintaan pembukaan akses modul 
	PARAMETERS Tgl  && berdasarkan tanggal permintaan pengimputan data telah disetujui(approved)
	Local vApproved
		
	xSQL = "SELECT Is_Approved FROM t_approval_date WHERE Tanggal=?Tgl " 
	GetAllData(xSQL,'_cApproval')
	
	IF RECCOUNT("_cApproval")>0
		vApproved = _cApproval.Is_Approved
	ELSE
		vApproved = 0
	ENDIF	
		RETURN vApproved
ENDFUNC	

FUNCTION GetLocked && Cek apakah modul berdasarkan tanggal penginputan telah dikunci(Locked)
	PARAMETERS Tgl
	Local vLocked
		
	xSQL = "SELECT Is_Locked FROM t_approval_date WHERE Tanggal=?Tgl " 
	GetAllData(xSQL,'_cLocked')
	
	IF RECCOUNT("_cLocked")>0
		vLocked = _cLocked.Is_Locked
	ELSE
		vLocked = 0
	ENDIF	
		RETURN vLocked
ENDFUNC	

FUNCTION GetModul && Cek akses modul berdasarkan tanggal dan nama modul pengimputan data
	PARAMETERS tgl, modul_name
	LOCAL nTgl,nApproved,nLocked,nResult
	
	nTgl = GetDay(tgl,modul_name)
	nApproved = GetApprove(CTOD(tgl))
	nLocked = GetLocked(CTOD(tgl))

	IF nTgl=1 AND (nApproved=0 OR nLocked = 1)
		nResult=0
	ELSE
		nResult=1
	ENDIF
	RETURN nResult
ENDFUNC

FUNCTION GetRangeDay && Mendapatkan lama hari dari tanggal toleransi input data
	PARAMETERS modul_name
	Local tDay
	
	xSQL = "SELECT Range_Day "+;
		   "FROM m_tDay "+;
		   "WHERE Is_Active=1 AND modul_name=?modul_name" 
	GetAllData(xSQL,'_cDay')

	IF RECCOUNT("_cDay")>0
		tDay = _cDay.Range_Day
	ELSE
		tDay = 0
	ENDIF
	RETURN tDay
ENDFUNC