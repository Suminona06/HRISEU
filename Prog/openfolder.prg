FUNCTION OpenFolder
	PARAMETERS tcFolderName As String 
	LOCAL loObject As Object 
	m.lcFileName = m.tcFolderName
	m.loObject = CREATEOBJECT("Shell.Application")
	m.loObject.Open(m.lcFileName)
ENDFUNC 

PROCEDURE fnBukaDok
LPARAMETERS odocument
LOCAL nreturn
DECLARE INTEGER ShellExecute IN SHELL32.dll INTEGER, STRING, STRING, STRING, STRING, INTEGER
DECLARE INTEGER FindWindow IN WIN32API STRING, STRING
nreturn = shellexecute(findwindow(0, _SCREEN.caption), "Open", odocument, "", SYS(2023), 1)
IF nreturn<32
 DO CASE
  CASE nreturn=2
   WAIT WINDOW "Asosiasi File Dokumen atau URL salah."
  CASE nreturn=31
   WAIT WINDOW "Asosiasi '."+JUSTEXT(odocument)+"' tidak ada."
  CASE nreturn=29
   WAIT WINDOW "Program Aplikasi tidak bisa dipanggil."
  CASE nreturn=30
   WAIT WINDOW "Program Aplikasi telah dibuka."
 ENDCASE
ENDIF
ENDPROC