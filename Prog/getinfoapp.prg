FUNCTION GetInfoApp
	LPARAMETERS p_cFileName
	#define CR CHR(13)
	LOCAL ldDateLastModified, ldDateLastModified, ldDateLastAccessed, lDate AS Datetime
	oFS=CreateObject('Scripting.FileSystemObject')
	With oFS
	 If .FileExists(p_cFileName)
	  ldDateCreated=.GetFile(p_cFileName).DateCreated
	  ldDateLastModified=.GetFile(p_cFileName).DateLastModified
	  ldDateLastAccessed=.GetFile(p_cFileName).DateLastAccessed
*!*		  MESSAGEBOX (p_cFileName + CR + ;
*!*		   'written   ' + PADR(ldDateLastModified,20) +CR + ;
*!*		   'installed ' + PADR(ldDateCreated,20) + CR + ;
*!*		   'accessed  ' + PADR(ldDateLastAccessed,20) )
		lDate=PADR(ldDateLastModified,20)	
	 Endif
	Endwith
	Release oFS
	RETURN lDate
ENDFUNC	