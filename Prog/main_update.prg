On Error return

SET DATE ITALIAN
SET HOURS TO 24
SET CENTURY ON
SET TALK OFF
SET STATUS OFF
SET EXCLUSIVE OFF

PUBLIC vPath_Source_App, vPath_Destination_App,;
		vPath_Source, vPath_Destination	

SET DEFAULT TO D:\HRDSys
SET PATH TO D:\HRDSys;D:\HRDSys\forms;D:\HRDSys\Libs;D:\HRDSys\Prog;D:\HRDSys\Reports;D:\HRDSys\Icons;D:\HRDSys\Import

DO PROG\getInfoApp.prg

vPath_Source_App = "\\EUODOOSVR\Share\IT\UPDATE_APP\HRDsys.exe"
vPath_Destination_App = "D:\HRDSYS\HRDsys.exe"

vSourceApp=GetInfoApp(vPath_Source_App)
vDestinationApp=GetInfoApp(vPath_Destination_App)
vPath_Source=ALLTRIM(LEFT(vPath_Source_App,32))
vPath_Destination=ALLTRIM(LEFT(vPath_Destination_App,10))

TRY
	IF vSourceApp<>vDestinationApp
		DO FORM update_app.scx 
	ELSE
		DO PROG\cleanup.prg
	ENDIF
CATCH
	MESSAGEBOX(MESSAGE())
ENDTRY	