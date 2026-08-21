*********************************************************
* How to run - Copy the following FUNCTION TimeDif
*      and add in your project or at the end of Main.Prg
*
*      Call this function as in here for example..
*      WAIT WINDOW TimeDif(DateTime1,DateTime2)
*     Or    cDuration  = TimeDif(frmDateTime,toDateTime)
*********************************************************
FUNCTION TimeDif
   PARAMETERS tDateTime1, tDateTime2
   
   PUBLIC cTime	
   LOCAL lReturn, myHours, myMinutes, mySeconds
   lReturn = .t.

   IF PARAMETERS() # 2
      lReturn = .f.
   ENDIF
   IF ! VARTYPE(tDateTime1) = "T"
      lReturn = .f.
   ENDIF
   IF ! VARTYPE(tDateTime2) = "T"
      lReturn = .f.
   ENDIF
   IF lReturn
      IF tDateTime2 > tDateTime1
         mySeconds = tdateTime2 - tDateTime1
      ELSE
         mySeconds = tdateTime1 - tDateTime2
      ENDIF
      mySeconds=INT(mySeconds)
      cTime = RIGHT('00'+ ALLTRIM(TRANSFORM(INT(mySeconds/3600),"99")),2)+":" +;
              RIGHT('00'+ALLTRIM(TRANSFORM(MOD(INT(mySeconds/60),60),"99")),2)
      **WAIT WINDOW "Time Difference = "+cTime
      RETURN cTime
   ELSE
*!*	      =MESSAGEBOX("Pass to this function ;
*!*	          From DateTime and To DateTime", ;
*!*	          0+16,"Wrong Parameters")
	   RETURN lReturn
   ENDIF
*********************************************************