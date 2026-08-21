FUNCTION fSkip as Boolean
LPARAMETERS menu_name As String
LOCAL lans as boolean
DO CASE
  CASE menu_name = 'Gaji' 
    IF vAppRole = 6
      lans = .F.
    ELSE
      lans = .T.
    ENDIF    
ENDCASE