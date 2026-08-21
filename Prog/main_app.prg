*On Error return
ON ERROR MESSAGEBOX("ERROR: " + MESSAGE() + CHR(13) + "Baris: " + PROGRAM() + " #" + TRANSFORM(LINENO()))
SET DATE ITALIAN
SET HOURS TO 24
SET CENTURY ON
SET TALK OFF
SET STATUS OFF
SET SAFETY OFF

PUBLIC vId,vUser,vAppRole,tDay,vDay,mTable,cTable,xKode,vPeriode,vCn,;
		fTgl,sDate,eDate,vTerlambat,vModul
			
vCn = 0
tDay = 0
vDay = 0
vUser = 'Administrator'
vAppRole = ''
xKode = ''
vPeriode = ''
vLokasi = ''
fTgl = ''
vModul = ''

SET DEFAULT TO D:\HRDSys
SET PATH TO D:\HRDSys;D:\HRDSys\forms;D:\HRDSys\Libs;D:\HRDSys\Prog;D:\HRDSys\Reports;D:\HRDSys\Icons;D:\HRDSys\Import

DO PROG\skip_menu.prg
DO PROG\getinfoapp.prg
DO PROG\crypto.prg
DO PROG\bit.prg
DO PROG\timedif.prg
DO PROG\waktu.prg
DO PROG\terbilang.prg
DO PROG\openfolder.prg
DO PROG\query_exec.prg
DO PROG\server_time.prg
DO PROG\getmodule.prg
DO FORM MAIN_MENU.SCX NAME FORMMAIN
DO FORM M_LOGIN.SCX
READ EVENTS